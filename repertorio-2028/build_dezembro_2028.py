# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de DEZEMBRO/2028 a partir das músicas
verificadas de dezembro/2026, novembro/2027, janeiro/2027 e março/2027
(conteúdo copiado verbatim) + 3 músicas novas de entrada do Advento
verificadas no Cifra Club em 09/12/2026 + fixos de
repertorio-2027/marco/_fixos.json + leituras da API de liturgia.

Uso: python3 build_dezembro_2028.py

LEITURAS — ATENÇÃO: a API https://liturgia.up.railway.app/v2/ NÃO tem
dados de 2028 (devolve 404 "Não encontramos nenhuma liturgia para esta
data" para qualquer dia de 2028; cobre até 2027). Dezembro/2028 é do
ciclo A (ano litúrgico 2029; 2029 % 3 = 1 -> A), o mesmo ciclo dos
domingos de Advento de 2025. Por isso as leituras foram buscadas na API
para os domingos equivalentes do ciclo A em 2025 e salvas como
api-2028-12-*.json:
  2028-12-03 (1º Advento)  <- API 30/11/2025 (1º Domingo do Advento, A)
  2028-12-10 (2º Advento)  <- API 07/12/2025 (2º Domingo do Advento, A)
  2028-12-17 (3º Advento)  <- API 14/12/2025 (3º Domingo do Advento, A)
  2028-12-24 (4º Advento)  <- API 21/12/2025 (4º Domingo do Advento, A)
  2028-12-31 (Sagrada Família) <- API 28/12/2025 (Sagrada Família, A)
Título/cor conferidos também com js/liturgy.js (diaLiturgico) e com
`date`: 03/12 domingo, 08/12 sexta (Imaculada Conceição, sem missa),
25/12 segunda (Natal, sem missa), 31/12 domingo (Sagrada Família).
Quando a API passar a cobrir 2028, revalidar as leituras contra ela.

Seleção (3 opções por momento variável, 1 por fixo; sem repetição de
música dentro da mesma missa e, no Advento, sem repetição no mês):
- Advento (03, 10, 17, 24/12): 12 músicas distintas por momento, do
  acervo de 13 e 20/12/2026 + 2027-11-28 (1º Advento/2027) + 2027-01-03
  + 2027-03-28 + 3 entradas novas verificadas no Cifra Club.
- Sagrada Família (31/12): acervo de 27/12/2026, igual a 2027-12-26,
  EXCETO o final 'Família' (Régis Danese), de origem gospel e com
  decisão pendente de Eder — substituído por 'Famílias' (Jonny),
  já verificado em 2026-12-27.json.
- 'Imaculada, Maria de Deus' aparece em 13 e 20/12/2026 com conteúdos
  diferentes (Cantemos a Missa x Cifra Club): usada SÓ a versão de
  13/12 (id ae7a3f7a-48c2-5793-99d6-9851912f1e5c), unificada.
- 'Eis o Cordeiro de Deus' aparece 2x no mês com autores diferentes
  (Marcus Lima, 17/12; Marcus Vinícius Lima, 31/12) — transcrições
  distintas, ids distintos, como em dezembro/2027.
"""
import json
import re
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
DEZ = BASE / "repertorio-2028" / "dezembro"


def load(p):
    return json.load(open(p, encoding="utf-8"))


D13 = load(BASE / "repertorio-dezembro" / "2026-12-13.json")
D20 = load(BASE / "repertorio-dezembro" / "2026-12-20.json")
D25 = load(BASE / "repertorio-dezembro" / "2026-12-25.json")
D27 = load(BASE / "repertorio-dezembro" / "2026-12-27.json")
N28 = load(BASE / "repertorio-2027" / "novembro" / "2027-11-28.json")
J03 = load(BASE / "repertorio-2027" / "janeiro" / "2027-01-03.json")
M28 = load(BASE / "repertorio-2027" / "marco" / "2027-03-28.json")
FIXOS = load(BASE / "repertorio-2027" / "marco" / "_fixos.json")


def song(src, titulo, momento):
    """Busca a música (titulo, momento) no JSON indicado, cópia verbatim."""
    for m in src["musicas"]:
        if m["titulo"] == titulo and m["momento"].replace("_", "-") == momento:
            out = dict(m)
            out["momento"] = momento  # normaliza pos_comunhao -> pos-comunhao
            return out
    raise KeyError(f"{titulo!r} ({momento}) não achado em {src.get('titulo')}")


# --- 3 músicas novas de entrada do Advento, verificadas no Cifra Club
# em 09/12/2026 (páginas consultadas; conteúdo transcrito verbatim).
NOVAS = [
    {
        "momento": "entrada",
        "titulo": "Maranatha",
        "autor": "Eliana Ribeiro",
        "tom": "E",
        "youtube": "",
        "fonte": "Cifra Club",
        "fonte_url": "https://www.cifraclub.com.br/eliana-ribeiro/maranatha/",
        "conteudo": """Tom: E
[Intro] E  A  E  A
        C#m  A  E
        C#m  A  B

          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria
          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria

         A             B
Junto a toda criação unimos nossas vozes
A/C#                     B/D#
Para uma só voz então clamar

     E             A
Maranathá, vem Senhor Jesus!
    F#m                  D    A/C#
Esperamos Senhor a tua volta
     E             A
Maranathá, vem Senhor Jesus!
     F#m           A      B     E
Preparamo-nos pro dia que há de vir

( C#m  A  E )
( C#m  A  B )

          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria
          E       A
Sobre as nuvens virá o senhor
     F#m         A           C#m B
Revestido com poder honra e gló--ria

         A             B
Junto a toda criação unimos nossas vozes
A/C#                     B/D#
Para uma só voz então clamar

     E             A
Maranathá, vem Senhor Jesus!
    F#m                  D    A/C#
Esperamos Senhor a tua volta
     E             A
Maranathá, vem Senhor Jesus!
     F#m           A      B     E
Preparamo-nos pro dia que há de vir""",
    },
    {
        "momento": "entrada",
        "titulo": "Novo Amanhecer",
        "autor": "Comunidade Católica Shalom",
        "tom": "C",
        "youtube": "https://www.youtube.com/watch?v=S51N-U2bGB4",
        "fonte": "Cifra Club",
        "fonte_url": "https://www.cifraclub.com.br/comunidade-catolica-shalom/novo-amanhecer/",
        "conteudo": """Tom: C
[Intro] C  D/F#  F
        C  D/F#  F  F7

C9                 F
Vejo uma estrela a brilhar no céu
C9               F
Que manifesta o Seu Amor
G       Am          C             F
Sim, nascerá toda a Luz de Deus entre nós
G       Am       C               F
E surgirá nova vida, novo amanhece...er

( C  D/F#  F )
( C  D/F#  F )

C9                 F
Vejo uma estrela a brilhar no céu
C9               F
Que manifesta o Seu Amor
G/B       Am          C             F
Sim, nascerá toda a Luz de Deus entre nós
G/B       Am       C               F    G
E surgirá nova vida, novo amanhece...er

C9         D    F                 G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D         F             G4  G
Sim, surgirá entre os homens o Emanuel!
C9        D      F                G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D             F         G4  G
Sim, surgirá entre os homens o Emanuel!

       A9       D9          F#m      E4  E
Vem mudar a história da humanidade
       A9       D9             F#m    E4  E
E trazer salvação e paz aos seus!
        F#m     D9                   A   E/G#
Vem traçar um caminho de luz, de verdade
      Bm         A/C#  D        E     E  D# D
Onde nada é impossível a quem crêêêê  êêê

C9         D     F                 F
Sim, nascerá o Amor de Deus entre nós
Am         D/F#       Dm7
Sim, surgirá entre os homens o Emanuel!
C9        D     F                  G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D             F          G4  G
Sim, surgirá entre os homens o Emanuel! (o Emanueeel!)
C9        D      F                 G4  G
Sim, nascerá o Amor de Deus entre nós
C9        D             F          G4  G
Sim, surgirá entre os homens o Emanuel!

       C  D/F#  F
O Emanuel
       C  D/F#  F
O Emanuel
       C
O Emanuel""",
    },
    {
        "momento": "entrada",
        "titulo": "Que Germine o Salvador",
        "autor": "Pe. Silvio Milanez",
        "tom": "D",
        "youtube": "https://www.youtube.com/watch?v=wMZAX2ykzpQ",
        "fonte": "Cifra Club",
        "fonte_url": "https://www.cifraclub.com.br/catolicas/que-germine-o-salvador/",
        # A página do Cifra Club termina no 3º verso sem repetir o refrão;
        # o refrão final foi acrescentado conforme o Hinário do Tempo do
        # Advento (Diocese de Patos de Minas), que marca "(refrão)" após
        # o 3º verso. Verificar com a banda.
        "conteudo": """Tom: D

      D        G      D
O Senhor está pra chegar
       Bm7      A7    D
Já se cumpre a profecia
         D      G    D
E o seu reino então será
  Bm7      A7    D D7
Liberdade e alegria
        G     A9    F#m  Bm
E as nações enfim recebem
     Em    A9   D
Salvação a cada dia
      A9      A7         D
Das alturas orvalhem os céus
       A9         A7         D  D7
E das nuvens que chova a justiça!
      G         A9      F#m Bm
Que a terra se abra ao amor
     Em     A9         D  A7
E germine o Deus Salvador

        D    G     D
Vem de novo restaurar-nos
       Bm7   A7    D
De que lado estarás?
     D      A7    D
Indignado contra nós?
    Bm7  A7     D D7
E a vida não darás?
      G    A9  F#m Bm
Salvação e alegria
      Em       A9     D
Outra vez não nos trará?
      A9      A7         D
Das alturas orvalhem os céus
       A9         A7         D  D7
E das nuvens que chova a justiça!
      G         A9      F#m Bm
Que a terra se abra ao amor
     Em     A9         D  A7
E germine o Deus salvador

     D     G     D
Escutemos sua palavra
     Bm7     A7     D
É de paz que vai falar
        D          A7    D
Paz ao povo e aos seus fiéis
    Bm7    A7   D  D7
A quem dele se achegar
      G       A7  F#m Bm
Está perto a salvação
     Em     A7    D
E a glória vai voltar

      A9      A7         D
Das alturas orvalhem os céus
       A9         A7         D  D7
E das nuvens que chova a justiça!
      G         A9      F#m Bm
Que a terra se abra ao amor
     Em     A9         D  A7
E germine o Deus Salvador""",
    },
]


def nova(titulo):
    for n in NOVAS:
        if n["titulo"] == titulo:
            return dict(n)
    raise KeyError(f"nova {titulo!r} não definida")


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
    # O título do evangelho da SF vem com NBSP (\xa0) antes do ✠.
    titulo_ev = titulo_ev.replace("\xa0", " ")

    ref_salmo = sl["referencia"].split(",")[0]

    texto_salmo = sl["texto"].strip()
    # Correção do truncamento da API no Sl 127(128) da Sagrada Família
    # (mesma correção de build_dezembro.py 2027): "teme o Senh\n O
    # Senhor..." -> "teme o Senhor.\n— O Senhor te abençoe".
    texto_salmo = texto_salmo.replace(
        "teme o Senh\n O Senhor te abençoe",
        "teme o Senhor.\n— O Senhor te abençoe",
    )

    texto_pl = pl["texto"].strip()
    # API junta "17a" + "e" em "17ae" no Eclo 3 (Sagrada Família).
    texto_pl = texto_pl.replace("17ae,", "17a e,")
    texto_ev = ev["texto"].strip()
    # API junta "procurá-lo" + "entre" em "procurá-loe ntre" (Lc 2,44).
    texto_ev = texto_ev.replace("procurá-loe ntre", "procurá-lo entre")

    resumo = (
        f"1ª Leitura: {norm_ref(pl['referencia'])} · "
        f"Salmo: {ref_salmo} — refrão: {sl['refrao'].strip()} · "
        f"2ª Leitura: {norm_ref(sl2['referencia'])} · "
        f"Evangelho: {norm_ref(ev['referencia'])}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": norm_ref(pl["referencia"]),
            "titulo": titulo_pl,
            "texto": texto_pl,
        },
        "salmo": {
            "referencia": ref_salmo,
            "refrao": sl["refrao"].strip(),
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
            "texto": texto_ev,
        },
    }
    return resumo, completas


# (momento, titulo, fonte) — fonte: D13/D20/D25/D27/N28/J03/M28 ou 'nova'
PLAN = {
    "2028-12-03": {
        "titulo": "1º Domingo do Advento",
        "cor": "roxa",
        "sel": [
            ("entrada", "Preparai o Caminho", D13),
            ("entrada", "Ouve-se na terra um grito", D20),
            ("entrada", "Maranatha", "nova"),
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
    "2028-12-10": {
        "titulo": "2º Domingo do Advento",
        "cor": "roxa",
        "sel": [
            ("entrada", "Ó vem, Senhor, não tardes mais", D13),
            ("entrada", "Senhor, vem salvar teu povo", D13),
            ("entrada", "Novo Amanhecer", "nova"),
            ("oferendas", "As Nossas Mãos Se Abrem", D13),
            ("oferendas", "Abençoa", D13),
            ("oferendas", "Estar em Tuas Mãos", D20),
            ("comunhao", "Dizei, Gritai aos Corações Desanimados", D13),
            ("comunhao", "Pão da Vida", D20),
            ("comunhao", "Eu Sou o Pão da Vida", D20),
            ("pos-comunhao", "Santa Maria, Eu Quero Te Agradecer (Ação de Graças)", D13),
            ("pos-comunhao", "Ação de Graças", D13),
            ("pos-comunhao", "Magnificat - Cântico de Maria", D20),
            ("final", "Maria de Nazaré", D13),
            ("final", "A Escolhida", D13),
            ("final", "Como o sol nasce da aurora", D20),
        ],
        "fixos": ["ato-penitencial", "santo", "cordeiro"],
    },
    "2028-12-17": {
        "titulo": "3º Domingo do Advento",
        "cor": "rosa",
        "sel": [
            ("entrada", "Alegrai-vos, Ele está bem perto", D13),
            ("entrada", "Sempre alegrai-vos no Senhor, sempre alegrai-vos!", D13),
            ("entrada", "Ó vem, ó vem, Emanuel", D20),
            ("oferendas", "Recebe, ó Pai", D20),
            ("oferendas", "É Prova de Amor", D20),
            ("oferendas", "Bendito Sejais, Senhor", D20),
            ("comunhao", "És Tu o Messias", D13),
            ("comunhao", "Quem Come a Minha Carne", D20),
            ("comunhao", "Eis o Cordeiro de Deus", D20),
            ("pos-comunhao", "O Cântico de Maria", D20),
            ("pos-comunhao", "Magnificat", D20),
            ("pos-comunhao", "Te louvo, meu Senhor", D20),
            ("final", "Maria, Mãe dos Caminhantes", D20),
            ("final", "Consagração a Nossa Senhora", D20),
            ("final", "Ave Maria dos Noivos", D20),
        ],
        "fixos": ["ato-penitencial", "santo", "cordeiro"],
    },
    "2028-12-24": {
        "titulo": "4º Domingo do Advento",
        "cor": "roxa",
        "sel": [
            ("entrada", "Céus, deixai cair o orvalho", D20),
            ("entrada", "Das alturas orvalhem os céus", D20),
            ("entrada", "Que Germine o Salvador", "nova"),
            ("oferendas", "As Nossas Ofertas de Vinho e de Pão", M28),
            ("oferendas", "Senhor, Recebe a Nossa Oferta", N28),
            ("oferendas", "Recebe, Senhor, Nossa Vida", N28),
            ("comunhao", "A Anunciação (4° Domingo do Advento)", D20),
            ("comunhao", "Eu Não Sou Digno", D25),
            ("comunhao", "Eu Sou o Pão que Vem do Céu", J03),
            ("pos-comunhao", "Graças Te Dou", D20),
            ("pos-comunhao", "Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma", N28),
            ("pos-comunhao", "Criai em Mim um Coração que Seja Puro", N28),
            ("final", "Eis o Tempo de Conversão", N28),
            ("final", "Um Novo Caminho", N28),
            ("final", "Ó Mãe do Redentor", J03),
        ],
        "fixos": ["ato-penitencial", "santo", "cordeiro"],
    },
    "2028-12-31": {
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
            ("final", "Famílias", D27),
        ],
        "fixos": ["ato-penitencial", "gloria", "santo", "cordeiro"],
    },
}

# Atenção: em 10/12 "Eu Sou o Pão da Vida" é de Padre Kleber Tostes
# (D20); existe outra música de mesmo título de Padre Cícero (01/08) e
# de Marcus Lima — transcrições diferentes, pares (titulo, autor)
# distintos, sem colisão de id. Em 17/12 "Eis o Cordeiro de Deus" é de
# Marcus Lima (D20) e em 31/12 é de Marcus Vinícius Lima (D27).
# "Pão da Vida" em 10/12 é de Eliana Ribeiro (D20); a versão de
# 25/12/2026 ("Não confirmado") NÃO foi usada.
for data, cfg in PLAN.items():
    musicas = []
    for momento, titulo, src in cfg["sel"]:
        if src == "nova":
            musicas.append(nova(titulo))
        else:
            musicas.append(song(src, titulo, momento))
    for fixo in cfg["fixos"]:
        musicas.append(dict(FIXOS[fixo]))
    # sem repetição dentro da missa
    titulos = [(m["momento"], m["titulo"]) for m in musicas]
    assert len(titulos) == len(set(titulos)), f"repetição em {data}: {titulos}"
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

# sem repetição de música no mês do Advento (exceto fixos)
from collections import Counter

usos = Counter()
for data in ["2028-12-03", "2028-12-10", "2028-12-17", "2028-12-24"]:
    d = load(DEZ / f"{data}.json")
    for m in d["musicas"]:
        if m["momento"] not in ("ato-penitencial", "santo", "cordeiro"):
            usos[(m["titulo"], m["autor"])] += 1
reps = {k: v for k, v in usos.items() if v > 1}
print("repetições no Advento (deveria ser vazio):", reps)
