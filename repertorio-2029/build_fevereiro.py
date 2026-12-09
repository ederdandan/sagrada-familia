#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Monta o repertório de FEVEREIRO/2029 (ciclo A) para o PWA
Ministério de Música Sagrada Família.

Fontes das leituras: API https://liturgia.up.railway.app/v2/ — a API NÃO tem
dados de 2029 (retorna erro até para 01/01/2029); por isso as leituras foram
conferidas nas datas equivalentes do ciclo A em 2026 (08/02, 15/02, 22/02 e
01/03/2026), arquivos api-2026-*.json salvos junto a este mês, e o calendário
(título/cor/Glória) foi conferido em js/liturgy.js (diaLiturgico) — Páscoa
2029 em 01/04, Cinzas em 14/02.

Músicas: copiadas VERBATIM dos JSONs de 2027 já validados (fevereiro/2027
para a Quaresma e o 5º TC; demais meses para o 6º TC). Nenhuma música nova
foi criada neste mês — todas já existiam no repo.

IDs: lookup nos SQLs existentes (dezembro/2026 + 2027) por (titulo, autor)
+ sha1(conteudo): mesmo conteúdo -> id da primeira ocorrência; conteúdo
diferente -> uuid5('musica:<titulo>|<autor>|<sha1[:8]>'); música nova ->
uuid5('musica:<titulo>|<autor>'). Mesma regra de canonizar_ids.py.
NUNCA se baseia em meses-irmãos de 2029 (escritos em paralelo).

Uso: python3 build_fevereiro.py
"""
import hashlib
import json
import re
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
MES = BASE / "repertorio-2029" / "fevereiro"
OUT_SQL = BASE / "supabase"
DNS = uuid.NAMESPACE_DNS

FIXOS = json.load(open(BASE / "repertorio-2027" / "_fixos.json", encoding="utf-8"))
ORDEM_MOMENTOS = [
    "entrada", "ato-penitencial", "gloria", "oferendas", "santo",
    "cordeiro", "comunhao", "pos-comunhao", "final",
]
FIXOS_MOM = {"ato-penitencial", "gloria", "santo", "cordeiro"}
NORM_COR = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}


def carregar(rel, titulo, autor):
    """Devolve a música (titulo, autor) copiada verbatim do JSON indicado."""
    d = json.load(open(BASE / rel, encoding="utf-8"))
    for m in d["musicas"]:
        if m["titulo"] == titulo and m["autor"] == autor:
            return dict(m)
    raise KeyError(f"{titulo!r} | {autor!r} não encontrado em {rel}")


# ---------------------------------------------------------------- leituras
def leituras_de(api_rel):
    """Monta 'leituras' e 'leituras_completas' a partir do JSON da API."""
    a = json.load(open(BASE / api_rel, encoding="utf-8"))
    L = a["leituras"]
    p1 = L["primeiraLeitura"][0]
    sl = L["salmo"][0]
    # a API às vezes termina o salmo com uma estrofe vazia ("–" solto);
    # nenhum JSON de 2027 carrega esse artefato — remove-se só o final.
    sl_texto = sl["texto"].rstrip()
    if sl_texto.endswith("\n–"):
        sl_texto = sl_texto[:-2].rstrip()
    p2 = L["segundaLeitura"][0]
    ev = L["evangelho"][0]  # forma longa quando há duas (6º TC)
    resumo = (
        f"1ª Leitura: {p1['referencia']} · Salmo: {sl['referencia']} — "
        f"refrão: {sl['refrao']} · 2ª Leitura: {p2['referencia']} · "
        f"Evangelho: {ev['referencia']}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": p1["referencia"], "titulo": p1["titulo"], "texto": p1["texto"],
        },
        "salmo": {
            "referencia": sl["referencia"], "refrao": sl["refrao"], "texto": sl_texto,
        },
        "segunda_leitura": {
            "referencia": p2["referencia"], "titulo": p2["titulo"], "texto": p2["texto"],
        },
        "evangelho": {
            "referencia": ev["referencia"], "titulo": ev["titulo"], "texto": ev["texto"],
        },
    }
    return a["liturgia"], a["cor"], resumo, completas


# ------------------------------------------------------------------ músicas
FEV27 = "repertorio-2027/fevereiro/2027-02-07.json"
FEV27_Q1 = "repertorio-2027/fevereiro/2027-02-14.json"
FEV27_Q2 = "repertorio-2027/fevereiro/2027-02-21.json"

PLAN = {
    # 04/02 — 5º Domingo do Tempo Comum (verde, com Glória)
    "2029-02-04": {
        "api": "repertorio-2029/fevereiro/api-2026-02-08.json",
        "entrada": [
            carregar("repertorio-2027/junho/2027-06-06.json", "O Senhor É Minha Luz", "Pe. Jocy Rodrigues"),
            carregar(FEV27, "Reunidos aqui", "Padre Marcelo Rossi"),
            carregar(FEV27, "Senhor, quem entrará?", "Pe. Zezinho"),
        ],
        "oferendas": [
            carregar(FEV27, "Bendito sejais, Senhor Deus do universo", "Ministério São José"),
            carregar(FEV27, "Recebe, Senhor, nossos dons", "Leandro Dim"),
            carregar(FEV27, "De mãos estendidas", "Coral Palestrina"),
        ],
        "comunhao": [
            carregar(FEV27, "Vinde a Mim", "Grupo Chamas"),
            carregar(FEV27, "O Senhor é meu pastor (Salmo 22/23)", "Pe. Jocy Rodrigues"),
            carregar(FEV27, "Fica conosco, Senhor", "Pe. João Carlos"),
        ],
        "pos-comunhao": [
            carregar(FEV27, "Te louvo, Senhor", "João Pedro Limeira"),
            carregar(FEV27, "Bendito sejas Tu", "José Alves"),
            carregar(FEV27, "Dai graças ao Senhor, porque Ele é bom", "Músicas Católicas"),
        ],
        "final": [
            carregar("repertorio-2027/agosto/2027-08-01.json", "Sal da Terra", "Pe. Zezinho"),
            carregar(FEV27, "Virgem do silêncio", "Pe. Jonas Abib"),
            carregar(FEV27, "Ide por todo o mundo (Marcos 16)", "Jesus Música Viva"),
        ],
    },
    # 11/02 — 6º Domingo do Tempo Comum (verde, com Glória)
    "2029-02-11": {
        "api": "repertorio-2029/fevereiro/api-2026-02-15.json",
        "entrada": [
            carregar("repertorio-2027/agosto/2027-08-29.json", "A lei do Senhor é perfeita", "Músicas Católicas"),
            carregar("repertorio-2027/agosto/2027-08-01.json", "Tua Palavra", "Pe. Zezinho, SCJ"),
            carregar("repertorio-2027/agosto/2027-08-08.json", "Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
        ],
        "oferendas": [
            carregar("repertorio-2027/abril/2027-04-04.json", "As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"),
            carregar("repertorio-2027/agosto/2027-08-01.json", "A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
            carregar("repertorio-2027/agosto/2027-08-01.json", "Pão e Vinho Apresentamos com Louvor", "Pe. José Weber"),
        ],
        "comunhao": [
            carregar("repertorio-2027/janeiro/2027-01-17.json", "Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
            carregar("repertorio-2027/agosto/2027-08-08.json", "Quem Come a Minha Carne e Bebe o Meu Sangue", "Frei Wanderson Luiz Freitas, O. Carm."),
            carregar("repertorio-2027/agosto/2027-08-01.json", "Pão da Vida", "Eliana Ribeiro"),
        ],
        "pos-comunhao": [
            carregar("repertorio-2027/agosto/2027-08-01.json", "Obrigado, Senhor", "Martin Valverde"),
            carregar("repertorio-2027/agosto/2027-08-15.json", "Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
            carregar("repertorio-2027/dezembro/2027-12-12.json", "Ação de Graças", "Marquinho Rossi"),
        ],
        "final": [
            carregar(FEV27, "Estrela da Manhã", "Melissa e Mateus"),
            carregar("repertorio-2027/abril/2027-04-25.json", "Ide, Anunciai", "Eliana Ribeiro"),
            carregar("repertorio-2027/agosto/2027-08-01.json", "Um Novo Caminho", "Adair Bertoni"),
        ],
    },
    # 18/02 — 1º Domingo da Quaresma (roxo, SEM Glória)
    "2029-02-18": {
        "api": "repertorio-2029/fevereiro/api-2026-02-22.json",
        "entrada": [
            carregar(FEV27_Q1, "Convertei-vos e crede no Evangelho", "CNBB"),
            carregar(FEV27_Q1, "Senhor, meu Deus, a vós elevo a minha alma", "Músicas para Missa"),
            carregar(FEV27_Q1, "Eis o tempo de conversão", "Pe. José Weber"),
        ],
        "oferendas": [
            carregar(FEV27_Q1, "A Mesa Santa", "Pe. Almir G. dos Reis"),
            carregar(FEV27_Q1, "Nossa Oferta na Trindade Santa", "Coral Palestrina"),
            carregar(FEV27_Q1, "Senhor, Recebe a Nossa Oferta", "Américo Soares Fonseca"),
        ],
        "comunhao": [
            carregar(FEV27_Q1, "Provai e vede quão suave é o Senhor", "Flávio Cardoso Matias"),
            carregar(FEV27_Q1, "A Quem Iremos, Senhor?", "Pe. José Weber"),
            carregar(FEV27_Q1, "Eu sou o pão vivo descido do céu", "Carlos Silva"),
        ],
        "pos-comunhao": [
            carregar(FEV27_Q1, "Perdão, Senhor", "Pe. Zezinho"),
            carregar(FEV27_Q1, "Misericórdia, ó Senhor, pois pecamos", "Salmodiai ao nosso Deus"),
            carregar(FEV27_Q1, "Perdoa-me", "Comunidade Católica Shalom"),
        ],
        "final": [
            carregar(FEV27_Q1, "Maria, Mãe da Igreja", "Rafael Porto"),
            carregar(FEV27_Q1, "Virgem do silêncio", "Pe. Jonas Abib"),
            carregar(FEV27_Q1, "Hino a Sete Dores da Santíssima Virgem Maria", "Tradicional"),
        ],
    },
    # 25/02 — 2º Domingo da Quaresma (roxo, SEM Glória)
    "2029-02-25": {
        "api": "repertorio-2029/fevereiro/api-2026-03-01.json",
        "entrada": [
            carregar(FEV27_Q2, "O Senhor é minha luz e salvação", "Católicas"),
            carregar(FEV27_Q2, "Transfigurado", "Marcelo Oliveira — letra: Missal Romano"),
            carregar(FEV27_Q2, "Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
        ],
        "oferendas": [
            carregar(FEV27_Q2, "Este Sacrifício de Louvor", "Pe. Ney Brasil"),
            carregar(FEV27_Q2, "A Mesa Santa que Preparamos", "Pe. Almir G. dos Reis / Fr. Valtair Francisco da Silva"),
            carregar(FEV27_Q2, "Tudo é Teu, Senhor", "Fr. Luiz Turra"),
        ],
        "comunhao": [
            carregar(FEV27_Q2, "Fica conosco, Senhor", "Pe. João Carlos"),
            carregar(FEV27_Q2, "Como És Lindo", "Vida Reluz"),
            carregar(FEV27_Q2, "O Senhor é o meu pastor", "Daiana Máximo — letra: Lecionário"),
        ],
        "pos-comunhao": [
            carregar(FEV27_Q2, "Crer em Ti", "Canal da Graça"),
            carregar(FEV27_Q2, "Meu Senhor e Meu Deus", "Eugênio Jorge"),
            carregar(FEV27_Q2, "Creio em Ti, Senhor", "Louvemos"),
        ],
        "final": [
            carregar(FEV27_Q2, "Estrela da Manhã", "Melissa e Mateus"),
            carregar(FEV27_Q2, "Ave Maria, Cheia de Graça", "CNBB (Hinário Litúrgico)"),
            carregar(FEV27_Q2, "Maria Imaculada", "Lindemberg Alves"),
        ],
    },
}

# Glória só fora da Quaresma/Advento (js/liturgy.js: gloria=false na Quaresma).
COM_GLORIA = {"2029-02-04", "2029-02-11"}


def montar_json(data):
    spec = PLAN[data]
    titulo, cor_api, resumo, completas = leituras_de(spec["api"])
    cor = cor_api.lower()  # JSON mantém como no modelo (verde/roxa...)
    musicas = []
    for mom in ["entrada"]:
        musicas += spec["entrada"]
    musicas.append(dict(FIXOS["ato-penitencial"]))
    if data in COM_GLORIA:
        musicas.append(dict(FIXOS["gloria"]))
    musicas += spec["oferendas"]
    musicas.append(dict(FIXOS["santo"]))
    musicas.append(dict(FIXOS["cordeiro"]))
    musicas += spec["comunhao"]
    musicas += spec["pos-comunhao"]
    musicas += spec["final"]
    # validações
    esperado = 19 if data in COM_GLORIA else 18
    assert len(musicas) == esperado, (data, len(musicas))
    titulos = [(m["momento"], m["titulo"]) for m in musicas]
    assert len(set(t[1] for t in titulos)) == len(titulos), f"música repetida em {data}"
    for m in musicas:
        assert m.get("fonte") and m.get("fonte_url"), f"sem fonte: {m['titulo']}"
        assert m.get("conteudo", "").strip(), f"sem conteúdo: {m['titulo']}"
    doc = {
        "data": data,
        "titulo": titulo,
        "cor": cor,
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": musicas,
    }
    path = MES / f"{data}.json"
    path.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"OK {path}: {len(musicas)} músicas; sem youtube: "
          f"{[m['titulo'] for m in musicas if not m.get('youtube')]}")
    return doc


# ---------------------------------------------------------------------- SQL
def parse_values(s, i):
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
        raise ValueError(f"caractere inesperado {s[i]!r}")


def lookup_existente():
    """(titulo, autor) -> {sha1(conteudo): id}, primeira ocorrência vence.
    Ordem cronológica: dezembro/2026, depois 2027-01-03 ... 2027-12-26."""
    files = sorted((OUT_SQL).glob("import-dezembro-2026-*.sql"))
    files += sorted((OUT_SQL).glob("import-2027-*.sql"))
    lookup, id_hash = {}, {}
    for path in files:
        txt = path.read_text(encoding="utf-8")
        pat = re.compile(r"insert into public\.musicas \(([^)]*)\) values ", re.I)
        for m in pat.finditer(txt):
            cols = [c.strip() for c in m.group(1).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            key = (row["titulo"].strip(), row["autor"].strip())
            h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
            if row["id"] in id_hash and id_hash[row["id"]] != h:
                raise ValueError(f"{path}: id {row['id']} com dois conteúdos")
            id_hash[row["id"]] = h
            lookup.setdefault(key, {}).setdefault(h, row["id"])
    return lookup


def esc(s):
    return (s or "").replace("'", "''")


def gerar_sql(doc):
    data = doc["data"]
    titulo = doc["titulo"]
    cor = NORM_COR.get(doc["cor"].lower(), doc["cor"].lower())
    horario = doc.get("horario", "19:00")
    leituras = doc["leituras"]
    musicas = doc["musicas"]
    missa_id = str(uuid.uuid5(DNS, f"missa:{data}"))
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2029/fevereiro/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem = Counter()
    musicas_ord = sorted(musicas, key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    stats = {"reuso": 0, "novo": 0, "divergente": 0}
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"]
        if momento in FIXOS_MOM:
            obs, n_opcao = "NULL", 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        key = (m["titulo"].strip(), m["autor"].strip())
        h = hashlib.sha1(m["conteudo"].encode("utf-8")).hexdigest()
        if key in LOOKUP and h in LOOKUP[key]:
            musica_id = LOOKUP[key][h]
            stats["reuso"] += 1
        elif key in LOOKUP:
            musica_id = str(uuid.uuid5(DNS, f"musica:{key[0]}|{key[1]}|{h[:8]}"))
            LOOKUP[key][h] = musica_id
            stats["divergente"] += 1
            print(f"  DIVERGENTE {key}: conteúdo novo, id {musica_id}")
        else:
            musica_id = str(uuid.uuid5(DNS, f"musica:{key[0]}|{key[1]}"))
            LOOKUP.setdefault(key, {})[h] = musica_id
            stats["novo"] += 1
            print(f"  NOVA {key}: id {musica_id}")
        item_id = str(uuid.uuid5(DNS, f"item:{data}:{momento}:{n_opcao}"))
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{musica_id}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{musica_id}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(
        f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}"
    )
    out = OUT_SQL / f"import-{data}.sql"
    out.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"OK {out}: {len(musicas)} músicas, reuso={stats['reuso']} novo={stats['novo']} divergente={stats['divergente']}")
    print("   sem youtube:", [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")])


LOOKUP = lookup_existente()
print(f"lookup: {sum(len(v) for v in LOOKUP.values())} (titulo,autor,conteudo) em {len(LOOKUP)} chaves")

if __name__ == "__main__":
    for data in ["2029-02-04", "2029-02-11", "2029-02-18", "2029-02-25"]:
        doc = montar_json(data)
        gerar_sql(doc)
