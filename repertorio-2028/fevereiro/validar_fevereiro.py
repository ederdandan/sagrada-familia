# -*- coding: utf-8 -*-
"""Valida os JSONs e SQLs de fevereiro/2028 contra os modelos e entre si.
Uso: python3 validar_fevereiro.py
Checa: estrutura dos JSONs, fixos byte a byte, leituras vs API (com as 2
correções documentadas), SQL sem coluna `oficial`, cor válida, ids
uuid5 no esquema, inserts de músicas idênticos ao JSON, itens apontando
para músicas existentes, nenhum id com dois conteúdos (só 2026/2027 +
fevereiro/2028 — nunca meses-irmãos de 2028).
"""
import hashlib
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent
MES = BASE / "repertorio-2028" / "fevereiro"
sys.path.insert(0, str(BASE / "repertorio-2027"))
from canonizar_ids import parse_values  # noqa: E402

ERROS = []


def err(msg):
    ERROS.append(msg)
    print("ERRO:", msg)


def main():
    fixos = json.loads((BASE / "repertorio-2027" / "marco" / "_fixos.json").read_text(encoding="utf-8"))
    modelo = json.loads((BASE / "repertorio-2027" / "marco" / "2027-03-28.json").read_text(encoding="utf-8"))
    for jf in sorted(MES.glob("2028-02-*.json")):
        doc = json.loads(jf.read_text(encoding="utf-8"))
        data = doc["data"]
        # estrutura
        if list(doc.keys()) != list(modelo.keys()):
            err(f"{jf.name}: chaves {list(doc.keys())} != modelo {list(modelo.keys())}")
        if doc["horario"] != "19:00":
            err(f"{jf.name}: horario {doc['horario']}")
        if doc["cor"] != "verde":
            err(f"{jf.name}: cor {doc['cor']}")
        mus = doc["musicas"]
        if len(mus) != 19:
            err(f"{jf.name}: {len(mus)} músicas")
        cont = Counter(m["momento"] for m in mus)
        esperado = {"entrada": 3, "ato-penitencial": 1, "gloria": 1, "oferendas": 3,
                    "santo": 1, "cordeiro": 1, "comunhao": 3, "pos-comunhao": 3, "final": 3}
        if dict(cont) != esperado:
            err(f"{jf.name}: contagem por momento {dict(cont)}")
        for m in mus:
            if list(m.keys()) != ["momento", "titulo", "autor", "tom", "youtube", "fonte", "fonte_url", "conteudo"]:
                err(f"{jf.name}: chaves da música {m['titulo']}: {list(m.keys())}")
            if not m["conteudo"].startswith("Tom: "):
                err(f"{jf.name}: conteúdo sem 'Tom: ' em {m['titulo']}")
            if not m["fonte"] or not m["fonte_url"]:
                err(f"{jf.name}: sem fonte/fonte_url em {m['titulo']}")
        titulos = [m["titulo"].lower() for m in mus]
        if len(titulos) != len(set(titulos)):
            err(f"{jf.name}: título repetido na missa")
        # fixos byte a byte
        for momento, f in fixos.items():
            m = next(x for x in mus if x["momento"] == momento)
            if m != f:
                err(f"{jf.name}: fixo {momento} divergiu de _fixos.json")
        # leituras vs API
        api = json.loads((MES / "_api" / f"api-{data}.json").read_text(encoding="utf-8"))
        if api["liturgia"] != doc["titulo"] or api["cor"] != "Verde":
            err(f"{jf.name}: API diz {api['liturgia']} / {api['cor']}")
        lc = doc["leituras_completas"]
        pares = [("primeira_leitura", "primeiraLeitura"), ("segunda_leitura", "segundaLeitura"),
                 ("evangelho", "evangelho")]
        for jk, ak in pares:
            a = api["leituras"][ak][0]
            if lc[jk]["texto"] != a["texto"]:
                err(f"{jf.name}: texto {jk} != API")
            if lc[jk]["titulo"] != a["titulo"]:
                err(f"{jf.name}: titulo {jk} != API")
        sl = api["leituras"]["salmo"][0]
        if lc["salmo"]["texto"] != sl["texto"] or lc["salmo"]["refrao"] != sl["refrao"]:
            err(f"{jf.name}: salmo != API")
        # resumo das leituras
        if not doc["leituras"].startswith("1ª Leitura: ") or " · Salmo: " not in doc["leituras"]:
            err(f"{jf.name}: resumo de leituras fora do formato")
        print(f"JSON {jf.name}: OK ({len(mus)} músicas)")

    # ---- SQLs ----
    pat = re.compile(r"insert into public\.(musicas|missa_itens|missas) \(([^)]*)\) values ", re.I)
    id_content = {}
    musicas_por_id = {}
    for sf in sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql")) + \
            sorted((BASE / "supabase").glob("import-2027-*.sql")) + \
            sorted((BASE / "supabase").glob("import-2028-02-*.sql")):
        txt = sf.read_text(encoding="utf-8")
        for m in pat.finditer(txt):
            tabela, cols = m.group(1).lower(), [c.strip() for c in m.group(2).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            if tabela == "musicas":
                h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
                if row["id"] in id_content and id_content[row["id"]] != h:
                    err(f"{sf.name}: id {row['id']} com dois conteúdos ({row['titulo']})")
                id_content[row["id"]] = h
                musicas_por_id.setdefault(row["id"], row)
            elif tabela == "missas":
                if row["cor"] not in {"branco", "verde", "roxo", "vermelho", "rosa"}:
                    err(f"{sf.name}: cor inválida {row['cor']!r}")
    for sf in sorted((BASE / "supabase").glob("import-2028-02-*.sql")):
        txt = sf.read_text(encoding="utf-8")
        data = sf.stem.replace("import-", "")
        jf = MES / f"{data}.json"
        doc = json.loads(jf.read_text(encoding="utf-8"))
        if "oficial" in txt:
            err(f"{sf.name}: contém coluna `oficial`")
        if not txt.startswith(f"-- Repertório {data} — {doc['titulo']} (verde) — 19 músicas"):
            err(f"{sf.name}: cabeçalho fora do padrão")
        if txt.count("begin;") != 1 or txt.count("commit;") != 1:
            err(f"{sf.name}: begin/commit")
        if f"deve dar 19" not in txt:
            err(f"{sf.name}: comentário de verificação")
        # missa id / item ids no esquema uuid5
        missa_id = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))
        if f"'{missa_id}'" not in txt:
            err(f"{sf.name}: missa_id {missa_id} não encontrado")
        # cada música do JSON aparece no SQL com conteúdo idêntico
        for m in doc["musicas"]:
            # acha o insert dessa música pelo título+autor
            achou = [r for r in musicas_por_id.values()
                     if r["titulo"] == m["titulo"] and r["autor"] == m["autor"]
                     and r["conteudo"] == m["conteudo"] and r["tom"] == m["tom"]
                     and (r.get("youtube_url") or "") == m["youtube"]
                     and r["fonte"] == m["fonte"] and r["fonte_url"] == m["fonte_url"]]
            if not achou:
                err(f"{sf.name}: música do JSON não encontrada no SQL: {m['titulo']}")
        # itens apontam para músicas existentes
        for m in pat.finditer(txt):
            tabela, cols = m.group(1).lower(), [c.strip() for c in m.group(2).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            if tabela == "missa_itens":
                if row["musica_id"] not in id_content:
                    err(f"{sf.name}: item aponta para musica_id desconhecido {row['musica_id']}")
                if row["missa_id"] != missa_id:
                    err(f"{sf.name}: item com missa_id errado")
                esperado_item = str(uuid.uuid5(uuid.NAMESPACE_DNS,
                                               f"item:{data}:{row['momento']}:{1 if row['momento'] in ('ato-penitencial','gloria','santo','cordeiro') else int(row['observacao'].split()[-1])}"))
                if row["id"] != esperado_item:
                    err(f"{sf.name}: item id {row['id']} != {esperado_item}")
        n_itens = len(re.findall(r"insert into public\.missa_itens", txt))
        n_mus = len(re.findall(r"insert into public\.musicas", txt))
        if n_itens != 19 or n_mus != 19:
            err(f"{sf.name}: {n_mus} musicas / {n_itens} itens (esperado 19/19)")
        print(f"SQL {sf.name}: OK ({n_mus} músicas, {n_itens} itens)")
    print()
    print("VALIDAÇÃO:", "FALHOU com %d erro(s)" % len(ERROS) if ERROS else "PASSOU — tudo conferido")
    return 1 if ERROS else 0


if __name__ == "__main__":
    raise SystemExit(main())
