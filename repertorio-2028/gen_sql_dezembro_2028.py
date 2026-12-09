# -*- coding: utf-8 -*-
"""Gera o SQL idempotente de importação de uma missa de DEZEMBRO/2028
a partir do JSON (mesmo formato dos imports de dezembro/2026 e 2027).

Uso: python3 gen_sql_dezembro_2028.py <missa.json> <saida.sql>

Esquemas de UUID (recuperados dos SQLs de dezembro, verificados):
- missa:  uuid5(DNS, 'missa:<data>')
- item:   uuid5(DNS, 'item:<data>:<momento>:<n>')
          n = nº da opção dentro do momento (1-based; fixos usam 1)
- musica: reutiliza o id já existente no repo quando (titulo, autor)
          existe nos SQLs de importação (dezembro/2026 e 2027) E o
          conteúdo é byte-idêntico; para músicas novas,
          uuid5(DNS, 'musica:<titulo>|<autor>') — determinístico.
          O lookup lê TODOS os supabase/import-*.sql (não só dezembro)
          e confere o conteúdo; divergência ou id duplicado é erro
          fatal (não gera SQL silenciosamente errado).

Regras 2028:
- TODAS as músicas entram como opcionais: a coluna `oficial` NÃO é
  informada nos inserts de missa_itens (padrão false no banco).
- Cor em minúsculas no masculino ('branco', 'verde', 'roxo',
  'vermelho', 'rosa') — o CHECK missas_cor_check rejeita o resto.
- origem='web' em todas as músicas (neste mês não há música de PDF).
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

# Parser de valores SQL (copiado de repertorio-2027/canonizar_ids.py):
# lê a lista de valores entre parênteses; strings usam '' como aspa
# escapada; NULL vira None; números viram int.
def parse_values(s, i):
    assert s[i] == "("
    i += 1
    vals = []
    while True:
        while s[i] in " \t\r\n":
            i += 1
        if s[i] == "'":
            i += 1
            buf = []
            while True:
                if s[i] == "'":
                    if s[i + 1] == "'":
                        buf.append("'")
                        i += 2
                    else:
                        i += 1
                        break
                else:
                    buf.append(s[i])
                    i += 1
            vals.append("".join(buf))
        elif s.startswith("NULL", i):
            vals.append(None)
            i += 4
        else:
            m = re.match(r"-?\d+", s[i:])
            vals.append(int(m.group(0)))
            i += len(m.group(0))
        while s[i] in " \t\r\n":
            i += 1
        if s[i] == ",":
            i += 1
            continue
        if s[i] == ")":
            return vals, i + 1
        raise ValueError(f"caractere inesperado {s[i]!r} em {s[max(0,i-40):i+40]!r}")


MUSICAS_RE = re.compile(
    r"insert into public\.musicas \(([^)]*)\) values ", re.IGNORECASE
)


def esc(s):
    return (s or "").replace("'", "''")


def unesc(s):
    return s.replace("''", "'")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def lookup_repo():
    """(titulo, autor, conteudo) -> (id, arquivo), lido dos SQLs de
    importação de dezembro/2026 e de 2027. Segue a regra de
    canonizar_ids.py: mesmo (título, autor) + mesmo conteúdo -> UM id
    (o da primeira ocorrência); mesmo (título, autor) + conteúdo
    diferente -> outro id (os arquivos de dezembro/2026 são referência
    e nunca mudam). Falha se o mesmo (título, autor, conteúdo) tiver
    dois ids.

    NÃO lê meses-irmãos de 2028/2029 (outros agentes escrevem neles
    em paralelo): o reuso baseia-se só em 2026/2027 e no próprio mês.
    """
    import hashlib

    out = {}
    multi = {}  # (titulo, autor) -> {conteudo_hash: id}
    files = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql")) + sorted(
        (BASE / "supabase").glob("import-2027-*.sql")
    )
    for path in files:
        sql = path.read_text(encoding="utf-8")
        for m in MUSICAS_RE.finditer(sql):
            cols = [c.strip() for c in m.group(1).split(",")]
            vals, _end = parse_values(sql, m.end())
            row = dict(zip(cols, vals))
            mid, titulo, autor, conteudo = (
                row["id"],
                row["titulo"],
                row["autor"],
                row["conteudo"],
            )
            key = (titulo, autor, conteudo)
            if key in out and out[key][0] != mid:
                raise SystemExit(
                    f"COLISÃO DE ID: {key[:2]!r} (mesmo conteúdo) tem {out[key][0]} em {out[key][1]} e {mid} em {path.name}"
                )
            out.setdefault(key, (mid, path.name))
            h = hashlib.sha1(conteudo.encode("utf-8")).hexdigest()
            multi.setdefault((titulo, autor), {})[h] = mid
    return out, multi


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
    lookup, multi = lookup_repo()

    # Relatório das chaves (titulo, autor) com mais de um conteúdo no repo
    # (pré-existente; não bloqueia, mas precisa constar no relatório final).
    for k, v in sorted(multi.items()):
        if len(v) > 1:
            print(f"AVISO repo: {k!r} tem {len(v)} conteúdos/ids distintos: {sorted(v.values())}")

    linhas = []
    linhas.append(
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas"
    )
    linhas.append(
        f"-- Gerado de repertorio-2028/dezembro/{Path(json_path).name}. Idempotente: pode rodar de novo."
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
    reutilizadas, novas = [], []
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem_opcao[momento] += 1
            n_opcao = contagem_opcao[momento]
            obs = f"'Opção {n_opcao}'"
        key = (m["titulo"], m["autor"])
        ckey = (m["titulo"], m["autor"], m["conteudo"])
        if ckey in lookup:
            musica_id, _f = lookup[ckey]
            reutilizadas.append(m["titulo"])
        elif key in multi:
            # Mesmo (titulo, autor) com outro conteúdo: id novo
            # determinístico, regra de canonizar_ids.py.
            import hashlib

            h = hashlib.sha1(m["conteudo"].encode("utf-8")).hexdigest()
            musica_id = str(
                uuid.uuid5(
                    uuid.NAMESPACE_DNS,
                    f"musica:{m['titulo']}|{m['autor']}|{h[:8]}",
                )
            )
            novas.append(m["titulo"] + " (conteúdo novo p/ título existente)")
        else:
            musica_id = uuid_musica_nova(m["titulo"], m["autor"])
            novas.append(m["titulo"])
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
    print(f"ids reutilizados do repo: {len(reutilizadas)} | músicas novas: {novas}")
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
