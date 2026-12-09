# -*- coding: utf-8 -*-
"""Validação do repertório de outubro/2028 + colisões dentro do mês.

Adaptação de repertorio-2027/validar_outubro.py:
- títulos conferidos contra as fontes de leituras de 2028 (API ciclo C
  2025 em api-2025-*.json e transcrição do 28º em api-2028-10-15.json),
  não contra api-2027-10-*;
- colisões checadas SÓ dentro de outubro/2028 (os meses-irmãos de 2028
  estão sendo escritos em paralelo por outros agentes);
- checa ainda: fixos byte a byte iguais a repertorio-2027/_fixos.json,
  cor 'verde' nos SQLs, uuid5 de missa/item no padrão, ids de música
  reutilizados de dezembro/2026 ou 2027.
"""
import json
import glob
import re
import uuid
from collections import Counter, defaultdict

BASE = "repertorio-2028/outubro"
ok = True


def err(msg):
    global ok
    ok = False
    print("ERRO:", msg)


FIXOS = json.load(open("repertorio-2027/_fixos.json", encoding="utf-8"))
FONTES = {
    "2028-10-01": BASE + "/api-2025-09-28.json",
    "2028-10-08": BASE + "/api-2025-10-05.json",
    "2028-10-15": BASE + "/api-2028-10-15.json",
    "2028-10-22": BASE + "/api-2025-10-19.json",
    "2028-10-29": BASE + "/api-2025-10-26.json",
}
CORES_VALIDAS = {"branco", "verde", "roxo", "vermelho", "rosa"}

# 1) estrutura dos JSONs de outubro/2028
for p in sorted(glob.glob(BASE + "/2028-10-*.json")):
    j = json.load(open(p, encoding="utf-8"))
    c = Counter(m["momento"] for m in j["musicas"])
    esperado = {"entrada": 3, "ato-penitencial": 1, "gloria": 1, "oferendas": 3,
                "santo": 1, "cordeiro": 1, "comunhao": 3, "pos-comunhao": 3, "final": 3}
    if dict(c) != esperado:
        err(f"{p}: contagem por momento {dict(c)}")
    if len(j["musicas"]) != 19:
        err(f"{p}: {len(j['musicas'])} músicas")
    titulos = [m["titulo"] for m in j["musicas"]]
    if len(set(titulos)) != len(titulos):
        err(f"{p}: título repetido na mesma missa: {[t for t, n in Counter(titulos).items() if n > 1]}")
    for m in j["musicas"]:
        if not m["conteudo"].startswith("Tom:"):
            err(f"{p}: {m['titulo']} não começa com 'Tom:'")
        if not m.get("fonte") or not m.get("fonte_url"):
            err(f"{p}: {m['titulo']} sem fonte/fonte_url")
        if not m.get("tom"):
            err(f"{p}: {m['titulo']} sem tom")
    lc = j["leituras_completas"]
    for k in ["primeira_leitura", "salmo", "segunda_leitura", "evangelho"]:
        if k not in lc or not lc[k].get("texto"):
            err(f"{p}: leituras_completas sem {k}")
    if "✠" in lc["evangelho"]["titulo"]:
        err(f"{p}: ✠ no título do evangelho")
    if "O,rei" in lc["primeira_leitura"]["texto"] or "APalavra" in lc["segunda_leitura"]["texto"]:
        err(f"{p}: glitch de OCR não corrigido")
    if "estão" in lc["primeira_leitura"]["texto"] and "disse estão" in lc["primeira_leitura"]["texto"]:
        err(f"{p}: typo 'disse estão' não corrigido (28º)")
    if "outro nove" in lc["evangelho"]["texto"]:
        err(f"{p}: typo 'outro nove' não corrigido (28º)")
    api = json.load(open(FONTES[j["data"]], encoding="utf-8"))
    if j["titulo"] != api["liturgia"]:
        err(f"{p}: título {j['titulo']!r} difere da fonte {api['liturgia']!r}")
    if j["cor"] != "verde":
        err(f"{p}: cor {j['cor']!r} != verde")
    # fixos byte a byte
    for fx in ["ato-penitencial", "gloria", "santo", "cordeiro"]:
        got = [m for m in j["musicas"] if m["momento"] == fx]
        if len(got) != 1:
            err(f"{p}: momento fixo {fx} aparece {len(got)}x")
        elif got[0] != FIXOS[fx]:
            err(f"{p}: fixo {fx} difere de _fixos.json")
    # Vem, Vem, Vem tem que ser a versão de maio (1018)
    for m in j["musicas"]:
        if m["titulo"] == "Vem, Vem, Vem, Espírito Santo" and len(m["conteudo"]) != 1018:
            err(f"{p}: Vem, Vem, Vem com {len(m['conteudo'])} chars (esperado 1018)")
    print(f"OK {p}: 19 músicas, leituras OK, fixos OK")

# 2) colisões titulo|autor DENTRO de outubro/2028 (mesmo conteúdo?)
oc = defaultdict(list)
for p in sorted(glob.glob(BASE + "/2028-10-*.json")):
    j = json.load(open(p, encoding="utf-8"))
    for mu in j["musicas"]:
        oc[(mu["titulo"], mu["autor"])].append(
            (p.split("/")[-1], mu["tom"], mu["conteudo"], mu.get("youtube", ""), mu.get("fonte_url", "")))
prob = 0
for k, v in sorted(oc.items()):
    sigs = {(t, c, y, f) for _, t, c, y, f in v}
    if len(sigs) > 1:
        prob += 1
        print("DIVERGENTE NO MÊS:", k)
        for f, t, c, y, fu in v:
            print("   ", f, "| tom:", t, "| conteudo:", len(c), "| yt:", (y or "-")[:50])
print("pares divergentes dentro do mês:", prob, "| total pares titulo|autor no mês:", len(oc))

# 3) SQLs: estrutura + ids + cor
RE_MUSICA_ID = re.compile(r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url(?:, origem)?\) values \('([0-9a-f-]{36})', '((?:[^']|'')*)', '((?:[^']|'')*)',")
lookup = {}
for p in sorted(glob.glob("supabase/import-dezembro-2026-*.sql")) + sorted(glob.glob("supabase/import-2027-*.sql")):
    sql = open(p, encoding="utf-8").read()
    for m in RE_MUSICA_ID.finditer(sql):
        lookup.setdefault((m.group(2).replace("''", "'"), m.group(3).replace("''", "'")), m.group(1))

for p in sorted(glob.glob("supabase/import-2028-10-*.sql")):
    sql = open(p, encoding="utf-8").read()
    if "oficial" in sql:
        err(f"{p}: menciona a coluna oficial")
    if not sql.startswith("-- Repertório") or "begin;" not in sql or "commit;" not in sql:
        err(f"{p}: estrutura begin/commit ausente")
    n_mus = sql.count("insert into public.musicas")
    n_it = sql.count("insert into public.missa_itens")
    n_missa = sql.count("insert into public.missas")
    if (n_mus, n_it, n_missa) != (19, 19, 1):
        err(f"{p}: inserts musicas={n_mus} itens={n_it} missas={n_missa}")
    if "origem" not in sql or "'web'" not in sql:
        err(f"{p}: origem web ausente")
    m_cor = re.search(r"insert into public\.missas \(id, data, horario, titulo, cor, observacoes\) values \('([0-9a-f-]{36})', '(\d{4}-\d\d-\d\d)', '19:00', '([^']+)', '([^']+)'", sql)
    if not m_cor:
        err(f"{p}: insert de missa fora do padrão")
    else:
        missa_id, data, titulo, cor = m_cor.groups()
        if cor not in CORES_VALIDAS:
            err(f"{p}: cor {cor!r} fora do CHECK")
        if missa_id != str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}")):
            err(f"{p}: missa id fora do padrão uuid5")
        j = json.load(open(f"{BASE}/{data}.json", encoding="utf-8"))
        if titulo != j["titulo"]:
            err(f"{p}: título da missa {titulo!r} difere do JSON {j['titulo']!r}")
    # ids de música: todos devem vir do lookup (dez/2026 ou 2027)
    for m in RE_MUSICA_ID.finditer(sql):
        mid, titulo, autor = m.group(1), m.group(2).replace("''", "'"), m.group(3).replace("''", "'")
        esperado = lookup.get((titulo, autor))
        if esperado is None:
            print(f"AVISO {p}: música nova (sem id anterior): {titulo} ({autor}) -> {mid}")
        elif esperado != mid:
            err(f"{p}: id de {titulo} ({autor}) = {mid}, esperado {esperado}")
    # ids de item no padrão uuid5
    for m in re.finditer(r"insert into public\.missa_itens \(id, missa_id, momento, posicao, musica_id, tom, capo, observacao\) values \('([0-9a-f-]{36})', '([0-9a-f-]{36})', '([a-z-]+)', (\d+),", sql):
        item_id, missa_id2, momento, pos = m.groups()
        data = re.search(r"'(\d{4}-\d\d-\d\d)'", sql).group(1)
        # n = nº da opção dentro do momento (fixos usam 1); reconstruído pela ordem
        # (validação leve: só confere o formato do uuid5 com algum n 1..3)
        ok_item = any(item_id == str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}")) for n in (1, 2, 3))
        if not ok_item:
            err(f"{p}: item id fora do padrão: {momento} pos {pos} {item_id}")
    print(f"OK {p}: {n_mus} musicas, {n_it} itens, 1 missa, cor OK")

print()
print("VALIDAÇÃO:", "PASSOU" if ok else "FALHOU")
