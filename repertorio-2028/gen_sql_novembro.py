# -*- coding: utf-8 -*-
"""Gera o SQL idempotente de importação de uma missa de novembro/2028
a partir do JSON (mesmo formato dos imports de dezembro/2026 e 2027).

Uso: python3 gen_sql_novembro.py <missa.json> <saida.sql>

Esquemas de UUID (iguais aos de gen_sql_novembro.py/2027):
- missa:  uuid5(DNS, 'missa:<data>')
- item:   uuid5(DNS, 'item:<data>:<momento>:<n>')
          n = nº da opção dentro do momento (1-based; fixos usam 1)
- musica: reutiliza o id do repo quando (titulo, autor, CONTEUDO) já
          existe nos SQLs de dezembro/2026 ou 2027; música nova usa
          uuid5(DNS, 'musica:<titulo>|<autor>').

DIFERENÇAS em relação ao gen de 2027 (importantes):
1. O lookup é por CONTEÚDO, não só por (titulo, autor): há pares com
   o mesmo titulo|autor e conteúdos diferentes no repo (ex.: 'O Povo
   de Deus' Pe. Zezinho tem a versão de maio/2027 com outro YouTube e
   outro id; 'Bendito Seja Deus Pai' idem). O lookup por titulo|autor
   devolveria o id errado. O id usado é o do SQL cuja música tem o
   conteúdo byte-idêntico ao do JSON.
2. O lookup lê SÓ os SQLs de 2026/2027 (import-dezembro-2026-*,
   import-2027-*, import-pdfs-13-12.sql). NUNCA import-2028-* nem
   import-2029-*: os agentes dos outros meses de 2028/2029 escrevem
   nesses arquivos em paralelo.
3. Todas as músicas entram como opcionais: o insert de missa_itens
   NÃO inclui a coluna `oficial` (padrão false = opcional).
4. Cor normalizada para minúsculas no masculino (o CHECK
   missas_cor_check só aceita branco/verde/roxo/vermelho/rosa).
"""
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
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

# Só meses já prontos (2026/2027 + PDFs do ministério). Exclui de
# propósito import-2028-* e import-2029-* (escritos em paralelo).
PADROES_LOOKUP = [
    "import-dezembro-2026-*.sql",
    "import-2027-*.sql",
    "import-pdfs-13-12.sql",
]

RE_MUSICA = None  # substituído por parse por statement (ver lookup_repo)


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def _campos_sql(stmt):
    """Divide um statement 'VALUES (...)' em campos, respeitando '' escapado.
    Devolve a lista de campos sem aspas (8 campos nos SQLs antigos sem
    origem, 9 nos atuais com origem)."""
    field_re = re.compile(r"'((?:[^']|'')*)'")
    return [f.replace("''", "'") for f in field_re.findall(stmt)]


def lookup_repo():
    """(titulo, autor, conteudo) -> id, lido só dos SQLs de 2026/2027.
    Parse por statement (cada insert termina em 'on conflict...;'), o
    que lida com o conteúdo multilinha e com os dois formatos de
    insert (com e sem a coluna origem). Devolve também
    (titulo, autor) -> set(ids) para detectar colisão de conteúdo."""
    por_conteudo = {}
    por_par = {}
    arquivos = []
    for padrao in PADROES_LOOKUP:
        arquivos += sorted((BASE / "supabase").glob(padrao))
    for path in arquivos:
        sql = path.read_text(encoding="utf-8")
        for chunk in sql.split("insert into public.musicas")[1:]:
            stmt = chunk.split("on conflict (id) do update set")[0]
            fields = _campos_sql(stmt)
            if len(fields) not in (8, 9):
                continue
            mid, titulo, autor, _tom, conteudo = fields[0], fields[1], fields[2], fields[3], fields[4]
            por_conteudo.setdefault((titulo, autor, conteudo), mid)
            por_par.setdefault((titulo, autor), set()).add(mid)
    return por_conteudo, por_par, arquivos


def gerar(json_path, sql_path):
    data_json = json.load(open(json_path, encoding="utf-8"))
    data = data_json["data"]
    titulo = data_json["titulo"]
    cor = data_json["cor"]
    cor = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}.get(cor.lower(), cor.lower())
    horario = data_json.get("horario", "19:00")
    leituras = data_json["leituras"]
    musicas = data_json["musicas"]
    missa_id = uuid_missa(data)
    por_conteudo, por_par, arquivos = lookup_repo()

    linhas = []
    linhas.append(f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas")
    linhas.append(
        f"-- Gerado de repertorio-2028/novembro/{Path(json_path).name}. Idempotente: pode rodar de novo."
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
    novas = []
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem_opcao[momento] += 1
            n_opcao = contagem_opcao[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id = por_conteudo.get((m["titulo"], m["autor"], m["conteudo"]))
        if musica_id is None:
            musica_id = uuid_musica_nova(m["titulo"], m["autor"])
            novas.append((m["titulo"], m["autor"]))
            if (m["titulo"], m["autor"]) in por_par:
                print(
                    f"AVISO: '{m['titulo']}' | {m['autor']} existe no repo com OUTRO conteúdo; "
                    f"novo id {musica_id} (ids existentes: {sorted(por_par[(m['titulo'], m['autor'])])})"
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
    print("lookup lido de:", len(arquivos), "arquivos;", len(por_conteudo), "músicas distintas por conteúdo")
    print("por momento:", dict(Counter(m["momento"].replace("_", "-") for m in musicas)))
    print(
        "sem youtube:",
        [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")],
    )
    print("músicas novas (sem id no repo):", novas)


if __name__ == "__main__":
    gerar(sys.argv[1], sys.argv[2])
