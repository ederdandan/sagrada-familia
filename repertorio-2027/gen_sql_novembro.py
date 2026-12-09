# -*- coding: utf-8 -*-
"""Gera o SQL idempotente de importação de uma missa a partir do JSON
(no mesmo formato dos imports de dezembro/2026).

Uso: python3 gen_sql_novembro.py <missa.json> <saida.sql>

Esquemas de UUID (recuperados dos SQLs de dezembro, verificados):
- missa:  uuid5(DNS, 'missa:<data>')           ex.: missa:2026-12-13
- item:   uuid5(DNS, 'item:<data>:<momento>:<n>')
          n = nº da opção dentro do momento (1-based; fixos usam 1)
- musica: reutiliza o id de dezembro quando (titulo, autor) já existe
          no banco (lido dos SQLs de dezembro); para músicas novas,
          uuid5(DNS, 'musica:<titulo>|<autor>') — determinístico, de
          modo que janeiro/fevereiro/março não dupliquem a mesma música.
          (O esquema original de dezembro para músicas não foi recuperado;
          as de dezembro já têm id fixo no lookup abaixo.)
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
# o SQL de dezembro emite os itens nesta ordem, com posicao sequencial,
# independentemente da ordem das músicas dentro do JSON.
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


def lookup_dezembro():
    """(titulo, autor) -> id, lido de TODOS os SQLs de importação já
    publicados (dezembro, PDFs e 2027). Os ids são determinísticos
    (uuid5 de titulo|autor) ou os fixos de dezembro / do PDF, por
    isso qualquer arquivo devolve o mesmo id; o setdefault protege
    contra divergência de grafia entre arquivos."""
    out = {}
    for path in sorted((BASE / "supabase").glob("import-*.sql")):
        sql = path.read_text(encoding="utf-8")
        for m in re.finditer(
            r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url(?:, origem)?\) values \('([0-9a-f-]{36})', '((?:[^']|'')*)', '((?:[^']|'')*)',",
            sql,
        ):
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
    lookup = lookup_dezembro()

    linhas = []
    linhas.append(
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas"
    )
    linhas.append(
        f"-- Gerado de repertorio-2027/novembro/{Path(json_path).name}. Idempotente: pode rodar de novo."
    )
    linhas.append("begin;")
    linhas.append(
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"
    )

    contagem_opcao = Counter()
    # Emite na ordem litúrgica dos momentos (posicao sequencial), como dezembro.
    musicas_ord = sorted(
        musicas,
        key=lambda m: ORDEM_MOMENTOS.index(m["momento"].replace("_", "-"))
        if m["momento"].replace("_", "-") in ORDEM_MOMENTOS
        else 99,
    )
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem_opcao[momento] += 1
            n_opcao = contagem_opcao[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id = lookup.get((m["titulo"], m["autor"])) or uuid_musica_nova(
            m["titulo"], m["autor"]
        )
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


if __name__ == "__main__":
    gerar(sys.argv[1], sys.argv[2])
