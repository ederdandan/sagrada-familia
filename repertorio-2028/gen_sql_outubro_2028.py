# -*- coding: utf-8 -*-
"""Gera o SQL idempotente de importação de uma missa de outubro/2028 a
partir do JSON (mesmo formato dos imports de dezembro/2026 e março/2027).

Uso: python3 gen_sql_outubro_2028.py <missa.json> <saida.sql>

Reuso de ids: o lookup lê SÓ dezembro/2026 e 2027 (nunca meses-irmãos
de 2028, escritos em paralelo por outros agentes).

Esquemas de UUID:
- missa:  uuid5(DNS, 'missa:<data>')
- item:   uuid5(DNS, 'item:<data>:<momento>:<n>')
          n = nº da opção dentro do momento (1-based; fixos usam 1)
- musica: reutiliza o id JÁ EXISTENTE quando (titulo, autor) já está em
          qualquer SQL de importação anterior (dezembro primeiro, depois
          2027-01..08, na ordem); para músicas novas,
          uuid5(DNS, 'musica:<titulo>|<autor>').
          ATENÇÃO: janeiro usou o prefixo 'musica-2027:' e março em diante
          'musica:' — por isso o lookup lê TODOS os SQLs anteriores e
          reaproveita o primeiro id encontrado, em vez de gerar outro.
          Se o conteúdo da música for diferente do já cadastrado, é preciso
          unificar o JSON antes de gerar (o import faz ON CONFLICT DO UPDATE
          e a última transcrição venceria).
- NÃO inclui a coluna `oficial` nos inserts de missa_itens: o padrão no
  banco é false (opcional); o músico marca a oficial no dia, com a estrela.
"""
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
# Ordem litúrgica dos momentos (a mesma de js/liturgy.js MOMENTOS):
ORDEM_MOMENTOS = [
    "entrada",
    "ato-penitencial",
    "gloria",
    "oferendas",
    "santo",
    "cordeiro",
    "comunhao",
    "pos-comunhao",
    "final",
]


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


# Aceita os dois formatos de insert de musicas que existem no repo:
# dezembro (8 colunas, sem origem) e 2027 (9 colunas, com origem).
RE_MUSICA = re.compile(
    r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url(?:, origem)?\) values \('([0-9a-f-]{36})', '((?:[^']|'')*)', '((?:[^']|'')*)',"
)


def lookup_existentes():
    """(titulo, autor) -> id, lido de todos os SQLs de importação
    anteriores. Dezembro primeiro (ids canônicos), depois 2027 em ordem."""
    out = {}
    arquivos = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql"))
    arquivos += sorted((BASE / "supabase").glob("import-2027-*.sql"))
    for path in arquivos:
        sql = path.read_text(encoding="utf-8")
        for m in RE_MUSICA.finditer(sql):
            mid, titulo, autor = m.groups()
            titulo = titulo.replace("''", "'")
            autor = autor.replace("''", "'")
            out.setdefault((titulo, autor), mid)
    return out


def gerar(json_path, sql_path):
    data_json = json.load(open(json_path, encoding="utf-8"))
    data = data_json["data"]
    titulo = data_json["titulo"]
    cor = data_json["cor"]
    # O CHECK missas_cor_check só aceita minúsculas no masculino.
    cor = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}.get(cor.lower(), cor.lower())
    horario = data_json.get("horario", "19:00")
    leituras = data_json["leituras"]
    musicas = data_json["musicas"]
    missa_id = uuid_missa(data)
    lookup = lookup_existentes()

    linhas = []
    linhas.append(
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas"
    )
    linhas.append(
        f"-- Gerado de repertorio-2028/outubro/{Path(json_path).name}. Idempotente: pode rodar de novo."
    )
    linhas.append("begin;")
    linhas.append(
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"
    )

    contagem_opcao = Counter()
    musicas_ord = sorted(
        musicas,
        key=lambda m: ORDEM_MOMENTOS.index(m["momento"].replace("_", "-"))
        if m["momento"].replace("_", "-") in ORDEM_MOMENTOS
        else 99,
    )
    reutilizadas = []
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem_opcao[momento] += 1
            n_opcao = contagem_opcao[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id = lookup.get((m["titulo"], m["autor"]))
        if musica_id:
            reutilizadas.append(f"{m['titulo']} ({m['autor']}) -> {musica_id}")
        else:
            musica_id = uuid_musica_nova(m["titulo"], m["autor"])
        item_id = uuid_item(data, momento, n_opcao)
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{musica_id}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{musica_id}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )

    linhas.append("commit;")
    linhas.append(
        f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}"
    )
    Path(sql_path).write_text("\n".join(linhas) + "\n", encoding="utf-8")

    print(f"OK {sql_path}: {len(musicas)} músicas, missa {missa_id}")
    print("por momento:", dict(Counter(m["momento"].replace("_", "-") for m in musicas)))
    print(
        "sem youtube:",
        [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")],
    )
    print(
        "sem fonte_url:",
        [m["titulo"] for m in musicas if not m.get("fonte_url")],
    )
    print(f"reutilizadas ({len(reutilizadas)}):", reutilizadas)


if __name__ == "__main__":
    gerar(sys.argv[1], sys.argv[2])
