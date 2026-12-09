# -*- coding: utf-8 -*-
"""Validação final do repertório de DEZEMBRO/2028 (só leitura).

Uso: python3 validar_dezembro_2028.py
Confere JSONs x SQLs x _fixos.json x API, e as regras do mês.
"""
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gen_sql_dezembro_2028 import parse_values, MUSICAS_RE  # noqa: E402

BASE = Path(__file__).resolve().parent.parent
DEZ = BASE / "repertorio-2028" / "dezembro"
FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json"))
CORES = {"branco", "verde", "roxo", "vermelho", "rosa"}
DATAS = ["2028-12-03", "2028-12-10", "2028-12-17", "2028-12-24", "2028-12-31"]
erros = []


def err(msg):
    erros.append(msg)
    print("ERRO:", msg)


for data in DATAS:
    j = json.load(open(DEZ / f"{data}.json", encoding="utf-8"))
    sql = (BASE / "supabase" / f"import-{data}.sql").read_text(encoding="utf-8")
    print(f"== {data} — {j['titulo']} ({j['cor']})")

    # estrutura do JSON
    if j["data"] != data:
        err(f"{data}: campo data divergente")
    if j.get("horario") != "19:00":
        err(f"{data}: horario != 19:00")
    if "leituras_completas" not in j:
        err(f"{data}: sem leituras_completas")
    lc = j["leituras_completas"]
    for k in ("primeira_leitura", "salmo", "segunda_leitura", "evangelho"):
        if k not in lc:
            err(f"{data}: leituras_completas sem {k}")
    # leituras conferem com o arquivo da API?
    api = json.load(open(DEZ / f"api-{data}.json", encoding="utf-8"))
    L = api["leituras"]
    if lc["primeira_leitura"]["referencia"].replace(",", ", ").replace(".", ". ") != L["primeiraLeitura"][0]["referencia"] and lc["primeira_leitura"]["referencia"] != re.sub(r"\.\s+", ".", re.sub(r",\s+", ",", L["primeiraLeitura"][0]["referencia"])):
        err(f"{data}: 1ª leitura divergente da API")
    if lc["evangelho"]["referencia"] != re.sub(r"\.\s+", ".", re.sub(r",\s+", ",", L["evangelho"][0]["referencia"])):
        err(f"{data}: evangelho divergente da API")
    if "✠" in lc["evangelho"]["titulo"] or "\xa0" in lc["evangelho"]["titulo"]:
        err(f"{data}: título do evangelho com ✠/NBSP")

    # contagens por momento
    cont = Counter(m["momento"] for m in j["musicas"])
    for mom in ("entrada", "oferendas", "comunhao", "pos-comunhao", "final"):
        if cont[mom] != 3:
            err(f"{data}: {mom} tem {cont[mom]} opções (esperado 3)")
    for mom in ("ato-penitencial", "santo", "cordeiro"):
        if cont[mom] != 1:
            err(f"{data}: {mom} tem {cont[mom]} (esperado 1)")
    if cont["gloria"] != (1 if data == "2028-12-31" else 0):
        err(f"{data}: gloria com {cont['gloria']} (esperado {1 if data == '2028-12-31' else 0})")
    # sem repetição dentro da missa
    tit = [(m["momento"], m["titulo"]) for m in j["musicas"]]
    if len(tit) != len(set(tit)):
        err(f"{data}: música repetida dentro da missa")
    # fixos byte a byte
    for fixo, ref in FIXOS.items():
        ach = [m for m in j["musicas"] if m["momento"] == fixo]
        if data == "2028-12-31" or fixo != "gloria":
            if len(ach) != 1:
                err(f"{data}: fixo {fixo} ausente/duplicado")
            elif ach[0] != ref:
                err(f"{data}: fixo {fixo} difere de _fixos.json")
    # fonte/fonte_url/youtube
    for m in j["musicas"]:
        if not m.get("fonte") or not m.get("fonte_url"):
            err(f"{data}: {m['titulo']} sem fonte/fonte_url")
        if not m.get("conteudo", "").startswith("Tom: "):
            err(f"{data}: {m['titulo']} sem 'Tom: ' no conteúdo")
        if m.get("youtube") and not m["youtube"].startswith("https://www.youtube.com/watch?v="):
            err(f"{data}: {m['titulo']} com youtube fora do padrão")

    # SQL
    if "oficial" in sql:
        err(f"{data}: SQL contém 'oficial'")
    if "begin;" not in sql or "commit;" not in sql:
        err(f"{data}: SQL sem begin/commit")
    m_missa = re.search(
        r"insert into public\.missas \(id, data, horario, titulo, cor, observacoes\) values \('([0-9a-f-]{36})', '(\d{4}-\d{2}-\d{2})', '([^']*)', '((?:[^']|'')*)', '([^']*)',",
        sql,
    )
    if not m_missa:
        err(f"{data}: insert de missas não encontrado")
    else:
        mid, mdata, _hor, _tit, cor = m_missa.groups()
        if mid != str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}")):
            err(f"{data}: missa id fora do esquema uuid5")
        if mdata != data:
            err(f"{data}: missa data divergente")
        if cor not in CORES:
            err(f"{data}: cor {cor!r} fora do CHECK")
        if cor != j["cor"].lower().replace("branca", "branco").replace("roxa", "roxo").replace("vermelha", "vermelho"):
            err(f"{data}: cor SQL {cor!r} != JSON {j['cor']!r}")
    # musicas do SQL
    mus_sql = {}
    for m in MUSICAS_RE.finditer(sql):
        cols = [c.strip() for c in m.group(1).split(",")]
        vals, _ = parse_values(sql, m.end())
        row = dict(zip(cols, vals))
        if row.get("origem") != "web":
            err(f"{data}: {row['titulo']} origem != web")
        if row["id"] in mus_sql and mus_sql[row["id"]]["conteudo"] != row["conteudo"]:
            err(f"{data}: id {row['id']} com dois conteúdos")
        mus_sql[row["id"]] = row
    if len(mus_sql) != len(j["musicas"]):
        err(f"{data}: SQL tem {len(mus_sql)} músicas, JSON tem {len(j['musicas'])}")
    # itens do SQL
    itens = []
    for m in re.finditer(r"insert into public\.missa_itens \(([^)]*)\) values ", sql):
        cols = [c.strip() for c in m.group(1).split(",")]
        vals, _ = parse_values(sql, m.end())
        itens.append(dict(zip(cols, vals)))
    if len(itens) != len(j["musicas"]):
        err(f"{data}: SQL tem {len(itens)} itens, JSON tem {len(j['musicas'])}")
    if [i["posicao"] for i in itens] != list(range(len(itens))):
        err(f"{data}: posicao não sequencial 0..n")
    if len({i["id"] for i in itens}) != len(itens):
        err(f"{data}: item id duplicado")
    for i in itens:
        if i["musica_id"] not in mus_sql:
            err(f"{data}: item {i['momento']} aponta para musica desconhecida")
        if i["missa_id"] != m_missa.group(1):
            err(f"{data}: item com missa_id divergente")
    # JSON x SQL: mesmo conjunto (titulo, autor, tom)
    js = {(m["titulo"], m["autor"], m["tom"]) for m in j["musicas"]}
    ss = {(r["titulo"], r["autor"], r["tom"]) for r in mus_sql.values()}
    if js != ss:
        err(f"{data}: JSON x SQL divergem: só JSON={js-ss} só SQL={ss-js}")
    # conteúdo byte-idêntico JSON x SQL
    for m in j["musicas"]:
        cand = [r for r in mus_sql.values() if r["titulo"] == m["titulo"] and r["autor"] == m["autor"]]
        if cand and cand[0]["conteudo"] != m["conteudo"]:
            err(f"{data}: conteúdo de {m['titulo']} difere entre JSON e SQL")
        if cand and cand[0]["youtube_url"] != (m.get("youtube") or ""):
            err(f"{data}: youtube de {m['titulo']} difere entre JSON e SQL")
    print(f"   {len(j['musicas'])} músicas, {len(itens)} itens, {len(mus_sql)} ids — OK")

# sem repetição no Advento (exceto fixos)
usos = Counter()
for data in DATAS[:4]:
    d = json.load(open(DEZ / f"{data}.json", encoding="utf-8"))
    for m in d["musicas"]:
        if m["momento"] not in ("ato-penitencial", "santo", "cordeiro"):
            usos[(m["titulo"], m["autor"])] += 1
reps = {k: v for k, v in usos.items() if v > 1}
if reps:
    err(f"repetições no Advento: {reps}")
else:
    print("Advento sem repetições no mês — OK")

print()
print("ERROS:", len(erros))
for e in erros:
    print(" -", e)
raise SystemExit(1 if erros else 0)
