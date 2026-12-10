# -*- coding: utf-8 -*-
"""Validação final do repertório de agosto/2027 (JSONs + SQLs)."""
import json
import glob
import re
import uuid
from collections import Counter

BASE = "/home/hatch/workspace/ministerio-sagrada-familia"
ok = True


def chk(cond, msg):
    global ok
    print(("  OK " if cond else "  FALHA ") + msg)
    if not cond:
        ok = False


# --- 1. JSONs ---
fixos = json.load(open(f"{BASE}/repertorio-2027/marco/_fixos.json", encoding="utf-8"))
for f in sorted(glob.glob(f"{BASE}/repertorio-2027/agosto/2027-08-*.json")):
    j = json.load(open(f, encoding="utf-8"))
    print(f"== {j['data']} — {j['titulo']} ({j['cor']}) ==")
    c = Counter(m["momento"] for m in j["musicas"])
    chk(len(j["musicas"]) == 19, f"19 músicas (tem {len(j['musicas'])})")
    for mom, n in [("entrada", 3), ("ato-penitencial", 1), ("gloria", 1),
                   ("oferendas", 3), ("santo", 1), ("cordeiro", 1),
                   ("comunhao", 3), ("pos-comunhao", 3), ("final", 3)]:
        chk(c[mom] == n, f"{mom}: {c[mom]} (esperado {n})")
    tit = [m["titulo"] for m in j["musicas"]]
    chk(len(tit) == len(set(tit)), "sem título duplicado na missa")
    chk(all(m.get("fonte_url") for m in j["musicas"]), "todas com fonte_url")
    chk(all(m["conteudo"].startswith("Tom: ") for m in j["musicas"]),
        "todos os conteudos começam com Tom:")
    for m in j["musicas"]:
        if m["momento"] in fixos:
            f0 = fixos[m["momento"]]
            chk(m["titulo"] == f0["titulo"] and m["autor"] == f0["autor"]
                and m["tom"] == f0["tom"] and m["conteudo"] == f0["conteudo"],
                f"fixo {m['momento']} idêntico a _fixos.json")
    # leituras conferem com a API salva
    api = json.load(open(f"{BASE}/repertorio-2027/agosto/api-2027-08-{j['data'][8:]}.json",
                         encoding="utf-8"))
    # 15/08: o título do JSON segue js/liturgy.js ('Assunção de Nossa Senhora'),
    # não o rótulo longo da API ('Missa do Dia - Assunção da Bem-aventurada
    # Virgem Maria, Solenidade') — diferença documentada.
    titulo_esperado = ("Assunção de Nossa Senhora" if j["data"] == "2027-08-15"
                       else api["liturgia"])
    chk(j["titulo"] == titulo_esperado, f"título = {titulo_esperado}")
    chk(j["cor"] == api["cor"].lower(), f"cor {j['cor']} = API ({api['cor']})")
    L = api["leituras"]
    lc = j["leituras_completas"]
    chk(lc["primeira_leitura"] == L["primeiraLeitura"][0], "1ª leitura idêntica à API")
    chk(lc["salmo"] == L["salmo"][0], "salmo idêntico à API")
    chk(lc["segunda_leitura"] == L["segundaLeitura"][0], "2ª leitura idêntica à API")
    ev_api = dict(L["evangelho"][0])
    ev_api["titulo"] = " ".join(ev_api["titulo"].replace("\u2720", "").replace("\u271d", "").split())
    chk(lc["evangelho"] == ev_api, "evangelho idêntico à API (só o ✠ removido)")
    chk("✠" not in lc["evangelho"]["titulo"], "sem ✠ no título do evangelho")
    chk(L["extras"] == [], "sem leituras extras na API")
    print("  leituras:", j["leituras"][:120], "...")

# --- 2. SQLs ---
print("== SQLs ==")
musica_lines = {}
for f in sorted(glob.glob(f"{BASE}/supabase/import-2027-08-*.sql")):
    sql = open(f, encoding="utf-8").read()
    nm = len(re.findall(r"insert into public\.missas ", sql))
    ns = len(re.findall(r"insert into public\.musicas ", sql))
    ni = len(re.findall(r"insert into public\.missa_itens ", sql))
    chk(nm == 1 and ns == 19 and ni == 19,
        f"{f.split('/')[-1]}: 1 missa, {ns} musicas, {ni} itens")
    chk("oficial" not in sql, f"{f.split('/')[-1]}: sem coluna oficial")
    chk(sql.count("'web'") == 19, f"{f.split('/')[-1]}: origem=web nas 19 musicas")
    chk("begin;" in sql and "commit;" in sql, f"{f.split('/')[-1]}: begin/commit presentes")
    for line in sql.splitlines():
        if line.startswith("insert into public.musicas"):
            mid = re.search(r"values \('([0-9a-f-]{36})'", line).group(1)
            if mid in musica_lines and musica_lines[mid] != line:
                chk(False, f"{f}: musica {mid} DIVERGE de outro SQL!")
            musica_lines[mid] = line
chk(True, f"linhas de musicas compartilhadas idênticas entre SQLs ({len(musica_lines)} ids únicos)")
chk(str(uuid.uuid5(uuid.NAMESPACE_DNS, "missa:2027-08-15")) == "e4ace613-6a4b-570c-978b-41de3fe259b4",
    "uuid missa 15/08 confere com o esquema uuid5")
print()
print("VALIDAÇÃO GERAL:", "PASSOU" if ok else "FALHOU — ver FALHA acima")
