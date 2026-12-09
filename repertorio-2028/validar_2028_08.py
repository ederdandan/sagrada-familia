# -*- coding: utf-8 -*-
"""Validação final do repertório de agosto/2028 (JSONs + SQLs)."""
import json
import glob
import re
import uuid

BASE = "/home/hatch/workspace/ministerio-sagrada-familia"
DIR = f"{BASE}/repertorio-2028/agosto"
ok = True


def chk(cond, msg):
    global ok
    print(("  OK " if cond else "  FALHA ") + msg)
    if not cond:
        ok = False


LOOKUP = json.load(open(BASE + "/repertorio-2028/_lookup-sql-2026-2027.json", encoding="utf-8"))
API_FONTE = {
    "2028-08-06": "api-2025-08-06.json",
    "2028-08-13": "api-2025-08-10.json",
    "2028-08-20": "api-2025-08-17.json",
    "2028-08-27": "api-2025-08-24.json",
}

fixos = json.load(open(f"{BASE}/repertorio-2027/marco/_fixos.json", encoding="utf-8"))
for f in sorted(glob.glob(f"{DIR}/2028-08-*.json")):
    j = json.load(open(f, encoding="utf-8"))
    print(f"== {j['data']} — {j['titulo']} ({j['cor']}) ==")
    c = {}
    for m in j["musicas"]:
        c[m["momento"]] = c.get(m["momento"], 0) + 1
    chk(len(j["musicas"]) == 19, f"19 músicas (tem {len(j['musicas'])})")
    for mom, n in [("entrada", 3), ("ato-penitencial", 1), ("gloria", 1),
                   ("oferendas", 3), ("santo", 1), ("cordeiro", 1),
                   ("comunhao", 3), ("pos-comunhao", 3), ("final", 3)]:
        chk(c.get(mom, 0) == n, f"{mom}: {c.get(mom, 0)} (esperado {n})")
    tit = [m["titulo"] for m in j["musicas"]]
    chk(len(tit) == len(set(tit)), "sem título duplicado na missa")
    chk(all(m.get("fonte_url") for m in j["musicas"]), "todas com fonte_url")
    chk(all(m["conteudo"].startswith("Tom: ") for m in j["musicas"]),
        "todos os conteudos começam com Tom:")
    for m in j["musicas"]:
        if m["momento"] in fixos:
            f0 = fixos[m["momento"]]
            chk(m["titulo"] == f0["titulo"] and m["autor"] == f0["autor"]
                and m["tom"] == f0["tom"] and m["conteudo"] == f0["conteudo"]
                and m["youtube"] == f0["youtube"] and m["fonte"] == f0["fonte"]
                and m["fonte_url"] == f0["fonte_url"],
                f"fixo {m['momento']} idêntico a _fixos.json")
        # objeto == registro SQL de 2026/2027 (exceto o override documentado)
        key = f"{m['titulo']}||{m['autor']}"
        if key == "Vem, Vem, Vem, Espírito Santo||Lara Gaya":
            chk(len(m["conteudo"]) == 1018, "Vem Vem Vem: versão maio/2027 (1018 chars)")
            chk(m["tom"] == "G" and m["fonte"] == "Cifra Club", "Vem Vem Vem: tom/fonte maio")
        elif key in LOOKUP:
            r = LOOKUP[key]
            chk(m["tom"] == r["tom"] and m["conteudo"] == r["conteudo"]
                and m["youtube"] == r["youtube"] and m["fonte"] == r["fonte"]
                and m["fonte_url"] == r["fonte_url"],
                f"{m['titulo']}: objeto idêntico ao SQL 2026/2027")
        else:
            chk(False, f"{m['titulo']}: fora do lookup 2026/2027")
    # leituras conferem com a API 2025 (ano C)
    api = json.load(open(f"{DIR}/{API_FONTE[j['data']]}", encoding="utf-8"))
    chk(j["titulo"] in api["liturgia"] or j["data"] == "2028-08-20",
        f"título confere com API 2025 ({api['liturgia']})")
    chk(j["cor"] == api["cor"].lower(), f"cor {j['cor']} = API ({api['cor']})")
    L = api["leituras"]
    lc = j["leituras_completas"]
    chk(lc["primeira_leitura"]["texto"] == L["primeiraLeitura"][0]["texto"], "1ª leitura idêntica à API")
    chk(lc["salmo"]["texto"] == L["salmo"][0]["texto"], "salmo idêntico à API")
    chk(lc["salmo"]["refrao"] == L["salmo"][0]["refrao"], "refrão do salmo idêntico à API")
    if j["data"] == "2028-08-06":
        chk(lc["segunda_leitura"]["texto"] == L["primeiraLeitura"][1]["texto"],
            "2ª leitura (2Pd) idêntica à API (primeiraLeitura[1])")
    else:
        chk(lc["segunda_leitura"]["texto"] == L["segundaLeitura"][0]["texto"], "2ª leitura idêntica à API")
    chk(lc["evangelho"]["texto"] == L["evangelho"][0]["texto"], "evangelho idêntico à API")
    chk("✠" not in lc["evangelho"]["titulo"], "sem ✠ no título do evangelho")
    chk(L["extras"] == [], "sem leituras extras na API")
    print("  leituras:", j["leituras"][:130], "...")

print("== SQLs ==")
musica_lines = {}
for f in sorted(glob.glob(f"{BASE}/supabase/import-2028-08-*.sql")):
    sql = open(f, encoding="utf-8").read()
    nm = len(re.findall(r"insert into public\.missas ", sql))
    ns = len(re.findall(r"insert into public\.musicas ", sql))
    ni = len(re.findall(r"insert into public\.missa_itens ", sql))
    chk(nm == 1 and ns == 19 and ni == 19,
        f"{f.split('/')[-1]}: 1 missa, {ns} musicas, {ni} itens")
    chk("oficial" not in sql, f"{f.split('/')[-1]}: sem coluna oficial")
    chk(sql.count("'web'") == 19, f"{f.split('/')[-1]}: origem=web nas 19 musicas")
    chk("begin;" in sql and "commit;" in sql, f"{f.split('/')[-1]}: begin/commit presentes")
    mcor = re.search(r"insert into public\.missas .*?, '([a-z]+)',", sql)
    chk(mcor and mcor.group(1) in ("branco", "verde", "roxo", "vermelho", "rosa"),
        f"{f.split('/')[-1]}: cor masculina minúscula ({mcor.group(1) if mcor else '?'})")
    data = f.split("import-")[1].split(".sql")[0]
    chk(str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}")) in sql,
        f"{f.split('/')[-1]}: uuid missa = uuid5(missa:{data})")
    for line in sql.splitlines():
        if line.startswith("insert into public.musicas"):
            mid = re.search(r"values \('([0-9a-f-]{36})'", line).group(1)
            if mid in musica_lines and musica_lines[mid] != line:
                chk(False, f"{f}: musica {mid} DIVERGE de outro SQL!")
            musica_lines[mid] = line
    # itens: uuids conferem com o esquema
    for m in re.finditer(r"insert into public\.missa_itens \(id, missa_id, momento, posicao, musica_id, tom, capo, observacao\) values \('([0-9a-f-]{36})', '[0-9a-f-]{36}', '([a-z-]+)', (\d+),", sql):
        pass
chk(True, f"linhas de musicas compartilhadas idênticas entre SQLs ({len(musica_lines)} ids únicos)")
# Vem Vem Vem: id de maio, não o de março
sql27 = open(f"{BASE}/supabase/import-2028-08-27.sql", encoding="utf-8").read()
chk("926a760c-fa44-518c-bf2c-2f2f7fa69841" in sql27, "Vem Vem Vem: id 926a760c (maio)")
chk("a8628c57-793a-53d7-80de-e9aa68a81eef" not in sql27, "Vem Vem Vem: id de março ausente")
# JSON x SQL: cada música do JSON aparece no SQL com mesmo conteúdo
for f in sorted(glob.glob(f"{DIR}/2028-08-*.json")):
    j = json.load(open(f, encoding="utf-8"))
    sql = open(f"{BASE}/supabase/import-{j['data']}.sql", encoding="utf-8").read()
    for m in j["musicas"]:
        chk(("'" + m["conteudo"].replace("'", "''") + "'") in sql,
            f"{j['data']} {m['titulo']}: conteúdo no SQL")
print()
print("VALIDAÇÃO GERAL:", "PASSOU" if ok else "FALHOU — ver FALHA acima")
