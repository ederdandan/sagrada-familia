# -*- coding: utf-8 -*-
"""Monta os 4 JSONs de novembro/2027.

- Leituras: texto integral da API (api-2027-11-*.json), com apenas as
  correções documentadas de OCR da API (vírgula no lugar do nº do
  versículo) e remoção do ✠ dos títulos dos Evangelhos.
- Músicas: cópias VERBATIM de meses anteriores (mesmo titulo|autor ->
  mesmo id, mesmo conteúdo), salvo as 2 músicas novas pesquisadas
  (Bem-Aventurados / Marcos da Matta; Bem-Aventurados os que têm um
  coração de pobre / Frei Joel Postma) e a do PDF do ministério
  (Vem, Senhor, Nossa Esperança / Banda Capella, vinda de
  supabase/import-pdfs-13-12.sql).
"""
import json
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
REP = BASE / "repertorio-2027"
NOV = REP / "novembro"
FIXOS = json.load(open(REP / "_fixos.json", encoding="utf-8"))

CORRECOES_TEXTO = [
    ("“N,aquele tempo", "“Naquele tempo"),   # Dn 12,1 (API 14/11)
    ("“C,ontinuei", "“Continuei"),           # Dn 7,13 (API 21/11)
]


def limpar(texto):
    for a, b in CORRECOES_TEXTO:
        texto = texto.replace(a, b)
    return texto


def leituras(dia):
    api = json.load(open(NOV / f"api-2027-11-{dia}.json", encoding="utf-8"))
    L = api["leituras"]
    p1 = L["primeiraLeitura"][0]
    sl = L["salmo"][0]
    p2 = L["segundaLeitura"][0]
    ev = L["evangelho"][0]
    resumo = (
        f"1ª Leitura: {p1['referencia']} · Salmo: {sl['referencia']} — refrão: {sl['refrao']} "
        f"· 2ª Leitura: {p2['referencia']} · Evangelho: {ev['referencia']}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": p1["referencia"],
            "titulo": p1["titulo"],
            "texto": limpar(p1["texto"]),
        },
        "salmo": {
            "referencia": sl["referencia"],
            "refrao": sl["refrao"],
            "texto": limpar(sl["texto"]),
        },
        "segunda_leitura": {
            "referencia": p2["referencia"],
            "titulo": p2["titulo"],
            "texto": limpar(p2["texto"]),
        },
        "evangelho": {
            "referencia": ev["referencia"],
            "titulo": ev["titulo"].replace(" ✠", ""),
            "texto": limpar(ev["texto"]),
        },
    }
    return resumo, completas


def buscar(arquivo, titulo, autor):
    j = json.load(open(REP / arquivo, encoding="utf-8"))
    for m in j["musicas"]:
        if m["titulo"] == titulo and m["autor"] == autor:
            return dict(m)
    raise KeyError(f"{titulo} | {autor} não achado em {arquivo}")


NOVAS = {
    ("Bem-Aventurados", "Marcos da Matta e Cristiane da Matta"): {
        "momento": "entrada",
        "titulo": "Bem-Aventurados",
        "autor": "Marcos da Matta e Cristiane da Matta",
        "tom": "C",
        "youtube": "https://www.youtube.com/watch?v=wUnb-eKhdjQ",
        "fonte": "YouTube — descrição do vídeo (Joelma Datovo)",
        "fonte_url": "https://www.youtube.com/watch?v=wUnb-eKhdjQ",
        "conteudo": """Tom: C

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 1]
                             Am                          Dm              G7
Os pobres de espírito. Quem constrói comunidade
              F                         C              Dm          C
para quem seu Deus é tudo. É valor  absoluto.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 2]
                          Am                  Dm                        G7
Aquele que é aflito. Com as dores do desprezado.
                 F                  C                       Dm                    C
Todo aquele que é manso. Quer os povos apaziguados.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 3]
                               Am                  Dm                  G7
Quem tem misericórdia Compreende os limitados.
                    F                       C                   Dm                C
Quem perdoa sempre e sempre e consola os cansados.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.

[Estrofe 4]
                           Am                Dm                        G7
O puro de coração Que no bem sempre acredita.
                F                     C           Dm                         C
Quem é reto na intenção e sincero com seu irmão.

[Refrão]
   C                Dm      G7                    C
Bem-Aventurados são todos os santos
 Am              Dm                G7                    F  C
Bem-Aventurado quem busca a santidade.
             G7                            F  C
Eternamente bem-aventurado.""",
    },
    ("Bem-Aventurados os que têm um coração de pobre", "Frei Joel Postma"): {
        "momento": "comunhao",
        "titulo": "Bem-Aventurados os que têm um coração de pobre",
        "autor": "Frei Joel Postma",
        "tom": "E",
        "youtube": "https://www.youtube.com/watch?v=T2VRRCw3LjU",
        "fonte": "YouTube — descrição do vídeo (Priscila Souza)",
        "fonte_url": "https://www.youtube.com/watch?v=T2VRRCw3LjU",
        "conteudo": """Tom: E

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 1]
                    E                                        B
1 - Senhor Deus, a vós elevo minha alma
                    C#m                  G#m               C#m
Em vós confio: Que eu não seja envergonhado!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 2]
                E                                              B
2 - Mostrai-me, ó Senhor, vossos caminhos
       C#m               G#m                C#m
E fazei-me conhecer a vossa estrada!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 3]
                        E                                             B
3 - Vossa verdade me oriente e me conduza
       C#m                  G#m            C#m
Porque sois o Deus da minha salvação!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 4]
                  E                                                     B
4 - Recordai, Senhor meu Deus, vossa ternura
      C#m               G#m                 C#m
E a vossa compaixão que são eternas!

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 5]
                 E                                  B
5 - O Senhor é piedade e retidão
             C#m                G#m                  C#m
E reconduz ao bom caminho os pecadores

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 6]
                E                                       B
6 - Ele dirige os humildes na justiça
          C#m                G#m               C#m
E aos pobres ele ensina o seu caminho

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!

[Estrofe 7]
                 E                                                  B
7 - O Senhor se torna íntimo aos que o temem
          C#m           G#m           C#m
E lhes dá a conhecer sua Aliança

[Refrão]
  E                  B                     C#m              G#       C#m
Bem-aventurados os que têm um coração de pobre
              F#m                          G#7
Porque deles é o reino dos céus
                                                C#m
Porque deles é o reino dos céus!""",
    },
    # Vinda do PDF do ministério (supabase/import-pdfs-13-12.sql) — id
    # 09e14549-fe8e-5077-a5b9-9110ac290303 já existe no banco; o gerador
    # de SQL a recupera pelo lookup em todos os SQLs. origem='pdf'
    # (o gerador grava 'web' por padrão — corrigir no SQL gerado).
    ("Vem, Senhor, Nossa Esperança", "Banda Capella"): {
        "momento": "entrada",
        "titulo": "Vem, Senhor, Nossa Esperança",
        "autor": "Banda Capella",
        "tom": "A",
        "youtube": "",
        "fonte": "PDF do ministério (ENTRADA_-_VEM_SENHOR_NOSSA_ESPERANCA_12.pdf)",
        "fonte_url": "",
        "conteudo": """Tom: A
Intro: A Bm7 E A

A          Bm7        E       A
Desperta o mundo, a esperança vem

D        E     C#m7     F#m
Surge em nós a vida e a luz

B7            E
O povo clama, vem nos salvar

B7                 E
Ao nosso encontro, vem Jesus!

A            C#m7
Vem, Senhor, vem nos salvar

D                A
Nossa esperança, vem renovar

Bm7          A
Vem, Senhor, vem, Senhor

B7             E
Estamos a te esperar   (2x)

A          Bm7       E       A
O povo se alegra, o Senhor virá

D        E        C#m7   F#m
A sua promessa se cumprirá

B7                  E
A terra se enche de vida e paz

B7                  E
O Deus que nos ama, a nós virá""",
    },
}


# (momento, titulo, autor, arquivo-fonte) — fixos vêm de _fixos.json
PLANOS = {
    "2027-11-07": {
        "titulo": "Todos os Santos",
        "cor": "branca",
        "itens": [
            ("entrada", "Bem-Aventurados", "Marcos da Matta e Cristiane da Matta", None),
            ("entrada", "Senhor, quem entrará?", "Pe. Zezinho", "fevereiro/2027-02-07.json"),
            ("entrada", "O Povo de Deus", "Pe. Zezinho", "junho/2027-06-13.json"),
            ("ato-penitencial", None, None, None),
            ("gloria", None, None, None),
            ("oferendas", "A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma", "../repertorio-dezembro/2026-12-13.json"),
            ("oferendas", "Bendito Sejais, Senhor", "Hinário Litúrgico da CNBB (letra: Frei José Moacyr Cadenassi; música: Pe. Ney Brasil)", "../repertorio-dezembro/2026-12-20.json"),
            ("oferendas", "Nossos Dons Apresentamos", "Frei José Moacyr Cadenassi / Adenor Leonardo Terra", "marco/2027-03-07.json"),
            ("santo", None, None, None),
            ("cordeiro", None, None, None),
            ("comunhao", "Bem-Aventurados os que têm um coração de pobre", "Frei Joel Postma", None),
            ("comunhao", "Fica Conosco, Senhor", "Pe. João Carlos", "marco/2027-03-28.json"),
            ("comunhao", "Vinde a Mim", "Grupo Chamas", "fevereiro/2027-02-07.json"),
            ("pos-comunhao", "Oração de São Francisco", "Pe. Irala", "marco/2027-03-07.json"),
            ("pos-comunhao", "Cantarei Eternamente", "Comunidade Católica Shalom", "junho/2027-06-13.json"),
            ("pos-comunhao", "Te louvo, Senhor", "João Pedro Limeira", "fevereiro/2027-02-07.json"),
            ("final", "Sal da Terra", "Pe. Zezinho", "janeiro/2027-01-24.json"),
            ("final", "Estrela da Manhã", "Melissa e Mateus", "fevereiro/2027-02-07.json"),
            ("final", "Ide por Todo o Mundo", "Renato Caron", "marco/2027-03-28.json"),
        ],
    },
    "2027-11-14": {
        "titulo": "33º Domingo do Tempo Comum",
        "cor": "verde",
        "itens": [
            ("entrada", "Senhor, vem salvar teu povo", "Pe. José Weber", "setembro/2027-09-05.json"),
            ("entrada", "O Senhor é minha luz e salvação", "Católicas", "fevereiro/2027-02-21.json"),
            ("entrada", "Reunidos Aqui", "Católica Jovem", "janeiro/2027-01-17.json"),
            ("ato-penitencial", None, None, None),
            ("gloria", None, None, None),
            ("oferendas", "Este Sacrifício de Louvor", "Pe. Ney Brasil", "fevereiro/2027-02-21.json"),
            ("oferendas", "De Mãos Estendidas", "Coral Palestrina", "janeiro/2027-01-10.json"),
            ("oferendas", "Tudo é Teu, Senhor", "Fr. Luiz Turra", "fevereiro/2027-02-21.json"),
            ("santo", None, None, None),
            ("cordeiro", None, None, None),
            ("comunhao", "Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber", "janeiro/2027-01-17.json"),
            ("comunhao", "Provai e vede quão suave é o Senhor", "Flávio Cardoso Matias", "fevereiro/2027-02-14.json"),
            ("comunhao", "Eu Sou o Pão Vivo Descido do Céu", "Carlos Silva", "janeiro/2027-01-10.json"),
            ("pos-comunhao", "Guardai-me, ó Deus", "Comunidade Católica Shalom", "fevereiro/2027-02-28.json"),
            ("pos-comunhao", "Creio em Ti, Senhor", "Louvemos", "fevereiro/2027-02-21.json"),
            ("pos-comunhao", "Crer em Ti", "Canal da Graça", "fevereiro/2027-02-21.json"),
            ("final", "Quando Jesus Passar", "Pe. Zezinho", "janeiro/2027-01-10.json"),
            ("final", "Anunciaremos Teu Reino", "Pe. José Weber / Cristóbal Halffter", "maio/2027-05-09.json"),
            ("final", "É Missão de Todos Nós", "Zé Vicente", "junho/2027-06-13.json"),
        ],
    },
    "2027-11-21": {
        "titulo": "Nosso Senhor Jesus Cristo, Rei do Universo",
        "cor": "branca",
        "itens": [
            ("entrada", "Glória, Louvor, Honra a Ti (Hino a Cristo Rei)", "Pe. José Ximenes", "marco/2027-03-21.json"),
            ("entrada", "Hosana ao Filho de Davi", "José Alves", "marco/2027-03-21.json"),
            ("entrada", "Servir É Reinar", "Gen Verde", "setembro/2027-09-19.json"),
            ("ato-penitencial", None, None, None),
            ("gloria", None, None, None),
            ("oferendas", "Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva", "marco/2027-03-28.json"),
            ("oferendas", "Bendito Seja Deus Pai", "Pe. José Cândido da Silva", "../repertorio-dezembro/2026-12-27.json"),
            ("oferendas", "Nossa Oferta", "Comunidade Católica Shalom", "janeiro/2027-01-24.json"),
            ("santo", None, None, None),
            ("cordeiro", None, None, None),
            ("comunhao", "Vem Senhor Jesus", "Pe. Rafael, Wenderson Marques e Andreza Marques (Banda Capella)", "../repertorio-dezembro/2026-12-13.json"),
            ("comunhao", "Eu Sou o Pão da Vida", "Padre Kleber Tostes", "../repertorio-dezembro/2026-12-20.json"),
            ("comunhao", "Quem Come a Minha Carne e Bebe o Meu Sangue", "Frei Wanderson Luiz Freitas, O. Carm.", "../repertorio-dezembro/2026-12-27.json"),
            ("pos-comunhao", "Diante do Rei", "Walmir Alencar", "maio/2027-05-09.json"),
            ("pos-comunhao", "O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva", "abril/2027-04-04.json"),
            ("pos-comunhao", "Te Amarei, Senhor", "Pe. Zezinho", "janeiro/2027-01-17.json"),
            ("final", "Anunciamos o Rei", "Comunidade Palavra Viva", "maio/2027-05-02.json"),
            ("final", "Cristo Vence", "Tradicional (D.R.)", "marco/2027-03-21.json"),
            ("final", "Glória ao Pai Criador", "Músicas Católicas", "maio/2027-05-23.json"),
        ],
    },
    "2027-11-28": {
        "titulo": "1º Domingo do Advento",
        "cor": "roxa",
        "itens": [
            ("entrada", "Vem, Senhor, Nossa Esperança", "Banda Capella", None),
            ("entrada", "Ó vem, Senhor, não tardes mais", "Zé Vicente", "../repertorio-dezembro/2026-12-13.json"),
            ("entrada", "Preparai o Caminho", "Marcelo Oliveira", "../repertorio-dezembro/2026-12-13.json"),
            ("ato-penitencial", None, None, None),
            # SEM Glória no Advento
            ("oferendas", "Senhor, Recebe a Nossa Oferta", "Américo Soares Fonseca", "fevereiro/2027-02-14.json"),
            ("oferendas", "As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur", "marco/2027-03-28.json"),
            ("oferendas", "Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)", "../repertorio-dezembro/2026-12-27.json"),
            ("santo", None, None, None),
            ("cordeiro", None, None, None),
            ("comunhao", "Vem, ó Senhor, com o Teu povo caminhar", "Fátima de Oliveira e Pe. José Weber", "../repertorio-dezembro/2026-12-13.json"),
            ("comunhao", "Em Vosso Meio Está Alguém", "Pe. José Weber", "../repertorio-dezembro/2026-12-13.json"),
            ("comunhao", "Dizei, Gritai aos Corações Desanimados", "Reginaldo Veloso", "../repertorio-dezembro/2026-12-13.json"),
            ("pos-comunhao", "Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma", "Esther Bimbato", "marco/2027-03-07.json"),
            ("pos-comunhao", "A Ti, Senhor, Elevo a Minha Alma (Salmo 25)", "GAD", "marco/2027-03-14.json"),
            ("pos-comunhao", "Criai em Mim um Coração que Seja Puro", "Carlos Tocco e Paulinho de Jesus (Canção Nova)", "marco/2027-03-14.json"),
            ("final", "Ó vem, ó vem, Emanuel", "D.R.", "../repertorio-dezembro/2026-12-20.json"),
            ("final", "Eis o Tempo de Conversão", "Pe. José Weber", "marco/2027-03-07.json"),
            ("final", "Um Novo Caminho", "Adair Bertoni", "janeiro/2027-01-03.json"),
        ],
    },
}


def montar(data, plano):
    dia = int(data[-2:])
    resumo, completas = leituras(dia)
    musicas = []
    for momento, titulo, autor, fonte in plano["itens"]:
        if titulo is None:
            e = dict(FIXOS[momento])
        else:
            if fonte is None:
                e = dict(NOVAS[(titulo, autor)])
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
