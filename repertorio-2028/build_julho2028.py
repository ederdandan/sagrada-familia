# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de JULHO/2028 (5 missas) a partir:
- das leituras da API de liturgia (ciclo C — a API não tem 2028; usam-se as
  respostas de 2025, mesmo ciclo, salvas em repertorio-2028/julho/api-*.json),
- das músicas já verificadas em dezembro/2026 e 2027, copiadas VERBATIM
  (byte-idênticas) dos JSONs-fonte indicados no plano,
- dos 4 cantos fixos de repertorio-2027/marco/_fixos.json.

Não inventa nada: toda música vem de um JSON anterior com fonte/fonte_url.
"""
import json
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
JULHO = BASE / "repertorio-2028" / "julho"
FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json", encoding="utf-8"))

_cache = {}


def carregar(rel):
    if rel not in _cache:
        _cache[rel] = json.load(open(BASE / rel, encoding="utf-8"))
    return _cache[rel]


def musica(rel, momento, titulo):
    """Copia verbatim a música (momento, titulo) do JSON-fonte."""
    d = carregar(rel)
    hits = [m for m in d["musicas"] if m["momento"] == momento and m["titulo"] == titulo]
    assert len(hits) == 1, f"{rel} {momento} {titulo!r}: {len(hits)} ocorrências"
    return dict(hits[0])


def leituras(api_rel):
    api = json.load(open(JULHO / api_rel, encoding="utf-8"))

    def first(v):
        return v[0] if isinstance(v, list) else v

    l = api["leituras"]
    p1 = first(l["primeiraLeitura"])
    sal = first(l["salmo"])
    p2 = first(l["segundaLeitura"])
    ev = first(l["evangelho"])
    resumo = (
        f"1ª Leitura: {p1['referencia']} · Salmo: {sal['referencia']} — refrão: {sal['refrao']} · "
        f"2ª Leitura: {p2['referencia']} · Evangelho: {ev['referencia']}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": p1["referencia"],
            "titulo": p1["titulo"],
            "texto": p1["texto"],
        },
        "salmo": {
            "referencia": sal["referencia"],
            "refrao": sal["refrao"],
            "texto": sal["texto"],
        },
        "segunda_leitura": {
            "referencia": p2["referencia"],
            "titulo": p2["titulo"],
            "texto": p2["texto"],
        },
        "evangelho": {
            "referencia": ev["referencia"],
            # a API traz "✠" no título; os JSONs de 2027 o removem
            "titulo": ev["titulo"].replace(" ✠ ", " "),
            "texto": ev["texto"],
        },
    }
    return resumo, completas


# (arquivo-fonte, momento, titulo) — "F" = canto fixo de _fixos.json
PLANO = {
    "2028-07-02": {
        "titulo": "São Pedro e São Paulo, Apóstolos",
        "cor": "vermelha",
        "api": "api-2028-07-02.json",
        "itens": [
            ("repertorio-2027/julho/2027-07-04.json", "entrada", "Com Pedro e Com Paulo"),
            ("repertorio-2027/julho/2027-07-04.json", "entrada", "A Barca (Pescador de Homens)"),
            ("repertorio-2027/julho/2027-07-04.json", "entrada", "Ide, Anunciai"),
            ("F", "ato-penitencial", None),
            ("F", "gloria", None),
            ("repertorio-2027/julho/2027-07-04.json", "oferendas", "Quem Nos Separará?"),
            ("repertorio-2027/julho/2027-07-04.json", "oferendas", "De mãos estendidas"),
            ("repertorio-2027/julho/2027-07-04.json", "oferendas", "As Nossas Ofertas de Vinho e de Pão"),
            ("F", "santo", None),
            ("F", "cordeiro", None),
            ("repertorio-2027/julho/2027-07-04.json", "comunhao", "Tu És Pedro"),
            ("repertorio-2027/julho/2027-07-04.json", "comunhao", "Eu sou o pão vivo descido do céu"),
            ("repertorio-2027/julho/2027-07-04.json", "comunhao", "Fica Conosco, Senhor"),
            ("repertorio-2027/julho/2027-07-04.json", "pos-comunhao", "Quem Perde Sua Vida a Encontrará"),
            ("repertorio-2027/julho/2027-07-04.json", "pos-comunhao", "Graças, Pai"),
            ("repertorio-2027/julho/2027-07-04.json", "pos-comunhao", "Ação de Graças"),
            ("repertorio-2027/julho/2027-07-04.json", "final", "Ide por Todo o Mundo"),
            ("repertorio-2027/julho/2027-07-04.json", "final", "Tu És a Razão da Jornada"),
            ("repertorio-2027/julho/2027-07-04.json", "final", "Envia, Senhor, Operários para a Messe"),
        ],
    },
    "2028-07-09": {
        "titulo": "14º Domingo do Tempo Comum",
        "cor": "verde",
        "api": "api-2028-07-09.json",
        "itens": [
            ("repertorio-2027/julho/2027-07-11.json", "entrada", "Eis-me aqui, Senhor"),
            ("repertorio-2027/julho/2027-07-25.json", "entrada", "Alegres vamos à casa do Pai"),
            ("repertorio-2027/julho/2027-07-11.json", "entrada", "Senhor, Se Tu Me Chamas"),
            ("F", "ato-penitencial", None),
            ("F", "gloria", None),
            ("repertorio-2027/julho/2027-07-11.json", "oferendas", "Minha Oferta"),
            ("repertorio-2027/julho/2027-07-11.json", "oferendas", "A Nossa Oferta Apresentamos no Altar"),
            ("repertorio-2027/julho/2027-07-11.json", "oferendas", "De Mãos Estendidas"),
            ("F", "santo", None),
            ("F", "cordeiro", None),
            ("repertorio-2027/julho/2027-07-11.json", "comunhao", "Fica Conosco, Senhor"),
            ("repertorio-2027/julho/2027-07-11.json", "comunhao", "Eu Sou o Pão Vivo Descido do Céu"),
            ("repertorio-2027/julho/2027-07-11.json", "comunhao", "Eu Sou o Pão que Vem do Céu"),
            ("repertorio-2027/julho/2027-07-11.json", "pos-comunhao", "Em Tudo Dai Graças"),
            ("repertorio-2027/julho/2027-07-11.json", "pos-comunhao", "Louvarei a Deus"),
            ("repertorio-2027/julho/2027-07-11.json", "pos-comunhao", "Ação de Graças"),
            ("repertorio-2027/julho/2027-07-11.json", "final", "Ide, Anunciai"),
            ("repertorio-2027/julho/2027-07-04.json", "final", "Envia, Senhor, Operários para a Messe"),
            ("repertorio-2027/julho/2027-07-11.json", "final", "Eu Creio Num Mundo Novo"),
        ],
    },
    "2028-07-16": {
        "titulo": "15º Domingo do Tempo Comum",
        "cor": "verde",
        "api": "api-2028-07-16.json",
        "itens": [
            ("repertorio-2027/agosto/2027-08-01.json", "entrada", "Tua Palavra"),
            ("repertorio-2027/julho/2027-07-25.json", "entrada", "Hoje É Tempo de Louvar a Deus"),
            ("repertorio-2027/agosto/2027-08-22.json", "entrada", "Vem e Segue-me"),
            ("F", "ato-penitencial", None),
            ("F", "gloria", None),
            ("repertorio-2027/agosto/2027-08-15.json", "oferendas", "Um Coração para Amar"),
            ("repertorio-2027/julho/2027-07-18.json", "oferendas", "Nossos Dons Apresentamos"),
            ("repertorio-2027/junho/2027-06-27.json", "oferendas", "Oferta de Amor"),
            ("F", "santo", None),
            ("F", "cordeiro", None),
            ("repertorio-2027/julho/2027-07-18.json", "comunhao", "Eu Vim Para Que Todos Tenham Vida"),
            ("repertorio-2027/julho/2027-07-18.json", "comunhao", "O Bom Pastor"),
            ("repertorio-2027/agosto/2027-08-08.json", "comunhao", "Vem Comigo à Minha Mesa"),
            ("repertorio-2027/julho/2027-07-18.json", "pos-comunhao", "Oração de São Francisco"),
            ("repertorio-2027/julho/2027-07-18.json", "pos-comunhao", "Em Teu Altar"),
            ("repertorio-2027/julho/2027-07-18.json", "pos-comunhao", "Crer em Ti"),
            ("repertorio-2027/julho/2027-07-18.json", "final", "Um Novo Caminho"),
            ("repertorio-2027/agosto/2027-08-01.json", "final", "Sal da Terra"),
            ("repertorio-2027/junho/2027-06-13.json", "final", "É Missão de Todos Nós"),
        ],
    },
    "2028-07-23": {
        "titulo": "16º Domingo do Tempo Comum",
        "cor": "verde",
        "api": "api-2028-07-23.json",
        "itens": [
            ("repertorio-2027/julho/2027-07-25.json", "entrada", "Alegres vamos à casa do Pai"),
            ("repertorio-2027/agosto/2027-08-01.json", "entrada", "Reunidos Aqui"),
            ("repertorio-2027/agosto/2027-08-08.json", "entrada", "Fala, Senhor, que Teu Servo Escuta"),
            ("F", "ato-penitencial", None),
            ("F", "gloria", None),
            ("repertorio-2027/julho/2027-07-25.json", "oferendas", "Em Procissão Vão o Pão e o Vinho"),
            ("repertorio-2027/julho/2027-07-25.json", "oferendas", "As Nossas Ofertas de Vinho e de Pão"),
            ("repertorio-2027/julho/2027-07-25.json", "oferendas", "Muitos Grãos de Trigo"),
            ("F", "santo", None),
            ("F", "cordeiro", None),
            ("repertorio-2027/julho/2027-07-25.json", "comunhao", "Mesa da Partilha"),
            ("repertorio-2027/agosto/2027-08-01.json", "comunhao", "Pão da Vida"),
            ("repertorio-2027/setembro/2027-09-05.json", "comunhao", "Na Mesa da Eucaristia"),
            ("repertorio-2027/julho/2027-07-25.json", "pos-comunhao", "Graças, Pai"),
            ("repertorio-2027/julho/2027-07-25.json", "pos-comunhao", "Como És Lindo"),
            ("repertorio-2027/agosto/2027-08-01.json", "pos-comunhao", "Obrigado, Senhor"),
            ("repertorio-2027/julho/2027-07-04.json", "final", "Tu És a Razão da Jornada"),
            ("repertorio-2027/julho/2027-07-25.json", "final", "Ide por Todo o Mundo"),
            ("repertorio-2027/agosto/2027-08-29.json", "final", "Maria, Mãe dos Caminhantes"),
        ],
    },
    "2028-07-30": {
        "titulo": "17º Domingo do Tempo Comum",
        "cor": "verde",
        "api": "api-2028-07-30.json",
        "itens": [
            ("repertorio-2027/julho/2027-07-25.json", "entrada", "Por Um Pedaço de Pão"),
            ("repertorio-2027/junho/2027-06-06.json", "entrada", "Ó Pai, Somos Nós o Povo Eleito"),
            ("repertorio-2027/junho/2027-06-27.json", "entrada", "Deus Está Aqui"),
            ("F", "ato-penitencial", None),
            ("F", "gloria", None),
            ("repertorio-2027/agosto/2027-08-01.json", "oferendas", "Pão e Vinho Apresentamos com Louvor"),
            ("repertorio-2027/agosto/2027-08-22.json", "oferendas", "Em Tuas Mãos"),
            ("repertorio-2027/maio/2027-05-30.json", "oferendas", "Tudo o Que Tenho"),
            ("F", "santo", None),
            ("F", "cordeiro", None),
            ("repertorio-2027/agosto/2027-08-08.json", "comunhao", "Quem Come a Minha Carne e Bebe o Meu Sangue"),
            ("repertorio-2027/junho/2027-06-27.json", "comunhao", "Eu Não Sou Digno"),
            ("repertorio-2027/junho/2027-06-20.json", "comunhao", "Pão da Vida (Na Comunhão, Jesus Se Dá no Pão)"),
            ("repertorio-2027/agosto/2027-08-01.json", "pos-comunhao", "Te Amarei, Senhor"),
            ("repertorio-2027/agosto/2027-08-29.json", "pos-comunhao", "Oração da Noite"),
            ("repertorio-2027/agosto/2027-08-15.json", "pos-comunhao", "Sempre Te Darei Graças"),
            ("repertorio-2027/maio/2027-05-16.json", "final", "Um Só Corpo"),
            ("repertorio-2027/agosto/2027-08-08.json", "final", "Quando Jesus Passar"),
            ("repertorio-2027/julho/2027-07-11.json", "final", "Ide, Anunciai"),
        ],
    },
}


def montar(data, plano):
    resumo, completas = leituras(plano["api"])
    musicas = []
    for rel, momento, titulo in plano["itens"]:
        if rel == "F":
            musicas.append(dict(FIXOS[momento]))
        else:
            musicas.append(musica(rel, momento, titulo))
    doc = {
        "data": data,
        "titulo": plano["titulo"],
        "cor": plano["cor"],
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": musicas,
    }
    out = JULHO / f"{data}.json"
    out.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"OK {out.name}: {len(musicas)} músicas | {plano['titulo']} ({plano['cor']})")


if __name__ == "__main__":
    for data, plano in PLANO.items():
        montar(data, plano)
