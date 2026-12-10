# -*- coding: utf-8 -*-
"""Validação do repertório de outubro/2027 + colisões em todos os meses
até outubro (dezembro/2026 e 2027-01..10)."""
import json, glob, re
from collections import Counter, defaultdict

BASE = "repertorio-2027/outubro"
ok = True
def err(msg):
    global ok
    ok = False
    print("ERRO:", msg)

# 1) estrutura dos JSONs de outubro
for p in sorted(glob.glob(BASE + "/2027-10-*.json")):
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
    if j["titulo"] != json.load(open(f"repertorio-2027/outubro/api-2027-10-{int(j['data'][-2:])}.json", encoding="utf-8"))["liturgia"]:
        err(f"{p}: título difere da API")
    print(f"OK {p}: 19 músicas, leituras OK")

# 2) colisões titulo|autor em todos os meses até outubro
oc = defaultdict(list)
for p in sorted(glob.glob("repertorio-dezembro/2026-12-*.json") + glob.glob("repertorio-2027/*/2027-*.json")):
    # só até outubro (novembro/dezembro ainda estão sendo escritos em paralelo)
    m = re.search(r"(20\d\d-\d\d-\d\d)", p)
    if m and m.group(1) > "2027-10-31":
        continue
    try:
        j = json.load(open(p, encoding="utf-8"))
    except Exception:
        continue
    if "musicas" not in j:
        continue
    for mu in j["musicas"]:
        oc[(mu["titulo"], mu["autor"])].append(
            (p.split("/")[-1], mu["tom"], mu["conteudo"], mu.get("youtube", ""), mu.get("fonte_url", "")))

prob = 0
for k, v in sorted(oc.items()):
    sigs = {(t, c, y, f) for _, t, c, y, f in v}
    if len(sigs) > 1:
        prob += 1
        print("DIVERGENTE:", k)
        for f, t, c, y, fu in v:
            print("   ", f, "| tom:", t, "| conteudo:", len(c), "| yt:", (y or "-")[:50])
print("pares divergentes (até outubro):", prob, "| total pares titulo|autor:", len(oc))

# 3) SQLs: estrutura
for p in sorted(glob.glob("supabase/import-2027-10-*.sql")):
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
    print(f"OK {p}: {n_mus} musicas, {n_it} itens, 1 missa")

print()
print("VALIDAÇÃO:", "PASSOU" if ok else "FALHOU")
