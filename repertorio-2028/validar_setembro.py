# -*- coding: utf-8 -*-
"""Validação final do repertório de setembro/2028 (JSONs). Adaptado de
repertorio-2027/validar_agosto.py.

Diferenças: a API não cobre 2028 — as leituras de 22º/23º/25º OT (ciclo C)
são conferidas com as respostas da API de 2025 (api-2025-*.json) e as do 24º
com a transcrição do roteiro de 11/09/2022 (ver build_setembro.py).
"""
import json
import glob

BASE = "/home/hatch/workspace/ministerio-sagrada-familia"
ok = True


def chk(cond, msg):
    global ok
    print(("  OK " if cond else "  FALHA ") + msg)
    if not cond:
        ok = False


fixos = json.load(open(f"{BASE}/repertorio-2027/marco/_fixos.json", encoding="utf-8"))
API = {
    "2028-09-03": f"{BASE}/repertorio-2028/setembro/api-2025-08-31.json",
    "2028-09-10": f"{BASE}/repertorio-2028/setembro/api-2025-09-07.json",
    "2028-09-24": f"{BASE}/repertorio-2028/setembro/api-2025-09-21.json",
}
for f in sorted(glob.glob(f"{BASE}/repertorio-2028/setembro/2028-09-*.json")):
    j = json.load(open(f, encoding="utf-8"))
    print(f"== {j['data']} — {j['titulo']} ({j['cor']}) ==")
    c = Counter = __import__("collections").Counter(m["momento"] for m in j["musicas"])
    chk(len(j["musicas"]) == 19, f"19 músicas (tem {len(j['musicas'])})")
    for mom, n in [("entrada", 3), ("ato-penitencial", 1), ("gloria", 1),
                   ("oferendas", 3), ("santo", 1), ("cordeiro", 1),
                   ("comunhao", 3), ("pos-comunhao", 3), ("final", 3)]:
        chk(c[mom] == n, f"{mom}: {c[mom]} (esperado {n})")
    tit = [m["titulo"] for m in j["musicas"]]
    chk(len(tit) == len(set(tit)), "sem título duplicado na missa")
    chk(all(m.get("fonte_url") for m in j["musicas"]), "todas com fonte_url")
    chk(all(m.get("fonte") for m in j["musicas"]), "todas com fonte")
    chk(all(m["conteudo"].startswith("Tom: ") for m in j["musicas"]),
        "todos os conteudos começam com Tom:")
    chk(all((not m.get("youtube")) or m["youtube"].startswith("https://www.youtube.com/watch?v=")
            for m in j["musicas"]), "youtubes em formato válido")
    for m in j["musicas"]:
        if m["momento"] in fixos:
            f0 = fixos[m["momento"]]
            chk(m["titulo"] == f0["titulo"] and m["autor"] == f0["autor"]
                and m["tom"] == f0["tom"] and m["conteudo"] == f0["conteudo"]
                and m["youtube"] == f0["youtube"] and m["fonte_url"] == f0["fonte_url"],
                f"fixo {m['momento']} idêntico a _fixos.json")
    if j["data"] in API:
        api = json.load(open(API[j["data"]], encoding="utf-8"))
        chk(j["titulo"] == api["liturgia"], f"título = {api['liturgia']}")
        chk(j["cor"] == api["cor"].lower(), f"cor {j['cor']} = API ({api['cor']})")
        L = api["leituras"]
        lc = j["leituras_completas"]
        chk(lc["primeira_leitura"] == L["primeiraLeitura"][0], "1ª leitura idêntica à API")
        chk(lc["salmo"] == L["salmo"][0], "salmo idêntico à API")
        chk(lc["segunda_leitura"] == L["segundaLeitura"][0], "2ª leitura idêntica à API")
        ev_api = dict(L["evangelho"][0])
        ev_api["titulo"] = " ".join(ev_api["titulo"].replace("✠", "").replace("✝", "").split())
        chk(lc["evangelho"] == ev_api, "evangelho idêntico à API")
        chk("✠" not in lc["evangelho"]["titulo"], "sem ✠ no título do evangelho")
    else:
        # 24º OT: conferido contra o roteiro de 11/09/2022 (fonte em build_setembro.py)
        chk(j["titulo"] == "24º Domingo do Tempo Comum", "título = 24º Domingo do Tempo Comum")
        chk(j["cor"] == "verde", "cor verde")
        lc = j["leituras_completas"]
        chk(lc["primeira_leitura"]["referencia"] == "Ex 32,7-11.13-14", "1ª leitura Ex 32,7-11.13-14")
        chk(lc["salmo"]["referencia"] == "Sl 50(51)", "salmo Sl 50(51)")
        chk(lc["salmo"]["refrao"] == "Vou agora, levantar-me, volto à casa do meu pai.", "refrão do salmo")
        chk(lc["segunda_leitura"]["referencia"] == "1Tm 1,12-17", "2ª leitura 1Tm 1,12-17")
        chk(lc["evangelho"]["referencia"] == "Lc 15,1-32 ou 1-10", "evangelho Lc 15,1-32 ou 1-10")
        chk("✠" not in lc["evangelho"]["titulo"], "sem ✠ no título do evangelho")

print("\nRESULTADO:", "OK" if ok else "FALHAS — ver acima")
raise SystemExit(0 if ok else 1)
