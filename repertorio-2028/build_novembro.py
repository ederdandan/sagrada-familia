# -*- coding: utf-8 -*-
"""Monta os 4 JSONs de novembro/2028 (mesmo formato de novembro/2027).

LEITURAS — a API liturgia.up.railway.app NÃO tem dados para 2028
(api-2028-11-*.json = 404 "Não encontramos nenhuma liturgia para esta
data"). Por isso as leituras vêm do mesmo ciclo C, conferidas contra a
liturgia de 2028 em liriocatolico.com.br e romaria.app (fonte: Edições
CNBB · Liturgia Diária):
- 05/11 Todos os Santos: api-2024-11-03.json (solenidade: mesmas
  leituras todos os anos; texto idêntico ao de api-2027-11-07.json).
- 12/11 32º TC: liturgia-2028-11-12.json, montado no formato da API a
  partir de liriocatolico.com.br/liturgia_diaria/dia/28/11/12/ e
  romaria.app/liturgia/2028-11-12; o Evangelho (Lc 20,27-38) é o texto
  da própria API (22/11/2025, Lc 20,27-40, truncado no v. 38).
  Correções documentadas (mesmo critério de build_novembro.py/2027):
  * 2Ts 3,1: o Lírio traz "para que a seja divulgada" (falta "a
    palavra do Senhor"); corrigido pelo texto CNBB do Romaria.
  * Lc 20,37: a API traz "quando chama o Senhor o Deus de Abraão"
    (falta o "de"); corrigido pelo texto CNBB ("chama o Senhor de
    'o Deus de Abraão, o Deus de Isaac e o Deus de Jacó'").
- 19/11 33º TC: api-2025-11-16.json (ciclo C); referência corrigida
  de "Ml 3,19-20" (API) para "Ml 3,19-20a" (Lecionário/2028).
- 26/11 Cristo Rei: api-2025-11-23.json (ciclo C).
Títulos de Evangelho sem o ✠, como em 2027.

MÚSICAS — cópias VERBATIM de 2027 (mesmo titulo|autor -> mesmo id,
mesmo conteúdo):
- 05/11 = 2027-11-07 (Todos os Santos, mesmas leituras e tema).
- 19/11 = 2027-11-14 (33º TC; tema escatológico igual ao do ciclo C).
- 26/11 = 2027-11-21 (Cristo Rei, mesma solenidade).
- 12/11 (32º TC, tema ressurreição/vida eterna): 15 músicas
  reutilizadas de abril/junho/agosto/março/maio-2027, nenhuma usada
  nas outras 3 missas do mês.
Fixos (ato-penitencial, glória, santo, cordeiro) de
repertorio-2027/marco/_fixos.json, byte a byte.
"""
import json
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
REP = BASE / "repertorio-2027"
REP28 = BASE / "repertorio-2028"
NOV = REP28 / "novembro"
API = REP28 / "_api"
FIXOS = json.load(open(REP / "marco" / "_fixos.json", encoding="utf-8"))

# (arquivo-fonte das leituras, correções de referência)
FONTES_LEITURA = {
    "2028-11-05": ("api-2024-11-03.json", {}),
    "2028-11-12": ("liturgia-2028-11-12.json", {}),
    "2028-11-19": ("api-2025-11-16.json", {"Ml 3,19-20": "Ml 3,19-20a"}),
    "2028-11-26": ("api-2025-11-23.json", {}),
}


def leituras(data):
    arquivo, corr_ref = FONTES_LEITURA[data]
    api = json.load(open(API / arquivo, encoding="utf-8"))
    L = api["leituras"]
    p1 = L["primeiraLeitura"][0]
    sl = L["salmo"][0]
    p2 = L["segundaLeitura"][0]
    ev = L["evangelho"][0]
    ref1 = corr_ref.get(p1["referencia"], p1["referencia"])
    resumo = (
        f"1ª Leitura: {ref1} · Salmo: {sl['referencia']} — refrão: {sl['refrao']} "
        f"· 2ª Leitura: {p2['referencia']} · Evangelho: {ev['referencia']}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": ref1,
            "titulo": p1["titulo"],
            "texto": p1["texto"],
        },
        "salmo": {
            "referencia": sl["referencia"],
            "refrao": sl["refrao"],
            "texto": sl["texto"],
        },
        "segunda_leitura": {
            "referencia": p2["referencia"],
            "titulo": p2["titulo"],
            "texto": p2["texto"],
        },
        "evangelho": {
            "referencia": ev["referencia"],
            "titulo": ev["titulo"].replace(" ✠", ""),
            "texto": ev["texto"],
        },
    }
    return resumo, completas


def buscar(arquivo, titulo, autor):
    """Cópia verbatim de uma música de um JSON de 2027/dezembro-2026."""
    j = json.load(open(BASE / arquivo, encoding="utf-8"))
    for m in j["musicas"]:
        if m["titulo"] == titulo and m["autor"] == autor:
            return dict(m)
    raise KeyError(f"{titulo} | {autor} não achado em {arquivo}")


def copiar_missa(arquivo):
    """Todas as músicas de uma missa de 2027, verbatim (fixos incluídos)."""
    j = json.load(open(BASE / arquivo, encoding="utf-8"))
    return [dict(m) for m in j["musicas"]]


R28 = "repertorio-2027/"
D26 = "repertorio-dezembro/"

# 12/11 — 32º Domingo do Tempo Comum (ressurreição / Deus dos vivos)
ITENS_12_11 = [
    ("entrada", "Cristo Vive", "Músicas Católicas", R28 + "abril/2027-04-04.json"),
    ("entrada", "Ressuscitou", "Músicas Católicas", R28 + "abril/2027-04-18.json"),
    ("entrada", "Alegrai-vos Sempre no Senhor", "Pe. Joãozinho", R28 + "junho/2027-06-20.json"),
    ("ato-penitencial", None, None, None),
    ("gloria", None, None, None),
    ("oferendas", "As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur", R28 + "abril/2027-04-04.json"),
    ("oferendas", "Pão e Vinho Apresentamos com Louvor", "Pe. José Weber", R28 + "agosto/2027-08-01.json"),
    ("oferendas", "Muitos Grãos de Trigo", "José Acácio Santana", R28 + "agosto/2027-08-01.json"),
    ("santo", None, None, None),
    ("cordeiro", None, None, None),
    ("comunhao", "Eu Sou o Pão da Vida", "Agnus Dei", R28 + "maio/2027-05-30.json"),
    ("comunhao", "O Pão da Vida, a Comunhão", "Pe. José Weber", R28 + "junho/2027-06-27.json"),
    ("comunhao", "Se o Grão de Trigo Não Morrer", "Pe. José Weber", R28 + "marco/2027-03-14.json"),
    ("pos-comunhao", "Na Verdade o Cristo Ressuscitou", "Marcelo Oliveira", R28 + "abril/2027-04-18.json"),
    ("pos-comunhao", "Obrigado, Senhor", "Martin Valverde", R28 + "agosto/2027-08-01.json"),
    ("pos-comunhao", "Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba", R28 + "agosto/2027-08-15.json"),
    ("final", "Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock", R28 + "abril/2027-04-04.json"),
    ("final", "Ó Morte, Estás Vencida", "Antônio do Prado", R28 + "marco/2027-03-21.json"),
    ("final", "Este é o Dia do Senhor", "Pe. Geraldo Pennock", R28 + "abril/2027-04-04.json"),
]

PLANOS = {
    "2028-11-05": {
        "titulo": "Todos os Santos",
        "cor": "branca",
        "copiar_de": R28 + "novembro/2027-11-07.json",
    },
    "2028-11-12": {
        "titulo": "32º Domingo do Tempo Comum",
        "cor": "verde",
        "itens": ITENS_12_11,
    },
    "2028-11-19": {
        "titulo": "33º Domingo do Tempo Comum",
        "cor": "verde",
        "copiar_de": R28 + "novembro/2027-11-14.json",
    },
    "2028-11-26": {
        "titulo": "Nosso Senhor Jesus Cristo, Rei do Universo",
        "cor": "branca",
        "copiar_de": R28 + "novembro/2027-11-21.json",
    },
}


def montar(data, plano):
    resumo, completas = leituras(data)
    if "copiar_de" in plano:
        musicas = copiar_missa(plano["copiar_de"])
    else:
        musicas = []
        for momento, titulo, autor, fonte in plano["itens"]:
            if titulo is None:
                e = dict(FIXOS[momento])
            else:
                e = buscar(fonte, titulo, autor)
                e["momento"] = momento
            musicas.append(e)
    doc = {
        "data": data,
        "titulo": plano["titulo"],
        "cor": plano["cor"],
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": musicas,
    }
    out = NOV / f"{data}.json"
    out.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    sem_yt = [f"{x['titulo']} ({x['momento']})" for x in musicas if not x.get("youtube")]
    print(f"OK {out.name}: {len(musicas)} músicas, sem YouTube: {len(sem_yt)} {sem_yt}")


if __name__ == "__main__":
    for data, plano in PLANOS.items():
        montar(data, plano)
