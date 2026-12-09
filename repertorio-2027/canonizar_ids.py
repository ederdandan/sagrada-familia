#!/usr/bin/env python3
"""Canoniza os IDs de músicas nos SQLs de importação de um ano.

Problema: janeiro/fevereiro de 2027 usaram uuid5('musica-2027:<titulo>|<autor>')
e março em diante uuid5('musica:<titulo>|<autor>'); dezembro/2026 usou outro
esquema. O mesmo (título, autor) pode ter 2-3 ids diferentes no repo, e o
mesmo id pode ter 2 conteúdos diferentes. Importar assim duplica músicas
no Acervo ou sobrescreve a cifra conforme a ordem dos SQLs.

Regra (ordem cronológica, dezembro/2026 primeiro):
- mesmo (título, autor) + mesmo conteúdo -> UM id (o da primeira ocorrência);
- mesmo (título, autor) + conteúdo diferente -> id NOVO e determinístico
  (uuid5 'musica:<titulo>|<autor>|<sha1(conteudo)[:8]>');
- os missa_itens do arquivo são reescritos junto com o id da música;
- a cor da missa é normalizada para o CHECK (minúsculas, masculino).

Os arquivos de dezembro/2026 são só referência (já estão no banco) e nunca
são reescritos. Uso: python3 canonizar_ids.py 2027  (ou 2028, 2029...).
"""
import glob
import hashlib
import re
import sys
import uuid

DNS = uuid.NAMESPACE_DNS
CORES = {"branco", "verde", "roxo", "vermelho", "rosa"}
NORM_COR = {
    "branca": "branco", "Branca": "branco", "Branco": "branco",
    "roxa": "roxo", "Roxa": "roxo", "Roxo": "roxo",
    "vermelha": "vermelho", "Vermelha": "vermelho", "Vermelho": "vermelho",
    "Verde": "verde", "Rosa": "rosa",
}


def parse_values(s, i):
    """Lê a lista de valores entre parênteses a partir de s[i]=='('.
    Devolve (lista de valores, índice após ')'). Valor é str, None ou int.
    Strings SQL usam '' como aspa escapada; NULL vira None."""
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
        raise ValueError(f"caractere inesperado {s[i]!r} em {s[max(0,i-40):i+40]!r}")


def sql_str(v):
    return "NULL" if v is None else "'" + v.replace("'", "''") + "'"


def rebuild_insert(prefix, cols, vals):
    body = ", ".join(sql_str(v) if isinstance(v, str) or v is None else str(v) for v in vals)
    return f"{prefix} ({', '.join(cols)}) values ({body})"


def process_file(path, canon, id_content, rewrite):
    txt = open(path, encoding="utf-8").read()
    out = []
    pos = 0
    remap = {}  # id antigo -> id canônico (só dentro deste arquivo)
    stats = {"musicas": 0, "ids_trocados": 0, "cores": 0}
    # encontra inserts de musicas / missa_itens / missas, em ordem
    pat = re.compile(r"insert into public\.(musicas|missa_itens|missas) \(([^)]*)\) values ", re.I)
    for m in pat.finditer(txt):
        out.append(txt[pos:m.start()])
        tabela, cols = m.group(1).lower(), [c.strip() for c in m.group(2).split(",")]
        vals, end = parse_values(txt, m.end())
        # o statement continua com " on conflict ..." até o ";"
        semi = txt.index(";", end)
        tail = txt[end:semi]
        row = dict(zip(cols, vals))
        if tabela == "musicas":
            stats["musicas"] += 1
            key = (row["titulo"].strip(), row["autor"].strip())
            h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
            if key in canon and h in canon[key]:
                cid = canon[key][h]
            elif key in canon:
                cid = str(uuid.uuid5(DNS, f"musica:{key[0]}|{key[1]}|{h[:8]}"))
                canon[key][h] = cid
            else:
                cid = row["id"]
                canon[key] = {h: cid}
            if cid in id_content and id_content[cid] != h:
                raise ValueError(f"{path}: id {cid} com dois conteúdos: {key}")
            id_content[cid] = h
            if row["id"] != cid:
                remap[row["id"]] = cid
                stats["ids_trocados"] += 1
            row["id"] = cid
            vals = [row[c] for c in cols]
        elif tabela == "missa_itens":
            if row["musica_id"] in remap:
                row["musica_id"] = remap[row["musica_id"]]
            vals = [row[c] for c in cols]
        elif tabela == "missas":
            cor = NORM_COR.get(row["cor"], row["cor"])
            if cor not in CORES:
                raise ValueError(f"{path}: cor inválida {row['cor']!r}")
            if cor != row["cor"]:
                stats["cores"] += 1
            row["cor"] = cor
            vals = [row[c] for c in cols]
        prefix = f"insert into public.{tabela}"
        out.append(rebuild_insert(prefix, cols, vals) + tail + ";")
        pos = semi + 1
    out.append(txt[pos:])
    new = "".join(out)
    if rewrite and new != txt:
        open(path, "w", encoding="utf-8").write(new)
    return stats


def verify(files):
    """Re-lê tudo e confere as invariantes."""
    canon, id_content = {}, {}
    erros = []
    for f in files:
        txt = open(f, encoding="utf-8").read()
        pat = re.compile(r"insert into public\.(musicas|missa_itens|missas) \(([^)]*)\) values ", re.I)
        for m in pat.finditer(txt):
            tabela, cols = m.group(1).lower(), [c.strip() for c in m.group(2).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            if tabela == "musicas":
                key = (row["titulo"].strip(), row["autor"].strip())
                h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
                if row["id"] in id_content and id_content[row["id"]] != h:
                    erros.append(f"{f}: id {row['id']} com dois conteúdos ({key})")
                id_content[row["id"]] = h
                if key in canon and h in canon[key] and canon[key][h] != row["id"]:
                    erros.append(f"{f}: {(key)} conteúdo repetido com id diferente")
                canon.setdefault(key, {})[h] = row["id"]
            elif tabela == "missas" and row["cor"] not in CORES:
                erros.append(f"{f}: cor inválida {row['cor']!r}")
    # itens apontam para música existente?
    conhecidos = set(id_content)
    for f in files:
        txt = open(f, encoding="utf-8").read()
        pat = re.compile(r"insert into public\.missa_itens \(([^)]*)\) values ", re.I)
        for m in pat.finditer(txt):
            cols = [c.strip() for c in m.group(1).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            if row["musica_id"] not in conhecidos:
                erros.append(f"{f}: item aponta para musica_id desconhecido {row['musica_id']}")
    return erros


def main():
    ano = sys.argv[1] if len(sys.argv) > 1 else "2027"
    base = "supabase"
    ref = sorted(glob.glob(f"{base}/import-dezembro-2026-*.sql"))
    anteriores = []
    for a in ("2026", "2027", "2028", "2029"):
        if a < ano:
            anteriores += sorted(glob.glob(f"{base}/import-{a}-*.sql"))
    alvo = sorted(glob.glob(f"{base}/import-{ano}-*.sql"))
    if not alvo:
        print(f"nenhum SQL de {ano}"); return 1
    canon, id_content = {}, {}
    for f in ref + anteriores:
        process_file(f, canon, id_content, rewrite=False)
    total = {"musicas": 0, "ids_trocados": 0, "cores": 0}
    for f in alvo:
        st = process_file(f, canon, id_content, rewrite=True)
        for k in total:
            total[k] += st[k]
        print(f"{f}: {st['musicas']} músicas, {st['ids_trocados']} ids trocados, {st['cores']} cores normalizadas")
    erros = verify(ref + anteriores + alvo)
    if erros:
        print("ERROS NA VERIFICAÇÃO:")
        for e in erros:
            print(" -", e)
        return 1
    print(f"OK: {total['musicas']} músicas, {total['ids_trocados']} ids unificados, {total['cores']} cores normalizadas; verificação passou.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
