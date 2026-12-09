# -*- coding: utf-8 -*-
"""Monta o repertório de ABRIL/2028 (JSONs + SQLs idempotentes).

Fontes:
- Leituras: API liturgia.up.railway.app (ciclo C, via espelhos 2025, mesmo
  ciclo) conferidas contra romaria.app/liturgia/2028-04-DD (CNBB diária) e
  contra js/liturgy.js (título/cor/tempo). A API não tem dados de 2028.
- Músicas: reutilização byte-idêntica dos JSONs de 2027 (março/abril/maio);
  fixos de repertorio-2027/marco/_fixos.json.
- IDs de música: lookup por (titulo, autor, conteudo) em todos os
  supabase/import-*.sql (2026+2027); música nova -> uuid5(musica:titulo|autor).
- Todas as músicas entram como opcionais: sem coluna `oficial` nos inserts.
- Cor no SQL em minúsculas no masculino (branco/roxo/vermelho).
"""
import json, re, uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
OUT_JSON = Path(__file__).resolve().parent / "abril"
OUT_SQL = BASE / "supabase"

FIXOS = json.load(open(BASE / "repertorio-2027/marco/_fixos.json", encoding="utf-8"))
ORDEM_MOMENTOS = ["entrada", "ato-penitencial", "gloria", "oferendas",
                  "santo", "cordeiro", "comunhao", "pos-comunhao", "final"]
COR_SQL = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho",
           "branco": "branco", "roxo": "roxo", "vermelho": "vermelho",
           "verde": "verde", "rosa": "rosa"}


def load_json(p):
    return json.load(open(p, encoding="utf-8"))


def song(src_file, titulo, momento=None):
    d = load_json(BASE / src_file)
    for m in d["musicas"]:
        if m["titulo"] == titulo and (momento is None or m["momento"] == momento):
            return dict(m)
    raise KeyError(f"{titulo} não achado em {src_file}")


def songs_from(src_file, momentos):
    """Copia as músicas de src_file nos momentos dados, na ordem do arquivo."""
    d = load_json(BASE / src_file)
    out = [dict(m) for m in d["musicas"] if m["momento"] in momentos]
    return out


# ---------------------------------------------------------------- leituras
API25 = {
    "02": load_json(Path("/tmp/lit-2025-4-06.json")),
    "09": load_json(Path("/tmp/lit-2025-4-13.json")),
    "16": load_json(Path("/tmp/lit-2025-4-20.json")),
    "23": load_json(Path("/tmp/lit-2025-4-27.json")),
    "30": load_json(Path("/tmp/lit-2025-5-04.json")),
}
J0321 = load_json(BASE / "repertorio-2027/marco/2027-03-21.json")
J0328 = load_json(BASE / "repertorio-2027/marco/2027-03-28.json")
PASSION = json.load(open("/tmp/passion_paras.json", encoding="utf-8"))

CORINTHIANS = (
    "Irmãos: 6Acaso ignorais que um pouco de fermento leveda a massa toda? "
    "7Lançai fora o fermento velho, para que sejais uma massa nova, já que "
    "deveis ser sem fermento. Pois o nosso cordeiro pascal, Cristo, já está "
    "imolado. 8Assim, celebremos a festa, não com velho fermento, nem com "
    "fermento de maldade ou de perversidade, mas com os pães ázimos de "
    "pureza e de verdade."
)


def api_leitura(day, key, idx=0):
    return API25[day]["leituras"][key][idx]


def leituras_0204():
    p1 = api_leitura("02", "primeiraLeitura")
    texto = p1["texto"].replace("acaso não as conheceis?",
                                 "acaso não as reconheceis?")
    s2 = api_leitura("02", "segundaLeitura")
    texto2 = s2["texto"].replace("experimentar a força de sua ressurreição",
                                  "experimentar a força da sua ressurreição")
    return {
        "primeira_leitura": {"referencia": "Is 43,16-21",
                             "titulo": "Leitura do Livro do profeta Isaías",
                             "texto": texto},
        "salmo": {"referencia": "Sl 125(126)",
                  "refrao": api_leitura("02", "salmo")["refrao"],
                  "texto": api_leitura("02", "salmo")["texto"]},
        "segunda_leitura": {"referencia": "Fl 3,8-14",
                            "titulo": "Leitura da Carta de São Paulo aos Filipenses",
                            "texto": texto2},
        "evangelho": {"referencia": "Jo 8,1-11",
                      "titulo": "Proclamação do Evangelho de Jesus Cristo segundo João",
                      "texto": api_leitura("02", "evangelho")["texto"]},
    }


def leituras_0409():
    lc = dict(J0321["leituras_completas"])
    lc["evangelho"] = {
        "referencia": "Lc 22,14–23,56",
        "titulo": "Paixão de Nosso Senhor Jesus Cristo segundo Lucas",
        "texto": "\n\n".join(PASSION),
    }
    return lc


def leituras_0416():
    lc = dict(J0328["leituras_completas"])
    lc["primeira_leitura"] = dict(lc["primeira_leitura"])
    lc["primeira_leitura"]["referencia"] = "At 10,34a.37-43"
    lc["segunda_leitura"] = {
        "referencia": "1Cor 5,6b-8",
        "titulo": "Leitura da Primeira Carta de São Paulo aos Coríntios",
        "texto": CORINTHIANS,
    }
    return lc


def leituras_0423():
    ev = api_leitura("23", "evangelho")
    texto = (ev["texto"]
             .replace("Depois dessas palavras", "Depois destas palavras")
             .replace("depois de ter dito isso", "depois de ter dito isto"))
    return {
        "primeira_leitura": {"referencia": "At 5,12-16",
                             "titulo": "Leitura dos Atos dos Apóstolos",
                             "texto": api_leitura("23", "primeiraLeitura")["texto"]},
        "salmo": {"referencia": "Sl 117(118)",
                  "refrao": api_leitura("23", "salmo")["refrao"],
                  "texto": api_leitura("23", "salmo")["texto"]},
        "segunda_leitura": {"referencia": "Ap 1,9-11a.12-13.17-19",
                            "titulo": "Leitura do Livro do Apocalipse de São João",
                            "texto": api_leitura("23", "segundaLeitura")["texto"]},
        "evangelho": {"referencia": "Jo 20,19-31",
                      "titulo": "Proclamação do Evangelho de Jesus Cristo segundo João",
                      "texto": texto},
    }


def leituras_0430():
    return {
        "primeira_leitura": {"referencia": "At 5,27b-32.40b-41",
                             "titulo": "Leitura dos Atos dos Apóstolos",
                             "texto": api_leitura("30", "primeiraLeitura")["texto"]},
        "salmo": {"referencia": "Sl 29(30)",
                  "refrao": api_leitura("30", "salmo")["refrao"],
                  "texto": api_leitura("30", "salmo")["texto"]},
        "segunda_leitura": {"referencia": "Ap 5,11-14",
                            "titulo": "Leitura do Livro do Apocalipse de São João",
                            "texto": api_leitura("30", "segundaLeitura")["texto"]},
        "evangelho": {"referencia": "Jo 21,1-19",
                      "titulo": "Proclamação do Evangelho de Jesus Cristo segundo João",
                      "texto": api_leitura("30", "evangelho")["texto"]},
    }


LEITURAS = {
    "2028-04-02": leituras_0204(),
    "2028-04-09": leituras_0409(),
    "2028-04-16": leituras_0416(),
    "2028-04-23": leituras_0423(),
    "2028-04-30": leituras_0430(),
}

RESUMOS = {
    "2028-04-02": "1ª Leitura: Is 43,16-21 · Salmo: Sl 125(126) — refrão: Maravilhas fez conosco o Senhor, exultemos de alegria! · 2ª Leitura: Fl 3,8-14 · Evangelho: Jo 8,1-11",
    "2028-04-09": "1ª Leitura: Is 50,4-7 · Salmo: Sl 21 — refrão: Meu Deus, meu Deus, por que me abandonastes? · 2ª Leitura: Fl 2,6-11 · Evangelho (Paixão): Lc 22,14–23,56 · Procissão: Lc 19,28-40",
    "2028-04-16": "1ª Leitura: At 10,34a.37-43 · Salmo: Sl 117(118) — refrão: Este é o dia que o Senhor fez para nós: alegremo-nos e nele exultemos! · 2ª Leitura: 1Cor 5,6b-8 · Evangelho: Jo 20,1-9",
    "2028-04-23": "1ª Leitura: At 5,12-16 · Salmo: Sl 117(118) — refrão: Dai graças ao Senhor porque ele é bom! “Eterna é a sua misericórdia!” · 2ª Leitura: Ap 1,9-11a.12-13.17-19 · Evangelho: Jo 20,19-31",
    "2028-04-30": "1ª Leitura: At 5,27b-32.40b-41 · Salmo: Sl 29(30) — refrão: Eu vos exalto, ó Senhor, porque vós me livrastes. · 2ª Leitura: Ap 5,11-14 · Evangelho: Jo 21,1-19",
}

TITULOS = {
    "2028-04-02": ("5º Domingo da Quaresma", "roxa"),
    "2028-04-09": ("Domingo de Ramos e da Paixão do Senhor", "vermelha"),
    "2028-04-16": ("Domingo da Páscoa na Ressurreição do Senhor", "branca"),
    "2028-04-23": ("2º Domingo da Páscoa", "branca"),
    "2028-04-30": ("3º Domingo da Páscoa", "branca"),
}


def replace_song(musicas, titulo, novo):
    for i, m in enumerate(musicas):
        if m["titulo"] == titulo:
            novo = dict(novo)
            novo["momento"] = m["momento"]  # mantém o momento do slot
            musicas[i] = novo
            return
    raise KeyError(titulo)


def build_musicas():
    out = {}
    # 02/04 — 5º Quaresma (sem Glória): base 2027-03-14; Vem Vem Vem = versão maio
    m02 = songs_from("repertorio-2027/marco/2027-03-14.json",
                     {"entrada", "ato-penitencial", "oferendas", "santo",
                      "cordeiro", "comunhao", "pos-comunhao", "final"})
    replace_song(m02, "Vem, Vem, Vem, Espírito Santo",
                 song("repertorio-2027/maio/2027-05-16.json",
                      "Vem, Vem, Vem, Espírito Santo"))
    out["2028-04-02"] = m02
    # 09/04 — Ramos (sem Glória): base 2027-03-21
    out["2028-04-09"] = songs_from("repertorio-2027/marco/2027-03-21.json",
                                   {"entrada", "ato-penitencial", "oferendas", "santo",
                                    "cordeiro", "comunhao", "pos-comunhao", "final"})
    # 16/04 — Páscoa: base 2027-03-28
    out["2028-04-16"] = songs_from("repertorio-2027/marco/2027-03-28.json",
                                   {"entrada", "ato-penitencial", "gloria", "oferendas",
                                    "santo", "cordeiro", "comunhao", "pos-comunhao", "final"})
    # 23/04 — 2ª Páscoa: base 2027-04-04
    out["2028-04-23"] = songs_from("repertorio-2027/abril/2027-04-04.json",
                                   {"entrada", "ato-penitencial", "gloria", "oferendas",
                                    "santo", "cordeiro", "comunhao", "pos-comunhao", "final"})
    # 30/04 — 3ª Páscoa: base 2027-04-11 com variações (ano C, Jo 21)
    m30 = songs_from("repertorio-2027/abril/2027-04-11.json",
                     {"entrada", "ato-penitencial", "gloria", "oferendas",
                      "santo", "cordeiro", "comunhao", "pos-comunhao", "final"})
    replace_song(m30, "Cristo Ressuscitou",
                 song("repertorio-2027/abril/2027-04-25.json",
                      "Cantai ao Senhor um Cântico Novo"))
    replace_song(m30, "Bendito Sejas, Ó Rei da Glória",
                 song("repertorio-2027/abril/2027-04-11.json",
                      "De Mãos Estendidas"))
    replace_song(m30, "De Mãos Estendidas",
                 song("repertorio-2027/marco/2027-03-28.json",
                      "A Terra, Apavorada, Emudeceu"))
    replace_song(m30, "Celebremos Nossa Páscoa",
                 song("repertorio-2027/abril/2027-04-04.json",
                      "Eis Jesus, o Pão da Vida"))
    replace_song(m30, "Procurais a Jesus de Nazaré?",
                 song("repertorio-2027/marco/2027-03-28.json",
                      "Na Verdade o Cristo Ressuscitou"))
    replace_song(m30, "Eu Creio Num Mundo Novo",
                 song("repertorio-2027/abril/2027-04-25.json",
                      "Ide, Anunciai"))
    out["2028-04-30"] = m30
    # fixos byte a byte de _fixos.json (confere com os JSONs de origem)
    for data, ms in out.items():
        for i, m in enumerate(ms):
            if m["momento"] in ("ato-penitencial", "gloria", "santo", "cordeiro"):
                assert m == FIXOS[m["momento"]], (data, m["momento"])
    return out


def build_jsons():
    musicas = build_musicas()
    for data in sorted(musicas):
        titulo, cor = TITULOS[data]
        doc = {
            "data": data,
            "titulo": titulo,
            "cor": cor,
            "horario": "19:00",
            "leituras": RESUMOS[data],
            "leituras_completas": LEITURAS[data],
            "musicas": musicas[data],
        }
        p = OUT_JSON / f"{data}.json"
        p.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n",
                     encoding="utf-8")
        print(f"OK {p}: {len(musicas[data])} músicas")


# ---------------------------------------------------------------- SQL
def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def parse_sql_values(sql):
    """Extrai (colunas, valores) de cada insert into public.musicas."""
    rows = []
    i = 0
    pat = re.compile(r"insert into public\.musicas \(([^)]*)\) values \(", re.I)
    while True:
        m = pat.search(sql, i)
        if not m:
            break
        cols = [c.strip() for c in m.group(1).split(",")]
        j = m.end()
        vals = []
        cur = []
        in_str = False
        k = j
        depth = 1
        while k < len(sql) and depth > 0:
            ch = sql[k]
            if in_str:
                if ch == "'":
                    if k + 1 < len(sql) and sql[k + 1] == "'":
                        cur.append("'")
                        k += 2
                        continue
                    in_str = False
                    k += 1
                    continue
                cur.append(ch)
                k += 1
            else:
                if ch == "'":
                    in_str = True
                    k += 1
                elif ch == "(":
                    depth += 1
                    k += 1
                elif ch == ")":
                    depth -= 1
                    if depth == 0:
                        vals.append("".join(cur).strip())
                        k += 1
                        break
                    k += 1
                elif ch == "," and depth == 1:
                    vals.append("".join(cur).strip())
                    cur = []
                    k += 1
                else:
                    cur.append(ch)
                    k += 1
        rows.append((cols, vals))
        i = k
    return rows


def lookup_musicas():
    """(titulo, autor, conteudo) -> id; e relatório de conflitos."""
    out = {}
    conflitos = []
    for path in sorted((BASE / "supabase").glob("import-*.sql")):
        sql = path.read_text(encoding="utf-8")
        for cols, vals in parse_sql_values(sql):
            d = dict(zip(cols, vals))
            key = (d["titulo"], d["autor"], d["conteudo"])
            if key in out and out[key] != d["id"]:
                conflitos.append((key, out[key], d["id"], str(path)))
            out.setdefault(key, d["id"])
    return out, conflitos


def gerar_sql(data):
    doc = load_json(OUT_JSON / f"{data}.json")
    titulo, cor_json = TITULOS[data]
    cor = COR_SQL[cor_json.lower()]
    musicas = doc["musicas"]
    missa_id = uuid_missa(data)
    lookup, conflitos = lookup_musicas()
    if conflitos:
        print("CONFLITOS de id por conteúdo:", conflitos)
    linhas = []
    linhas.append(f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas")
    linhas.append(f"-- Gerado de repertorio-2028/abril/{data}.json. Idempotente: pode rodar de novo.")
    linhas.append("begin;")
    linhas.append(
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{doc.get('horario', '19:00')}', '{esc(titulo)}', '{cor}', '{esc(doc['leituras'])}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"
    )
    contagem = Counter()
    musicas_ord = sorted(
        musicas,
        key=lambda m: ORDEM_MOMENTOS.index(m["momento"]) if m["momento"] in ORDEM_MOMENTOS else 99,
    )
    sem_id = []
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"]
        if momento in ("ato-penitencial", "gloria", "santo", "cordeiro"):
            obs = "NULL"
            n_opcao = 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        key = (m["titulo"], m["autor"], m["conteudo"])
        musica_id = lookup.get(key)
        if musica_id is None:
            musica_id = uuid_musica_nova(m["titulo"], m["autor"])
            sem_id.append((m["titulo"], m["autor"], musica_id))
        item_id = uuid_item(data, momento, n_opcao)
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{musica_id}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{musica_id}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}")
    out_path = OUT_SQL / f"import-{data}.sql"
    out_path.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"OK {out_path}: {len(musicas)} músicas, missa {missa_id}")
    print("  por momento:", dict(Counter(m["momento"] for m in musicas)))
    print("  sem youtube:", [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")])
    print("  sem fonte_url:", [m["titulo"] for m in musicas if not m.get("fonte_url")])
    print("  músicas novas (sem id no repo):", sem_id)
    return out_path


if __name__ == "__main__":
    build_jsons()
    for data in sorted(TITULOS):
        gerar_sql(data)
