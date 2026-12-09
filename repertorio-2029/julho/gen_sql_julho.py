# -*- coding: utf-8 -*-
"""Gera o SQL idempotente de importação de uma missa a partir do JSON
(no mesmo formato dos imports de dezembro/2026).

Uso: python3 gen_sql_julho.py <missa.json> <saida.sql>
   (adaptado para julho/2029; meses-irmãos de 2029 fora do lookup)

Esquemas de UUID (recuperados dos SQLs de dezembro, verificados):
- missa:  uuid5(DNS, 'missa:<data>')           ex.: missa:2026-12-13
- item:   uuid5(DNS, 'item:<data>:<momento>:<n>')
          n = nº da opção dentro do momento (1-based; fixos usam 1)
- musica: reutiliza o id já existente quando (titulo, autor, conteudo)
          já está no banco (lido dos SQLs de dezembro/2026 e de
          janeiro–junho/2027, com o conteúdo conferido por hash — ver
          lookup_anteriores); para músicas novas,
          uuid5(DNS, 'musica:<titulo>|<autor>') — determinístico.
          ATENÇÃO: janeiro/fevereiro usaram uuid5(DNS,
          'musica-2027:<titulo>|<autor>') e março em diante
          uuid5(DNS, 'musica:<titulo>|<autor>'); o mesmo (titulo, autor)
          pode ter DOIS ids no repo. Por isso o lookup é por conteúdo
          (hash), não só por (titulo, autor): reutilizar o id errado
          criaria uma linha duplicada no Acervo, e reutilizar o id de
          uma versão com conteúdo diferente sobrescreveria a cifra do
          mês anterior. O id reutilizado é o da ocorrência mais antiga.
          (O esquema original de dezembro para músicas não foi
          recuperado; as de dezembro já têm id fixo no lookup.)
"""
import hashlib
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent  # workspace/ministerio-sagrada-familia (este script fica em repertorio-2029/julho/)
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


def _separar_valores(s):
    """Separa a lista de valores de um insert por vírgula fora de aspas
    (o conteudo é multilinha e pode conter '' escapado)."""
    vals, cur, i, inq = [], [], 0, False
    while i < len(s):
        c = s[i]
        if inq:
            if c == "'":
                if i + 1 < len(s) and s[i + 1] == "'":
                    cur.append("'")
                    i += 2
                    continue
                inq = False
                i += 1
                continue
            cur.append(c)
            i += 1
            continue
        if c == "'":
            inq = True
            i += 1
            continue
        if c == ",":
            vals.append("".join(cur).strip())
            cur = []
            i += 1
            continue
        cur.append(c)
        i += 1
    vals.append("".join(cur).strip())
    return vals


def _musicas_de_sql(path):
    """Lê as linhas de public.musicas de um SQL de importação e devolve
    dicts {id, titulo, autor, conteudo, ...}. Parser próprio porque os
    inserts são multilinha (o conteudo tem quebras de linha) e um regex
    simples perde linhas (ex.: 26 de 28 em dezembro)."""
    sql = path.read_text(encoding="utf-8")
    out = []
    for m in re.finditer(r"insert into public\.musicas \(([^)]*)\) values \(", sql):
        cols = [c.strip() for c in m.group(1).split(",")]
        j, depth, inq = m.end(), 1, False
        while j < len(sql):
            c = sql[j]
            if inq:
                if c == "'":
                    if j + 1 < len(sql) and sql[j + 1] == "'":
                        j += 2
                        continue
                    inq = False
            else:
                if c == "'":
                    inq = True
                elif c == "(":
                    depth += 1
                elif c == ")":
                    depth -= 1
                    if depth == 0:
                        break
            j += 1
        vals = _separar_valores(sql[m.end() : j])
        out.append(dict(zip(cols, vals)))
    return out


# Ordem cronológica dos meses já importados/gerados antes de julho;
# usada para escolher a ocorrência MAIS ANTIGA de cada música.
ORDEM_MESES = [
    "2026-12-13",
    "2026-12-20",
    "2026-12-25",
    "2026-12-27",
    "2027-01-03",
    "2027-01-10",
    "2027-01-17",
    "2027-01-24",
    "2027-01-31",
    "2027-02-07",
    "2027-02-14",
    "2027-02-21",
    "2027-02-28",
    "2027-03-07",
    "2027-03-14",
    "2027-03-21",
    "2027-03-28",
    "2027-04-04",
    "2027-04-11",
    "2027-04-18",
    "2027-04-25",
    "2027-05-02",
    "2027-05-09",
    "2027-05-16",
    "2027-05-23",
    "2027-05-30",
    "2027-06-06",
    "2027-06-13",
    "2027-06-20",
    "2027-06-27",
    "2027-07-04",
    "2027-07-11",
    "2027-07-18",
    "2027-07-25",
    "2027-08-01",
    "2027-08-08",
    "2027-08-15",
    "2027-08-22",
    "2027-08-29",
    "2027-09-05",
    "2027-09-12",
    "2027-09-19",
    "2027-09-26",
    "2027-10-03",
    "2027-10-10",
    "2027-10-17",
    "2027-10-24",
    "2027-10-31",
    "2027-11-07",
    "2027-11-14",
    "2027-11-21",
    "2027-11-28",
    "2027-12-05",
    "2027-12-12",
    "2027-12-19",
    "2027-12-25",
    "2027-12-26",
    "2029-07-01",
    "2029-07-08",
    "2029-07-15",
    "2029-07-22",
    "2029-07-29",
]


def lookup_anteriores():
    """(titulo, autor, hash_conteudo) -> id, lido dos SQLs de dezembro/2026,
    de todo 2027 e de julho/2029 (missas anteriores do próprio mês).
    Só reutiliza o id quando o conteúdo é byte-idêntico; se o mesmo
    (titulo, autor) existir com conteúdo diferente, NÃO reutiliza.
    Meses-irmãos de 2029 ficam fora de propósito: são montados em
    paralelo e ainda podem mudar."""
    out = {}
    arquivos = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql"))
    arquivos += sorted((BASE / "supabase").glob("import-2027-*.sql"))
    arquivos += sorted((BASE / "supabase").glob("import-2029-07-*.sql"))
    for path in arquivos:
        data = path.name.replace("import-", "").replace(".sql", "")
        data = data.replace("dezembro-2026-", "")
        if data not in ORDEM_MESES:
            continue
        for r in _musicas_de_sql(path):
            chave = (
                r["titulo"],
                r["autor"],
                hashlib.md5(r["conteudo"].encode()).hexdigest(),
            )
            out.setdefault(chave, r["id"])
    return out


def lookup_dezembro():
    """Compat: (titulo, autor) -> id de dezembro (não usado mais; o
    lookup por conteúdo em lookup_anteriores() o substitui)."""
    out = {}
    for path in sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql")):
        sql = path.read_text(encoding="utf-8")
        for m in re.finditer(
            r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url\) values \('([0-9a-f-]{36})', '((?:[^']|'')*)', '((?:[^']|'')*)',",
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
    lookup = lookup_anteriores()

    linhas = []
    linhas.append(
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas"
    )
    linhas.append(
        f"-- Gerado de repertorio-2029/julho/{Path(json_path).name}. Idempotente: pode rodar de novo."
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
        # Reutiliza o id existente SÓ se o conteúdo for byte-idêntico
        # ao da versão anterior (mesmo titulo+autor com conteúdo
        # diferente ganha id novo, para não sobrescrever a cifra do
        # mês anterior nem duplicar a música no Acervo).
        chave = (
            m["titulo"],
            m["autor"],
            hashlib.md5(m["conteudo"].encode()).hexdigest(),
        )
        musica_id = lookup.get(chave) or uuid_musica_nova(m["titulo"], m["autor"])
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
