# -*- coding: utf-8 -*-
"""Monta os JSONs de setembro/2028 copiando os objetos de música EXATOS dos
JSONs já existentes no repo (dezembro/2026 a dezembro/2027), para que músicas
compartilhadas tenham conteúdo byte a byte idêntico (o ID é uuid5 de
título|autor — conteúdos diferentes sob o mesmo ID quebram a importação).

Uso: python3 build_setembro.py
Escreve repertorio-2028/setembro/2028-09-*.json e imprime o relatório.

Leituras:
- 22º, 23º e 25º Domingo do Tempo Comum (ciclo C): copiadas da API
  https://liturgia.up.railway.app/v2/ nas datas equivalentes do ciclo C em
  2025 (31/08, 07/09 e 21/09/2025 — salvas como api-2025-*.json), pois a API
  NÃO cobre 2028 (verificado: /v2/ e /v3/ retornam
  {"erro": "Não encontramos nenhuma liturgia para esta data"} para
  03, 10, 17 e 24/09/2028 e até para 01/01/2028). Título/cor conferidos
  também no cálculo local de js/liturgy.js (diaLiturgico): os 4 domingos são
  verdes, com Glória, ciclo C.
- 24º Domingo do Tempo Comum (ciclo C): a API não tem nenhuma data de ciclo C
  com esse domingo (em 2025 ele caiu em 14/09, Exaltação da Santa Cruz).
  Leituras copiadas do roteiro da Missa de 11/09/2022 (24º Domingo do Tempo
  Comum, Ano C), Missionárias Servas do Espírito Santo:
  http://msabrasil.msaperu.org/arquivo/Liturgia/24%C2%BA%20Domingo%20do%20Tempo%20Comum%20-%20Ano%20C%20-%20110922.pdf
  (mesma tradução CNBB da API). Referências conferidas com o Lecionário
  dominical: Ex 32,7-11.13-14; Sl 50(51); 1Tm 1,12-17; Lc 15,1-32.
  A referência do evangelho segue o padrão da API para forma longa/breve
  ("Lc 16,1-13 ou 10-13" no 25º): "Lc 15,1-32 ou 1-10" — a forma breve
  (1-10) é inferência do padrão, NÃO foi copiada da API; ver NOTAS-LEITURAS.md.
  A referência do salmo segue o valor que a própria API dá para o Sl 51
  (Quarta-feira de Cinzas 05/03/2025): "Sl 50(51)".

Variantes divergentes (mesma chave título|autor com conteúdos diferentes no
repo): usa a variante com MAIS ocorrências no repo (desempate: arquivo mais
recente). Exceção: "Nossa Oferta de Amor" tem 3 variantes divergentes e foi
TROCADA por "Minha Oferta" (Elisabete do Prado), sem divergência.
"""
import json
import glob
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
DIR = BASE / "repertorio-2028" / "setembro"

FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json", encoding="utf-8"))

# (titulo, autor) exatos como estão no repo. Ordem: opção 1, 2, 3.
PLANO = {
    "2028-09-03": {
        "entrada": [
            ("Servir É Reinar", "Gen Verde"),
            ("Reunidos Aqui", "Católica Jovem"),
            ("O Povo de Deus", "Pe. Zezinho"),
        ],
        "oferendas": [
            ("Tudo é Teu, Senhor", "Fr. Luiz Turra"),
            ("De Mãos Estendidas", "Coral Palestrina"),
            ("Minha Oferta", "Elisabete do Prado"),
        ],
        "comunhao": [
            ("Bem-Aventurados os que têm um coração de pobre", "Frei Joel Postma"),
            ("Eu Não Sou Digno", "Pe. Zezinho"),
            ("Vinde a Mim", "Grupo Chamas"),
        ],
        "pos-comunhao": [
            ("Oração de São Francisco", "Pe. Irala"),
            ("Em Tudo Dai Graças", "Ministério Santo Sopro"),
            ("Te Amarei, Senhor", "Pe. Zezinho"),
        ],
        "final": [
            ("Sal da Terra", "Pe. Zezinho"),
            ("Um Novo Caminho", "Adair Bertoni"),
            ("Hoje É Tempo de Louvar a Deus", "Mons. Jonas Abib"),
        ],
    },
    "2028-09-10": {
        "entrada": [
            ("Vem e Segue-me", "Gen Rosso"),
            ("Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
            ("A Barca (Pescador de Homens)", "Cesáreo Gabarain"),
        ],
        "oferendas": [
            ("Tomai, Senhor", "Maria do Rosário"),
            ("Toma, Senhor, Minha Vida", "Glaucio Luiz e Marcia Valéria"),
            ("Tomaste nos Ombros a Cruz", "Dom André Martins (Abadia da Ressurreição)"),
        ],
        "comunhao": [
            ("Quem Come a Minha Carne e Bebe o Meu Sangue", "Frei Wanderson Luiz Freitas, O. Carm."),
            ("Se o Grão de Trigo Não Morrer", "Pe. José Weber"),
            ("Eu Sou o Pão da Vida", "Agnus Dei"),
        ],
        "pos-comunhao": [
            ("Quem Perde Sua Vida a Encontrará", "Adriana Arydes"),
            ("Santa Cruz", "Irmã Kelly Patrícia"),
            ("Em Teu Altar", "Walmir Alencar / Rodrigo Pires"),
        ],
        "final": [
            ("Nossa Glória é a Cruz", "Pe. José Weber"),
            ("Ide, Anunciai", "Eliana Ribeiro"),
            ("Quando Jesus Passar", "Pe. Zezinho"),
        ],
    },
    "2028-09-17": {
        "entrada": [
            ("Volta, meu povo, ao teu Senhor", "Pe. José Weber"),
            ("Convertei-vos e Crede no Evangelho", "Fr. Luiz Turra"),
            ("O Senhor É Minha Luz", "Pe. Jocy Rodrigues"),
        ],
        "oferendas": [
            ("Um Coração para Amar", "Pe. Zezinho"),
            ("Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
            ("Purifica-me, Senhor", "Pe. João Carlos"),
        ],
        "comunhao": [
            ("Deus É Rico em Misericórdia", "Frei Telles Ramon / Adenor Leonardo Terra"),
            ("Vinde a Mim Todos Vós", "Marcus Vinícius Lima"),
            ("Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
        ],
        "pos-comunhao": [
            ("Misericórdia, ó Senhor, pois pecamos", "Salmodiai ao nosso Deus"),
            ("Perdão, Senhor", "Pe. Zezinho"),
            ("Criai em Mim um Coração que Seja Puro", "Carlos Tocco e Paulinho de Jesus (Canção Nova)"),
        ],
        "final": [
            ("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
            ("Ide por Todo o Mundo", "Renato Caron"),
            ("Senhor Fazei de Mim (Um Instrumento de Tua Paz)", "Marcelo Falcão"),
        ],
    },
    "2028-09-24": {
        "entrada": [
            ("Tua Palavra", "Pe. Zezinho, SCJ"),
            ("Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib"),
            ("Alegres Vamos à Casa do Pai", "Irmã Míria T. Kolling"),
        ],
        "oferendas": [
            ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
            ("Pão e Vinho Apresentamos com Louvor", "Pe. José Weber"),
            ("É Dom de Amor", "João de Araújo (letra) / Ir. Míria T. Kolling (música)"),
        ],
        "comunhao": [
            ("Eu Sou o Pão que Vem do Céu", "Pe. José Cândido da Silva"),
            ("Pão da Vida", "Eliana Ribeiro"),
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
        ],
        "pos-comunhao": [
            ("Obrigado, Senhor", "Martin Valverde"),
            ("Graças, Pai", "Pe. Fábio de Melo"),
            ("Bendize, Ó Minha Alma, ao Senhor", "Cantando a Santa Missa"),
        ],
        "final": [
            ("É Missão de Todos Nós", "Zé Vicente"),
            ("Vem, Vem Louvar", "Arlene Hosea / Karter / Pe. Joãozinho, scj"),
            ("Envia, Senhor, Operários para a Messe", "Músicas Católicas"),
        ],
    },
}

# Leituras do 24º Domingo do Tempo Comum, Ano C — transcritas do roteiro de
# 11/09/2022 (ver docstring). Aspas aninhadas seguem o padrão da API v2
# (discurso principal entre aspas duplas, falas internas entre aspas simples).
LEITURAS_24OT = {
    "primeira_leitura": {
        "referencia": "Ex 32,7-11.13-14",
        "titulo": "Leitura do Livro do Êxodo",
        "texto": "Naqueles dias, 7o Senhor falou a Moisés: “Vai, desce, pois corrompeu-se o teu povo, que tiraste da terra do Egito. 8Bem depressa desviaram-se do caminho que lhes prescrevi. Fizeram para si um bezerro de metal fundido, inclinaram-se em adoração diante dele e ofereceram-lhe sacrifícios, dizendo: ‘Estes são os teus deuses, Israel, que te fizeram sair do Egito!’” 9E o Senhor disse ainda a Moisés: “Vejo que este é um povo de cabeça dura. 10Deixa que minha cólera se inflame contra eles e que eu os extermine. Mas de ti farei uma grande nação”. 11Moisés, porém, suplicava ao Senhor seu Deus, dizendo: “Por que, ó Senhor, se inflama a tua cólera contra o teu povo, que fizeste sair do Egito com grande poder e mão forte? 13Lembra-te de teus servos Abraão, Isaac e Israel, com os quais te comprometeste, por juramento, dizendo: ‘Tornarei os vossos descendentes tão numerosos como as estrelas do céu; e toda esta terra de que vos falei, eu a darei aos vossos descendentes como herança para sempre’”. 14E o Senhor desistiu do mal que havia ameaçado fazer ao seu povo.",
    },
    "salmo": {
        "referencia": "Sl 50(51)",
        "refrao": "Vou agora, levantar-me, volto à casa do meu pai.",
        "texto": "– Tende piedade, ó meu Deus, misericórdia! Na imensidão de vosso amor, purificai-me! Lavai-me todo inteiro do pecado, e apagai completamente a minha culpa!\n– Criai em mim um coração que seja puro, dai-me de novo um espírito decidido. Ó Senhor, não me afasteis de vossa face, nem retireis de mim o vosso Santo Espírito!\n– Abri meus lábios, ó Senhor, para cantar, e minha boca anunciará vosso louvor! Meu sacrifício é minha alma penitente, não desprezeis um coração arrependido!",
    },
    "segunda_leitura": {
        "referencia": "1Tm 1,12-17",
        "titulo": "Leitura da Primeira Carta de São Paulo a Timóteo",
        "texto": "Caríssimo: 12Agradeço àquele que me deu força, Cristo Jesus, nosso Senhor, pela confiança que teve em mim ao designar-me para o seu serviço, 13a mim, que antes blasfemava, perseguia e insultava. Mas encontrei misericórdia, porque agia com a ignorância de quem não tem fé. 14Transbordou a graça de nosso Senhor com a fé e o amor que há em Cristo Jesus. 15Segura e digna de ser acolhida por todos é esta palavra: Cristo veio ao mundo para salvar os pecadores. E eu sou o primeiro deles! 16Por isso encontrei misericórdia, para que em mim, como primeiro, Cristo Jesus demonstrasse toda a grandeza de seu coração; ele fez de mim um modelo de todos os que crerem nele para alcançar a vida eterna. 17Ao Rei dos séculos, ao único Deus, imortal e invisível, honra e glória pelos séculos dos séculos. Amém!",
    },
    "evangelho": {
        "referencia": "Lc 15,1-32 ou 1-10",
        "titulo": "Proclamação do Evangelho de Jesus Cristo segundo Lucas",
        "texto": "Naquele tempo, 1os publicanos e pecadores aproximavam-se de Jesus para o escutar. 2Os fariseus, porém, e os mestres da Lei criticavam Jesus: “Este homem acolhe os pecadores e faz refeição com eles”. 3Então Jesus contou-lhes esta parábola: 4“Se um de vós tem cem ovelhas e perde uma, não deixa as noventa e nove no deserto, e vai atrás daquela que se perdeu, até encontrá-la? 5Quando a encontra, coloca-a nos ombros com alegria, 6e, chegando a casa, reúne os amigos e vizinhos, e diz: ‘Alegrai-vos comigo! Encontrei a minha ovelha que estava perdida!’ 7Eu vos digo: Assim haverá no céu mais alegria por um só pecador que se converte, do que por noventa e nove justos que não precisam de conversão. 8E se uma mulher tem dez moedas de prata e perde uma, não acende uma lâmpada, varre a casa e a procura cuidadosamente, até encontrá-la? 9Quando a encontra, reúne as amigas e vizinhas, e diz: ‘Alegrai-vos comigo! Encontrei a moeda que tinha perdido!’ 10Por isso, eu vos digo, haverá alegria entre os anjos de Deus por um só pecador que se converte”. 11E Jesus continuou: “Um homem tinha dois filhos. 12O filho mais novo disse ao pai: ‘Pai, dá-me a parte da herança que me cabe’. E o pai dividiu os bens entre eles. 13Poucos dias depois, o filho mais novo juntou o que era seu e partiu para um lugar distante. E ali esbanjou tudo numa vida desenfreada. 14Quando tinha gasto tudo o que possuía, houve uma grande fome naquela região, e ele começou a passar necessidade. 15Então foi pedir trabalho a um homem do lugar, que o mandou para seu campo cuidar dos porcos. 16O rapaz queria matar a fome com a comida que os porcos comiam, mas nem isto lhe davam. 17Então caiu em si e disse: ‘Quantos empregados do meu pai têm pão com fartura, e eu aqui, morrendo de fome. 18Vou-me embora, vou voltar para meu pai e dizer-lhe: Pai, pequei contra Deus e contra ti; 19já não mereço ser chamado teu filho. Trata-me como a um dos teus empregados’. 20Então ele partiu e voltou para seu pai. Quando ainda estava longe, seu pai o avistou e sentiu compaixão. Correu-lhe ao encontro, abraçou-o, e cobriu-o de beijos. 21O filho, então, lhe disse: ‘Pai, pequei contra Deus e contra ti. Já não mereço ser chamado teu filho’. 22Mas o pai disse aos empregados: ‘Trazei depressa a melhor túnica para vestir meu filho. E colocai um anel no seu dedo e sandálias nos pés. 23Trazei um novilho gordo e matai-o. Vamos fazer um banquete. 24Porque este meu filho estava morto e tornou a viver; estava perdido e foi encontrado’. E começaram a festa. 25O filho mais velho estava no campo. Ao voltar, já perto de casa, ouviu a música e barulho de dança. 26Então chamou um dos criados e perguntou o que estava acontecendo. 27O criado respondeu: ‘É teu irmão que voltou. Teu pai matou um novilho gordo, porque o recuperou com saúde’. 28Mas ele ficou com raiva e não queria entrar. O pai, saindo, insistia com ele. 29Ele, porém, respondeu ao pai: ‘Eu trabalho para ti há tantos anos, jamais desobedeci a qualquer ordem tua. E tu nunca me deste um cabrito para eu festejar com meus amigos. 30Quando chegou esse teu filho, que esbanjou teus bens com prostitutas, matas para ele um novilho cevado’. 31Então o pai lhe disse: ‘Filho, tu estás sempre comigo, e tudo o que é meu é teu. 32Mas era preciso festejar e alegrar-nos, porque este teu irmão estava morto e tornou a viver; estava perdido e foi encontrado’”.",
    },
}

# (data 2028, arquivo da API 2025 equivalente, título, cor)
MISSAS = [
    ("2028-09-03", "api-2025-08-31.json", "22º Domingo do Tempo Comum", "verde"),
    ("2028-09-10", "api-2025-09-07.json", "23º Domingo do Tempo Comum", "verde"),
    ("2028-09-17", None, "24º Domingo do Tempo Comum", "verde"),
    ("2028-09-24", "api-2025-09-21.json", "25º Domingo do Tempo Comum", "verde"),
]


def catalogo():
    """(titulo, autor) -> objeto de música. Variante divergente: a com mais
    ocorrências no repo (desempate: arquivo mais recente)."""
    ocorrencias = {}
    for f in sorted(glob.glob(str(BASE / "repertorio-2027" / "*" / "*.json"))) + sorted(
        glob.glob(str(BASE / "repertorio-dezembro" / "*.json"))
    ):
        name = Path(f).name
        if name.startswith("_") or name.startswith("api-") or name.startswith("catalogo"):
            continue
        j = json.load(open(f, encoding="utf-8"))
        if isinstance(j, list) or "musicas" not in j:
            continue
        for m in j["musicas"]:
            ocorrencias.setdefault((m["titulo"], m["autor"]), []).append((f, m))
    out = {}
    divergentes = {}
    for k, occ in ocorrencias.items():
        grupos = {}
        for f, m in occ:
            grupos.setdefault(m["conteudo"], []).append((f, m))
        if len(grupos) > 1:
            divergentes[k] = {len(v[0][1]["conteudo"]): [x[0].split("/")[-1] for x in v] for v in grupos.values()}
        # mais ocorrências; desempate: último arquivo (ordem alfabética = cronológica)
        melhor = max(grupos.values(), key=lambda v: (len(v), v[-1][0]))
        out[k] = melhor[0][1]
    return out, divergentes


def leituras_de_api(api_path):
    a = json.load(open(api_path, encoding="utf-8"))
    L = a["leituras"]
    lc = {
        "primeira_leitura": L["primeiraLeitura"][0],
        "salmo": L["salmo"][0],
        "segunda_leitura": L["segundaLeitura"][0],
        "evangelho": dict(L["evangelho"][0]),
    }
    # a API v2 às vezes traz ✠ no título do evangelho; os JSONs do repo não usam
    lc["evangelho"]["titulo"] = " ".join(
        lc["evangelho"]["titulo"].replace("✠", "").replace("✝", "").split()
    )
    resumo = (
        f"1ª Leitura: {lc['primeira_leitura']['referencia']} · "
        f"Salmo: {lc['salmo']['referencia']} — refrão: {lc['salmo']['refrao']} · "
        f"2ª Leitura: {lc['segunda_leitura']['referencia']} · "
        f"Evangelho: {lc['evangelho']['referencia']}"
    )
    return lc, resumo


def main():
    cat, divergentes = catalogo()
    print("divergentes no repo (chave -> {len: arquivos}):")
    for k, v in sorted(divergentes.items()):
        print("  ", k, v)
    for data, api_file, titulo, cor in MISSAS:
        if api_file:
            lc, resumo = leituras_de_api(DIR / api_file)
        else:
            lc = LEITURAS_24OT
            resumo = (
                "1ª Leitura: Ex 32,7-11.13-14 · "
                "Salmo: Sl 50(51) — refrão: Vou agora, levantar-me, volto à casa do meu pai. · "
                "2ª Leitura: 1Tm 1,12-17 · Evangelho: Lc 15,1-32 ou 1-10"
            )
        plano = PLANO[data]
        musicas = []
        # ordem litúrgica (a mesma de gen_sql_setembro.py)
        for momento in ["entrada", "ato-penitencial", "gloria", "oferendas",
                        "santo", "cordeiro", "comunhao", "pos-comunhao", "final"]:
            if momento in FIXOS:
                musicas.append(dict(FIXOS[momento]))
            else:
                for chave in plano[momento]:
                    if chave not in cat:
                        raise SystemExit(f"AUSENTE no repo: {chave}")
                    m = dict(cat[chave])
                    m["momento"] = momento
                    musicas.append(m)
        j = {
            "data": data,
            "titulo": titulo,
            "cor": cor,
            "horario": "19:00",
            "leituras": resumo,
            "leituras_completas": lc,
            "musicas": musicas,
        }
        out = DIR / f"{data}.json"
        out.write_text(json.dumps(j, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        c = Counter(m["momento"] for m in musicas)
        print(f"OK {out.name}: {len(musicas)} músicas {dict(c)}")
        print("   sem youtube:", [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")])
        print("   sem fonte_url:", [m["titulo"] for m in musicas if not m.get("fonte_url")])


if __name__ == "__main__":
    main()
