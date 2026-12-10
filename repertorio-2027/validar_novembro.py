# -*- coding: utf-8 -*-
"""Validação de novembro/2027 (mesmo padrão dos meses anteriores):
- estrutura por missa (3 por variável, 1 por fixo; sem Glória em 28/11)
- sem duplicata dentro da missa; todo conteudo começa com "Tom:"
- fixos byte a byte iguais a _fixos.json
- entradas reutilizadas byte a byte iguais ao arquivo-fonte declarado
  em build_novembro.py
- colisões titulo|autor em dezembro + jan..nov (nada de novo em novembro)
- SQLs: nº de inserts, ids, posicao sequencial, sem a coluna oficial
"""
import json, glob, re, sys
from collections import Counter, defaultdict

BASE = "."
REP = "repertorio-2027"
FIXOS = json.load(open(f"{REP}/_fixos.json", encoding="utf-8"))
VAR = ["entrada", "oferendas", "comunhao", "pos-comunhao", "final"]
FIX = ["ato-penitencial", "gloria", "santo", "cordeiro"]

erros = []


def erro(msg):
    erros.append(msg)
    print("ERRO:", msg)


# ---- 1. estrutura dos JSONs de novembro
for data in ["2027-11-07", "2027-11-14", "2027-11-21", "2027-11-28"]:
    j = json.load(open(f"{REP}/novembro/{data}.json", encoding="utf-8"))
    c = Counter(m["momento"] for m in j["musicas"])
    for mom in VAR:
        if c[mom] != 3:
            erro(f"{data}: {mom} tem {c[mom]} músicas (esperado 3)")
    for mom in FIX:
        esp = 0 if (data == "2027-11-28" and mom == "gloria") else 1
        if c[mom] != esp:
            erro(f"{data}: {mom} tem {c[mom]} músicas (esperado {esp})")
    titulos = [m["titulo"] for m in j["musicas"]]
    if len(titulos) != len(set(titulos)):
        erro(f"{data}: título repetido na missa: {[t for t, n in Counter(titulos).items() if n > 1]}")
    for m in j["musicas"]:
        if not m["conteudo"].startswith("Tom:"):
            erro(f"{data}: {m['titulo']} não começa com 'Tom:'")
        if not m.get("fonte"):
            erro(f"{data}: {m['titulo']} sem fonte")
        if not m.get("fonte_url") and m["titulo"] != "Vem, Senhor, Nossa Esperança":
            erro(f"{data}: {m['titulo']} sem fonte_url")
    # leituras completas presentes
    lc = j["leituras_completas"]
    for k in ["primeira_leitura", "salmo", "segunda_leitura", "evangelho"]:
        if not lc.get(k, {}).get("texto"):
            erro(f"{data}: leituras_completas sem {k}")
    if "✠" in json.dumps(lc, ensure_ascii=False):
        erro(f"{data}: ✠ ainda presente nas leituras")
    if "N,aquele" in json.dumps(lc, ensure_ascii=False) or "C,ontinuei" in json.dumps(lc, ensure_ascii=False):
        erro(f"{data}: glitch de OCR da API não corrigido")
    # fixos byte a byte
    for m in j["musicas"]:
        if m["momento"] in FIXOS:
            f = FIXOS[m["momento"]]
            for k in ["titulo", "autor", "tom", "youtube", "fonte", "fonte_url", "conteudo"]:
                if m[k] != f[k]:
                    erro(f"{data}: fixo {m['momento']} difere de _fixos.json no campo {k}")
    print(f"{data}: {len(j['musicas'])} músicas OK | {j['titulo']} ({j['cor']})")

# ---- 2. reuso verbatim contra o arquivo-fonte (build_novembro.py PLANOS)
sys.path.insert(0, REP)
import build_novembro as bn

for data, plano in bn.PLANOS.items():
    j = json.load(open(f"{REP}/novembro/{data}.json", encoding="utf-8"))
    por_titulo = {(m["titulo"], m["autor"]): m for m in j["musicas"]}
    for momento, titulo, autor, fonte in plano["itens"]:
        if titulo is None:
            continue
        alvo = por_titulo[(titulo, autor)]
        if fonte is None:
            esperado = dict(bn.NOVAS[(titulo, autor)])
        else:
            esperado = bn.buscar(fonte, titulo, autor)
        esperado["momento"] = momento
        for k in ["momento", "titulo", "autor", "tom", "youtube", "fonte", "fonte_url", "conteudo"]:
            if alvo[k] != esperado[k]:
                erro(f"{data}: {titulo} difere da fonte {fonte} no campo {k}")
print("reuso verbatim conferido")

# ---- 3. colisões titulo|autor em todos os meses
oc = defaultdict(list)
arquivos = sorted(
    glob.glob("repertorio-dezembro/2026-12-*.json")
    + glob.glob(f"{REP}/janeiro/2027-*.json")
    + glob.glob(f"{REP}/fevereiro/2027-*.json")
    + glob.glob(f"{REP}/marco/2027-*.json")
    + glob.glob(f"{REP}/abril/2027-*.json")
    + glob.glob(f"{REP}/maio/2027-*.json")
    + glob.glob(f"{REP}/junho/2027-*.json")
    + glob.glob(f"{REP}/julho/2027-*.json")
    + glob.glob(f"{REP}/agosto/2027-*.json")
    + glob.glob(f"{REP}/setembro/2027-*.json")
    + glob.glob(f"{REP}/outubro/2027-*.json")
    + glob.glob(f"{REP}/novembro/2027-*.json")
)
for p in arquivos:
    try:
        jj = json.load(open(p, encoding="utf-8"))
    except Exception as e:
        print("ignorado (não é missa):", p, e)
        continue
    if "musicas" not in jj:
        continue
    for m in jj["musicas"]:
        oc[(m["titulo"], m["autor"])].append(
            (p.split("/")[-1], m["tom"], m["conteudo"], m.get("youtube", ""), m.get("fonte_url", ""))
        )
prob = 0
novos = 0
for k, v in sorted(oc.items()):
    sigs = {(t, c, y, f) for _, t, c, y, f in v}
    if len(sigs) > 1:
        prob += 1
        print("DIVERGENTE:", k)
        for f, t, c, y, fu in v:
            print("   ", f, "| tom:", t, "| yt:", (y or "-")[:60])
    if any(f.startswith("2027-11") for f, _, _, _, _ in v):
        # pares que novembro usa
        pass
print(f"pares divergentes no repo todo: {prob} | total pares titulo|autor: {len(oc)}")
# pares de novembro divergentes?
for k, v in sorted(oc.items()):
    if any(f.startswith("2027-11") for f, _, _, _, _ in v):
        sigs = {(t, c, y, f) for _, t, c, y, f in v}
        if len(sigs) > 1:
            novos += 1
            print("DIVERGENTE ENVOLVENDO NOVEMBRO:", k)
print("divergências envolvendo novembro:", novos)

# ---- 4. SQLs
for data in ["2027-11-07", "2027-11-14", "2027-11-21", "2027-11-28"]:
    sql = open(f"supabase/import-{data}.sql", encoding="utf-8").read()
    if "oficial" in sql:
        erro(f"{data}: SQL menciona a coluna oficial")
    n_mus = sql.count("insert into public.musicas")
    n_it = sql.count("insert into public.missa_itens")
    n_missa = sql.count("insert into public.missas")
    if n_missa != 1:
        erro(f"{data}: {n_missa} inserts de missa")
    if n_mus != n_it:
        erro(f"{data}: {n_mus} músicas vs {n_it} itens")
    if not sql.strip().startswith("--") or "begin;" not in sql or "commit;" not in sql:
        erro(f"{data}: SQL sem begin/commit")
    # posicao sequencial 0..n-1
    poss = [int(x) for x in re.findall(r"values \('[^']+', '[^']+', '[^']+', (\d+), '", sql)]
    if poss != list(range(len(poss))):
        erro(f"{data}: posicao não sequencial: {poss}")
    # ids de missa/itens determinísticos (uuid5) — só confere formato
    if not re.search(r"insert into public\.missas \(id, data, horario, titulo, cor, observacoes\) values \('[0-9a-f-]{36}', '" + data + "'", sql):
        erro(f"{data}: insert da missa fora do padrão")
    print(f"{data}: SQL OK ({n_mus} músicas, {n_it} itens, posicao 0..{len(poss)-1})")

print()
print("TOTAL DE ERROS:", len(erros))
sys.exit(1 if erros else 0)
