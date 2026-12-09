# -*- coding: utf-8 -*-
"""Gera os SQLs idempotentes de janeiro/2029 a partir dos JSONs em
repertorio-2029/janeiro/. Mesmo padrão de dezembro/2026 e março/2027:
- missa id = uuid5(DNS, 'missa:AAAA-MM-DD')
- item id = uuid5(DNS, 'item:<data>:<momento>:<n>') — n = nº da opção
  dentro do momento (1-based; fixos usam 1), esquema de março/2027
- musica id: reutiliza o id existente quando (titulo, autor, conteudo)
  é byte-idêntico a uma música já presente nos SQLs de dezembro/2026
  ou 2027 (lidos de supabase/import-*.sql, dezembro primeiro); música
  nova usa uuid5(DNS, 'musica:<titulo>|<autor>'); mesmo (titulo, autor)
  com conteúdo diferente usa uuid5('musica:<titulo>|<autor>|<sha1[:8]>')
  (regra do canonizar_ids.py)
- posicao sequencial 0..N na ordem litúrgica; observacao 'Opção N' nos
  momentos variáveis e NULL nos fixos (ato-penitencial, gloria, santo,
  cordeiro); origem='web' em todas as músicas
- NÃO inclui a coluna `oficial`: todas entram como opcionais
- cor normalizada para o CHECK missas_cor_check (minúsculas, masculino)
Uso: python3 gen_sql_janeiro.py  (gera os 4 SQLs em ../supabase/)
"""
import hashlib
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
JAN = Path(__file__).resolve().parent / "janeiro"
OUT = BASE / "supabase"
DNS = uuid.NAMESPACE_DNS
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
ORDEM_MOMENTOS = [
    "entrada", "ato-penitencial", "gloria", "oferendas", "santo",
    "cordeiro", "comunhao", "pos-comunhao", "final",
]
NORM_COR = {
    "branca": "branco", "Branca": "branco", "Branco": "branco",
    "roxa": "roxo", "Roxa": "roxo", "Roxo": "roxo",
    "vermelha": "vermelho", "Vermelha": "vermelho", "Vermelho": "vermelho",
    "Verde": "verde", "Rosa": "rosa",
}


def esc(s):
    return (s or "").replace("'", "''")


def parse_values(s, i):
    """Lê a lista de valores entre parênteses a partir de s[i]=='('.
    (mesma função do canonizar_ids.py)"""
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
        raise ValueError(f"caractere inesperado {s[i]!r}")


def lookup_existente():
    """(titulo, autor, conteudo) -> id, e (titulo, autor) -> {ids}.
    Ordem cronológica: dezembro/2026 primeiro, depois 2027 por data."""
    exato = {}
    por_titulo_autor = {}
    arquivos = sorted((OUT).glob("import-dezembro-2026-*.sql"))
    arquivos += sorted((OUT).glob("import-2027-*.sql"))
    for path in arquivos:
        sql = path.read_text(encoding="utf-8")
        for m in re.finditer(r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem\) values ", sql):
            vals, _ = parse_values(sql, m.end())
            mid, titulo, autor, _tom, conteudo = vals[0], vals[1], vals[2], vals[3], vals[4]
            exato.setdefault((titulo, autor, conteudo), mid)
            por_titulo_autor.setdefault((titulo, autor), set()).add(mid)
    return exato, por_titulo_autor


EXATO, POR_TA = lookup_existente()
print(f"lookup: {len(EXATO)} músicas exatas em {len(POR_TA)} (titulo, autor)")


def musica_id(titulo, autor, conteudo):
    key = (titulo, autor, conteudo)
    if key in EXATO:
        return EXATO[key], "reuso"
    ids = POR_TA.get((titulo, autor))
    if ids and len(ids) == 1:
        # mesmo (titulo, autor) mas conteúdo diferente do que já existe
        sha = hashlib.sha1(conteudo.encode("utf-8")).hexdigest()[:8]
        return str(uuid.uuid5(DNS, f"musica:{titulo}|{autor}|{sha}")), "novo-conteudo"
    return str(uuid.uuid5(DNS, f"musica:{titulo}|{autor}")), "novo"


for data in ["2029-01-07", "2029-01-14", "2029-01-21", "2029-01-28"]:
    d = json.load(open(JAN / (data + ".json"), encoding="utf-8"))
    cor = NORM_COR.get(d["cor"], d["cor"].lower())
    missa_id = str(uuid.uuid5(DNS, "missa:" + data))
    musicas = sorted(d["musicas"],
                     key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    linhas = []
    linhas.append(f"-- Repertório {data} — {d['titulo']} ({cor}) — {len(musicas)} músicas")
    linhas.append(f"-- Gerado de repertorio-2029/janeiro/{data}.json. Idempotente: pode rodar de novo.")
    linhas.append("begin;")
    linhas.append(
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values "
        f"('{missa_id}', '{data}', '{esc(d['horario'])}', '{esc(d['titulo'])}', '{cor}', "
        f"'{esc(d['leituras'])}') on conflict (id) do update set horario = excluded.horario, "
        f"titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"
    )
    cont = Counter()
    reusos = novos = 0
    sem_yt = []
    for pos, m in enumerate(musicas):
        mid, kind = musica_id(m["titulo"], m["autor"], m["conteudo"])
        if kind == "reuso":
            reusos += 1
        else:
            novos += 1
            print(f"  ATENÇÃO {data}: {kind} — {m['titulo']} — {m['autor']} -> {mid}")
        if not m.get("youtube"):
            sem_yt.append(f"{m['titulo']} ({m['momento']})")
        momento = m["momento"]
        if momento in FIXOS:
            obs = "NULL"
            n = 1
        else:
            cont[momento] += 1
            n = cont[momento]
            obs = f"'Opção {n}'"
        item_id = str(uuid.uuid5(DNS, f"item:{data}:{momento}:{n}"))
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values "
            f"('{mid}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', "
            f"'{esc(m.get('youtube') or '')}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') "
            f"on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, "
            f"conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, "
            f"fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values "
            f"('{item_id}', '{missa_id}', '{momento}', {pos}, '{mid}', '{esc(m['tom'])}', 0, {obs}) "
            f"on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, "
            f"musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}")
    out = OUT / f"import-2029-01-{data[8:10]}.sql"
    out.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"OK {out} — {len(musicas)} músicas, missa {missa_id}, reuso {reusos}, novas {novos}")
    print(f"   sem youtube: {sem_yt}")
