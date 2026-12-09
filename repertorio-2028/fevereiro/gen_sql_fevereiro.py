# -*- coding: utf-8 -*-
"""Gera os SQLs idempotentes de importação de fevereiro/2028 a partir dos
JSONs (mesmo formato dos imports de dezembro/2026 e março/2027).

Regras de 2028:
- TODAS as músicas entram como opcionais: a coluna `oficial` NÃO é
  informada nos inserts de missa_itens.
- Cor normalizada para minúsculas no masculino (CHECK missas_cor_check).
- IDs de música: reuso do id de dezembro/2026 ou 2027 quando (título,
  autor) E conteúdo são byte-idênticos (lookup nos SQLs de 2026/2027
  apenas — nunca em meses-irmãos de 2028). Música nova:
  uuid5(DNS, 'musica:<titulo>|<autor>'); se (título, autor) já existe
  com conteúdo diferente, uuid5(DNS, 'musica:<titulo>|<autor>|<sha1[:8]>').
- missa: uuid5(DNS, 'missa:<data>'); item: uuid5(DNS, 'item:<data>:<momento>:<n>').

Uso: python3 gen_sql_fevereiro.py   (gera os 4 SQLs em supabase/)
"""
import hashlib
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent  # workspace/ministerio-sagrada-familia
MES = BASE / "repertorio-2028" / "fevereiro"
sys.path.insert(0, str(BASE / "repertorio-2027"))
from canonizar_ids import parse_values  # noqa: E402

FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
ORDEM_MOMENTOS = ["entrada", "ato-penitencial", "gloria", "oferendas",
                  "santo", "cordeiro", "comunhao", "pos-comunhao", "final"]


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def lookup_2026_2027():
    """(titulo, autor) -> {sha1(conteudo): id}, só de dezembro/2026 e 2027."""
    out = {}
    pat = re.compile(r"insert into public\.musicas \(([^)]*)\) values ", re.I)
    files = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql")) + \
        sorted((BASE / "supabase").glob("import-2027-*.sql"))
    for f in files:
        txt = f.read_text(encoding="utf-8")
        for m in pat.finditer(txt):
            cols = [c.strip() for c in m.group(1).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            key = (row["titulo"].strip(), row["autor"].strip())
            h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
            out.setdefault(key, {})[h] = row["id"]
    return out


def musica_id(lookup, titulo, autor, conteudo):
    h = hashlib.sha1(conteudo.encode("utf-8")).hexdigest()
    variantes = lookup.get((titulo, autor), {})
    if h in variantes:
        return variantes[h], "reuso"
    if variantes:
        return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}|{h[:8]}")), "novo-conteudo-divergente"
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}")), "nova"


def gerar(json_path, sql_path, lookup):
    doc = json.loads(json_path.read_text(encoding="utf-8"))
    data, titulo, cor = doc["data"], doc["titulo"], doc["cor"]
    cor = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}.get(cor.lower(), cor.lower())
    horario = doc.get("horario", "19:00")
    leituras, musicas = doc["leituras"], doc["musicas"]
    missa_id = uuid_missa(data)
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2028/fevereiro/{json_path.name}. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem = Counter()
    reusos = Counter()
    musicas_ord = sorted(musicas, key=lambda m: ORDEM_MOMENTOS.index(m["momento"].replace("_", "-")))
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs, n_opcao = "NULL", 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        mid, origem = musica_id(lookup, m["titulo"], m["autor"], m["conteudo"])
        reusos[origem] += 1
        item_id = uuid_item(data, momento, n_opcao)
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{mid}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{mid}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}")
    sql_path.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"OK {sql_path.name}: {len(musicas)} músicas, missa {missa_id}, ids: {dict(reusos)}")
    print("  por momento:", dict(Counter(m["momento"].replace("_", "-") for m in musicas)))
    print("  sem youtube:", [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")])
    print("  sem fonte_url:", [m["titulo"] for m in musicas if not m.get("fonte_url")])


def main():
    lookup = lookup_2026_2027()
    for jf in sorted(MES.glob("2028-02-*.json")):
        gerar(jf, BASE / "supabase" / f"import-{jf.stem}.sql", lookup)


if __name__ == "__main__":
    main()
