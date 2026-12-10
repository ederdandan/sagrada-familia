# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de DEZEMBRO/2027 a partir das músicas
verificadas de dezembro/2026 (conteúdo copiado verbatim) + fixos de
repertorio-2027/marco/_fixos.json + leituras da API (arquivos
repertorio-2027/dezembro/api-2027-12-*.json).

Uso: python3 build_dezembro.py

Seleção (3 opções por momento variável, 1 por fixo; sem repetição de
música dentro do mês, exceto os fixos):
- Advento (05, 12, 19/12): cada música do acervo de 13 e 20/12/2026 usada
  no máximo 1 vez no mês (o acervo tem 9-10 por momento, 9 slots).
- Natal (25/12) e Sagrada Família (26/12): acervos de 25 e 27/12/2026.
- Casos de mesmo título com transcrições diferentes em dezembro/2026
  (conteúdo diferente): cada versão é usada no máximo 1 vez, sempre
  verbatim com o (titulo, autor) da fonte indicada.
"""
import json
import re
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
DEZ = BASE / "repertorio-2027" / "dezembro"


def load(p):
    return json.load(open(p, encoding="utf-8"))


D13 = load(BASE / "repertorio-dezembro" / "2026-12-13.json")
D20 = load(BASE / "repertorio-dezembro" / "2026-12-20.json")
D25 = load(BASE / "repertorio-dezembro" / "2026-12-25.json")
D27 = load(BASE / "repertorio-dezembro" / "2026-12-27.json")
FIXOS = load(BASE / "repertorio-2027" / "marco" / "_fixos.json")


def song(src, titulo, momento):
    """Busca a música (titulo, momento) no JSON de dezembro/2026 indicado,
    devolvendo cópia verbatim."""
    for m in src["musicas"]:
        if m["titulo"] == titulo and m["momento"].replace("_", "-") == momento:
            out = dict(m)
            out["momento"] = momento  # normaliza pos_comunhao -> pos-comunhao
            return out
    raise KeyError(f"{titulo!r} ({momento}) não achado em {src['titulo']}")


def norm_ref(ref):
    """Mq 5, 1-4a -> Mq 5,1-4a; Eclo 3, 3-7. 14-17a -> Eclo 3,3-7.14-17a."""
    return re.sub(r"\.\s+", ".", re.sub(r",\s+", ",", ref)).strip()


def leituras(api_path):
    api = load(api_path)
    L = api["leituras"]
    pl = L["primeiraLeitura"][0]
    sl = L["salmo"][0]
    sl2 = L["segundaLeitura"][0]
    ev = L["evangelho"][0]

    titulo_pl = pl["titulo"].replace("Livro do Livro", "Leitura do Livro")
    titulo_ev = re.sub(r"\s*✠\s*", " ", ev["titulo"]).strip()
    titulo_ev = re.sub(r"\s+", " ", titulo_ev)

    # Referência curta do salmo (padrão de março/abril): Sl 125(126).
    # Sl 79 da API é o Sl 79(80) da numeração da CNBB.
    ref_salmo = sl["referencia"].split(",")[0]
    if ref_salmo == "Sl 79":
        ref_salmo = "Sl 79(80)"

    texto_salmo = sl["texto"].strip()
    # Correção de truncamento da API em 26/12: "teme o Senh\n O Senhor..."
    # O texto correto do Sl 127(128),4-5 é "teme o Senhor. O Senhor te
    # abençoe de Sião, cada dia de tua vida."
    texto_salmo = texto_salmo.replace(
        "teme o Senh\n O Senhor te abençoe",
        "teme o Senhor.\n— O Senhor te abençoe",
    )

    resumo = (
        f"1ª Leitura: {norm_ref(pl['referencia'])} · "
        f"Salmo: {ref_salmo} — refrão: {sl['refrao']} · "
        f"2ª Leitura: {norm_ref(sl2['referencia'])} · "
        f"Evangelho: {norm_ref(ev['referencia'])}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": norm_ref(pl["referencia"]),
            "titulo": titulo_pl,
            "texto": pl["texto"].strip(),
        },
        "salmo": {
            "referencia": ref_salmo,
            "refrao": sl["refrao"],
            "texto": texto_salmo,
        },
        "segunda_leitura": {
            "referencia": norm_ref(sl2["referencia"]),
            "titulo": sl2["titulo"],
            "texto": sl2["texto"].strip(),
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": titulo_ev,
            "texto": ev["texto"].strip(),
        },
    }
    return resumo, completas


# (momento, titulo, fonte) — fonte: D13/D20/D25/D27 ou 'fixos'
PLAN = {
    "2027-12-05": {
        "titulo": "2º Domingo do Advento",
        "cor": "roxa",
        "sel": [
            ("entrada", "Preparai o Caminho", D13),
            ("entrada", "Ouve-se na terra um grito", D20),
            ("entrada", "Ó vem, Senhor, não tardes mais", D13),
            ("oferendas", "É Dom de Amor", D13),
            ("oferendas", "A Nossa Oferta Apresentamos no Altar", D13),
            ("oferendas", "Pão e Vinho Apresentamos com Louvor", D13),
            ("comunhao", "Vem, ó Senhor, com o Teu povo caminhar", D13),
            ("comunhao", "Vem Senhor Jesus", D13),
            ("comunhao", "Em Vosso Meio Está Alguém", D13),
            ("pos-comunhao", "Obrigado, Senhor", D13),
            ("pos-comunhao", "Sempre Te Darei Graças", D13),
            ("pos-comunhao", "Sacramento da Comunhão", D13),
            ("final", "Imaculada, Maria de Deus", D13),
            ("final", "Magnificat", D13),
            ("final", "Salve Rainha", D13),
        ],
        "fixos": ["ato-penitencial", "santo", "cordeiro"],
    },
    "2027-12-12": {
        "titulo": "3º Domingo do Advento",
        "cor": "rosa",
        "sel": [
            ("entrada", "Alegrai-vos, Ele está bem perto", D13),
            ("entrada", "Sempre alegrai-vos no Senhor, sempre alegrai-vos!", D13),
            ("entrada", "Senhor, vem salvar teu povo", D13),
            ("oferendas", "As Nossas Mãos Se Abrem", D13),
            ("oferendas", "Abençoa", D13),
            ("oferendas", "Estar em Tuas Mãos", D20),
            ("comunhao", "Dizei, Gritai aos Corações Desanimados", D13),
            ("comunhao", "És Tu o Messias", D13),
            ("comunhao", "Pão da Vida", D20),
            ("pos-comunhao", "Santa Maria, Eu Quero Te Agradecer (Ação de Graças)", D13),
            ("pos-comunhao", "Ação de Graças", D13),
            ("pos-comunhao", "Magnificat", D20),
            ("final", "Maria de Nazaré", D13),
            ("final", "A Escolhida", D13),
            ("final", "Como o sol nasce da aurora", D20),
        ],
        "fixos": ["ato-penitencial", "santo", "cordeiro"],
    },
    "2027-12-19": {
        "titulo": "4º Domingo do Advento",
        "cor": "roxa",
        "sel": [
            ("entrada", "Céus, deixai cair o orvalho", D20),
            ("entrada", "Das alturas orvalhem os céus", D20),
            ("entrada", "Ó vem, ó vem, Emanuel", D20),
            ("oferendas", "É Prova de Amor", D20),
            ("oferendas", "Bendito Sejais, Senhor", D20),
            ("oferendas", "Recebe, ó Pai", D20),
            ("comunhao", "A Anunciação (4° Domingo do Advento)", D20),
            ("comunhao", "Eu Sou o Pão da Vida", D20),
            ("comunhao", "Eis o Cordeiro de Deus", D20),
            ("pos-comunhao", "Magnificat - Cântico de Maria", D20),
            ("pos-comunhao", "O Cântico de Maria", D20),
            ("pos-comunhao", "Te louvo, meu Senhor", D20),
            ("final", "Maria, Mãe dos Caminhantes", D20),
            ("final", "Consagração a Nossa Senhora", D20),
            ("final", "Ave Maria dos Noivos", D20),
        ],
        "fixos": ["ato-penitencial", "santo", "cordeiro"],
    },
    "2027-12-25": {
        "titulo": "Natal do Senhor",
        "cor": "branca",
        "sel": [
            ("entrada", "Nasceu o Salvador", D25),
            ("entrada", "Ó Vinde, Adoremos", D25),
            ("entrada", "Nasceu-nos hoje um menino", D25),
            ("oferendas", "A Festa dos Dons", D25),
            ("oferendas", "Senhor, Aceita Nosso Vinho e Nosso Pão", D25),
            ("oferendas", "Ofertas Singelas", D25),
            ("comunhao", "Noite Feliz", D25),
            ("comunhao", "Eu Não Sou Digno", D25),
            ("comunhao", "Vem Senhor Jesus / Canto Comunhão (pot-pourri)", D25),
            ("pos-comunhao", "Tudo Posso", D25),
            ("pos-comunhao", "Sacrário Teu", D25),
            ("pos-comunhao", "Amar-Te Mais", D25),
            ("final", "Bate o Sino", D25),
            ("final", "É Natal", D25),
            ("final", "Cristãos, Vinde Todos (Adeste Fideles)", D25),
        ],
        "fixos": ["ato-penitencial", "gloria", "santo", "cordeiro"],
    },
    "2027-12-26": {
        "titulo": "Sagrada Família de Jesus, Maria e José",
        "cor": "branca",
        "sel": [
            ("entrada", "Família, Vive Tua Missão (Sagrada Família de Nazaré)", D27),
            ("entrada", "Família de Nazaré", D27),
            ("entrada", "Sagrada Família", D27),
            ("oferendas", "Pão e Vinho", D27),
            ("oferendas", "Em Procissão Vão o Pão e o Vinho", D27),
            ("oferendas", "Bendito Seja Deus Pai", D27),
            ("comunhao", "Quando Teu Pai Revelou o Segredo a Maria", D27),
            ("comunhao", "Eis o Cordeiro de Deus", D27),
            ("comunhao", "Quem Come a Minha Carne e Bebe o Meu Sangue", D27),
            ("pos-comunhao", "Cântico de Simeão", D27),
            ("pos-comunhao", "Muito Obrigado, Senhor", D27),
            ("pos-comunhao", "Graças e Louvores", D27),
            ("final", "Oração pela Família", D27),
            ("final", "Abençoa, Senhor, a Minha Família", D27),
            ("final", "Família", D27),
        ],
        "fixos": ["ato-penitencial", "gloria", "santo", "cordeiro"],
    },
}

# Atenção: em 12/12 a entrada de 20/12 "Pão da Vida" é de Eliana Ribeiro
# (D20); em 19/12 "Eis o Cordeiro de Deus" é de Marcus Lima (D20) e em
# 26/12 é de Marcus Vinícius Lima (D27) — transcrições diferentes, pares
# (titulo, autor) distintos, sem colisão de id.
for data, cfg in PLAN.items():
    musicas = []
    for momento, titulo, src in cfg["sel"]:
        musicas.append(song(src, titulo, momento))
    for fixo in cfg["fixos"]:
        musicas.append(dict(FIXOS[fixo]))
    resumo, completas = leituras(DEZ / f"api-{data}.json")
    out = {
        "data": data,
        "titulo": cfg["titulo"],
        "cor": cfg["cor"],
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": musicas,
    }
    p = DEZ / f"{data}.json"
    p.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    sem_yt = [m["titulo"] for m in musicas if not m.get("youtube")]
    print(f"OK {p.name}: {len(musicas)} músicas | sem YouTube: {sem_yt}")
