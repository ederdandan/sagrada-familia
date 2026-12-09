# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de janeiro/2029 (Epifania, 2º, 3º e 4º
Domingos do Tempo Comum, ciclo A).

Fontes das leituras:
- A API de liturgia (https://liturgia.up.railway.app/v2/) NÃO cobre 2029
  (404 para qualquer data de 2028 em diante; testado em 09/12/2026).
  Janeiro/2029 é ciclo A (confirmado em js/liturgy.js: cicloDominical 'A'),
  o mesmo ciclo de janeiro/2026, por isso as leituras completas foram
  copiadas verbatim da API para os mesmos domingos do ciclo A em 2026,
  arquivos em repertorio-2029/_api/:
    Epifania  -> API 04/01/2026 (leituras fixas da festa; texto conferido
                e substantivamente idêntico ao de 2027-01-03; só diferem
                pontuação/espaços triviais — manteve-se a versão de 2027)
    2º TC    -> API 18/01/2026
    3º TC    -> API 25/01/2026 (evangelho forma longa Mt 4,12-23)
    4º TC    -> API 01/02/2026
  Normalizações aplicadas às leituras da API: referência sem espaço após
  a vírgula ("Is 49,3.5-6"); título do evangelho sem o símbolo ✠ e sem
  espaço inquebrável; títulos no estilo dos JSONs de 2027 ("Leitura do
  livro...", "Leitura da carta..."). Textos integrais, sem edição.
- Títulos/cores/Glória conferidos em js/liturgy.js (diaLiturgico) e na API
  2026: Epifania branco com Glória; 2º/3º/4º TC verde com Glória.
  Batismo do Senhor é segunda-feira 08/01/2029 — sem missa.

Músicas: todas reutilizadas byte-idênticas de meses já prontos
(de dezembro/2026 e 2027); nenhuma cifra nova. Fixos copiados verbatim
de repertorio-2027/_fixos.json. "Vinde Após Mim" (21/01) é de origem
evangélica/gospel, já sinalizada antes sem decisão — mantida com o
sinalizador neste relatório de entrega.
Uso: python3 build_janeiro.py
"""
import json
import os
import re

BASE = os.path.expanduser("~/workspace/ministerio-sagrada-familia")
R2027 = os.path.join(BASE, "repertorio-2027")
OUT = os.path.join(BASE, "repertorio-2029", "janeiro")
API = os.path.join(BASE, "repertorio-2029", "_api")

fixos = json.load(open(os.path.join(R2027, "_fixos.json"), encoding="utf-8"))


def load_json(rel):
    return json.load(open(os.path.join(BASE, rel), encoding="utf-8"))


def song(rel, titulo, autor):
    """Copia verbatim a música (titulo, autor) do JSON indicado."""
    d = load_json(rel)
    for m in d["musicas"]:
        if m["titulo"] == titulo and m["autor"] == autor:
            return dict(m)
    raise KeyError(f"{titulo} — {autor} não achado em {rel}")


def norm_ref(ref):
    return re.sub(r",\s+", ",", ref or "")


def norm_titulo(t):
    t = (t or "").replace("\xa0", " ").replace("✠", "")
    t = re.sub(r"\s+", " ", t).strip()
    t = t.replace("Leitura do Livro do", "Leitura do livro do")
    t = t.replace("Leitura da Carta de", "Leitura da carta de")
    t = t.replace("Leitura da Profecia de", "Leitura da profecia de")
    t = t.replace("Início da Primeira Carta de", "Início da primeira carta de")
    t = t.replace("Proclamação do Evangelho de Jesus Cristo segundo",
                  "Proclamação do Evangelho de Jesus Cristo segundo")
    return t


def leituras_da_api(arquivo, evangelho_ref=None):
    """leituras_completas + string 'leituras' a partir de um JSON da API."""
    api = json.load(open(os.path.join(API, arquivo), encoding="utf-8"))
    L = api["leituras"]
    p1 = L["primeiraLeitura"][0]
    p2 = L["segundaLeitura"][0]
    sl = L["salmo"][0]
    ev = L["evangelho"][0]
    ref_ev = evangelho_ref or norm_ref(ev["referencia"])
    completas = {
        "primeira_leitura": {
            "referencia": norm_ref(p1["referencia"]),
            "titulo": norm_titulo(p1["titulo"]),
            "texto": p1["texto"],
        },
        "salmo": {
            "referencia": norm_ref(sl["referencia"]),
            "refrao": sl["refrao"],
            "texto": sl["texto"],
        },
        "segunda_leitura": {
            "referencia": norm_ref(p2["referencia"]),
            "titulo": norm_titulo(p2["titulo"]),
            "texto": p2["texto"],
        },
        "evangelho": {
            "referencia": ref_ev,
            "titulo": norm_titulo(ev["titulo"]),
            "texto": ev["texto"],
        },
    }
    resumo = (
        f"1ª Leitura: {completas['primeira_leitura']['referencia']} · "
        f"Salmo: {completas['salmo']['referencia']} — refrão: {sl['refrao']} · "
        f"2ª Leitura: {completas['segunda_leitura']['referencia']} · "
        f"Evangelho: {ref_ev}"
    )
    return completas, resumo


def missa(data, titulo, cor, leituras_completas, resumo, musicas):
    return {
        "data": data,
        "titulo": titulo,
        "cor": cor,
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": leituras_completas,
        "musicas": musicas,
    }


# ---------------------------------------------------------------- Epifania
epi2027 = load_json("repertorio-2027/janeiro/2027-01-03.json")
epi_musicas = []
for m in epi2027["musicas"]:
    if m["momento"] in fixos:
        epi_musicas.append(dict(fixos[m["momento"]]))
    else:
        epi_musicas.append(dict(m))
# ordem litúrgica (como março/2027): entrada, ato, gloria, oferendas,
# santo, cordeiro, comunhao, pos-comunhao, final
ORDEM = ["entrada", "ato-penitencial", "gloria", "oferendas", "santo",
         "cordeiro", "comunhao", "pos-comunhao", "final"]
epi_musicas.sort(key=lambda m: ORDEM.index(m["momento"]))

MASSAS = {}
MASSAS["2029-01-07"] = missa(
    "2029-01-07", "Epifania do Senhor", "branca",
    epi2027["leituras_completas"], epi2027["leituras"], epi_musicas)

KYRIE = dict(fixos["ato-penitencial"])
GLORIA = dict(fixos["gloria"])
SANTO = dict(fixos["santo"])
CORDEIRO = dict(fixos["cordeiro"])

J17 = "repertorio-2027/janeiro/2027-01-17.json"
J24 = "repertorio-2027/janeiro/2027-01-24.json"
J31 = "repertorio-2027/janeiro/2027-01-31.json"

# ------------------------------------------------------- 2º TC (Ano A)
lc14, resumo14 = leituras_da_api("2026-01-18-2DTC-ano-A.json")
m14 = [
    song("repertorio-2027/setembro/2027-09-12.json", "Tu És o Messias", "Pe. José Weber"),
    song("repertorio-2027/agosto/2027-08-22.json", "Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
    song(J17, "Vem e Segue-me", "Gen Rosso"),
    KYRIE, GLORIA,
    song(J17, "Tomai, Senhor", "Maria do Rosário"),
    song(J17, "Não Pediste, Meu Senhor", "Pe. Zezinho"),
    song(J17, "Por Um Pedaço de Pão", "Pe. Zezinho"),
    SANTO, CORDEIRO,
    song("repertorio-2027/dezembro/2027-12-26.json", "Eis o Cordeiro de Deus", "Marcus Vinícius Lima"),
    song(J17, "Vós Sois o Caminho, a Verdade e a Vida", "Pe. Arcanjo Vigne"),
    song(J17, "Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
    song(J17, "Te Amarei, Senhor", "Pe. Zezinho"),
    song(J17, "A Voz do Meu Senhor", "Pe. Zezinho"),
    song("repertorio-dezembro/2026-12-13.json", "Obrigado, Senhor", "Martin Valverde"),
    song("repertorio-2027/marco/2027-03-28.json", "Ide por Todo o Mundo", "Renato Caron"),
    song(J24, "Sal da Terra", "Pe. Zezinho"),
    song(J24, "Ide, Anunciai", "Eliana Ribeiro"),
]
MASSAS["2029-01-14"] = missa("2029-01-14", "2º Domingo do Tempo Comum",
                              "verde", lc14, resumo14, m14)

# ------------------------------------------------------- 3º TC (Ano A)
lc21, resumo21 = leituras_da_api("2026-01-25-3DTC-ano-A.json",
                                 evangelho_ref="Mt 4,12-23")
m21 = [
    song(J24, "A Barca (Pescador de Homens)", "Cesáreo Gabarain"),
    song(J24, "Vinde Após Mim", "Paulo Cesar Brito"),
    song(J31, "Tua Palavra", "Pe. Zezinho, SCJ"),
    KYRIE, GLORIA,
    song(J24, "Ofertório", "Maria do Rosário"),
    song(J24, "Minha Oferta", "Elisabete do Prado"),
    song(J24, "Nossa Oferta", "Comunidade Católica Shalom"),
    SANTO, CORDEIRO,
    song(J24, "Convertei-vos e Crede no Evangelho", "Pe. José Weber"),
    song(J24, "Vinde a Mim", "Rosane do Nascimento"),
    song(J24, "Partilha", "Pe. Zezinho"),
    song(J24, "Graças, Pai", "Pe. Fábio de Melo"),
    song(J24, "Senhor, Meu Deus, Obrigado, Senhor!", "CNBB"),
    song(J24, "Oração da Noite", "Pe. Zezinho"),
    song(J24, "Ide Por Todo o Mundo", "Músicas Católicas"),
    song(J24, "Sal da Terra", "Pe. Zezinho"),
    song(J24, "Ide, Anunciai", "Eliana Ribeiro"),
]
MASSAS["2029-01-21"] = missa("2029-01-21", "3º Domingo do Tempo Comum",
                              "verde", lc21, resumo21, m21)

# ------------------------------------------------------- 4º TC (Ano A)
lc28, resumo28 = leituras_da_api("2026-02-01-4DTC-ano-A.json")
m28 = [
    song("repertorio-2027/novembro/2027-11-07.json", "Bem-Aventurados", "Marcos da Matta e Cristiane da Matta"),
    song(J31, "Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
    song(J31, "Vinde, Adoremos a Deus", "Gílson Celerino"),
    KYRIE, GLORIA,
    song(J31, "Minha Oferta", "Voz de Deus"),
    song(J31, "A Mesa Santa", "Irmã Custódia Maria Cardoso — letra: Pe. Almir G. dos Reis, música: Fr. Valtair Francisco da Silva"),
    song(J31, "Minha Vida Tem Sentido", "Pe. Zezinho, SCJ"),
    SANTO, CORDEIRO,
    song("repertorio-2027/novembro/2027-11-07.json", "Bem-Aventurados os que têm um coração de pobre", "Frei Joel Postma"),
    song(J17, "Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
    song(J31, "É Bom Estarmos Juntos", "Ir. Míria T. Kolling"),
    song(J31, "Em Teu Altar", "Walmir Alencar / Rodrigo Pires"),
    song(J31, "Bendize, Ó Minha Alma, ao Senhor", "Cantando a Santa Missa"),
    song(J31, "Cantai ao Senhor", "Vaninha"),
    song(J31, "Oração de São Francisco", "Pe. Irala"),
    song(J31, "Ide, Anunciai", "Eliana Ribeiro"),
    song(J31, "Envia, Senhor, Operários para a Messe", "Músicas Católicas"),
]
MASSAS["2029-01-28"] = missa("2029-01-28", "4º Domingo do Tempo Comum",
                              "verde", lc28, resumo28, m28)

for data, d in MASSAS.items():
    # verificação: 19 músicas, sem título repetido na missa
    titulos = [m["titulo"] for m in d["musicas"]]
    assert len(d["musicas"]) == 19, (data, len(d["musicas"]))
    assert len(set(titulos)) == 19, (data, "título repetido",
                                      [t for t in titulos if titulos.count(t) > 1])
    out = os.path.join(OUT, data + ".json")
    with open(out, "w", encoding="utf-8") as f:
        json.dump(d, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print(f"OK {out} — {d['titulo']} ({d['cor']}) — 19 músicas")
