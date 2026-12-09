# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de setembro/2029 (22º a 26º Domingo do Tempo
Comum, ano A, verde, com Glória) a partir das músicas já
verificadas de dezembro/2026 e 2027, lidas direto dos SQLs de importação
anteriores (função catalogo_sql) — sem depender de /tmp/catalogo.json.

Leituras: a API de liturgia (liturgia.up.railway.app) só tem dados até
31/12/2027, então NÃO há resposta para 2029. As leituras foram buscadas na
API para os domingos equivalentes do ano A em 2026 (mesmo domingo, mesmo
ciclo — o lecianário repete a cada 3 anos):
  2029-09-02 (22º TC) <- 2026-08-30 | 2029-09-09 (23º TC) <- 2026-09-06
  2029-09-16 (24º TC) <- 2026-09-13 | 2029-09-23 (25º TC) <- 2026-09-20
  2029-09-30 (26º TC) <- 2026-09-27
Arquivos brutos da API salvos como api-equiv-2029-09-DD.json nesta pasta.
Referências conferidas também em fontes independentes (Custódia Franciscana
ofmscj, Arquidiocese de Uberaba, Diocese de Blumenau).
Título/cor/Glória conferidos em js/liturgy.js (diaLiturgico, ciclo A).

Reuso de músicas: para cada (titulo, autor) usa-se a variante cuja id é a
primeira encontrada nos SQLs anteriores (dezembro/2026 primeiro, depois
2027 em ordem cronológica) — igual ao lookup de gen_sql_setembro.py — de
modo que o conteúdo do JSON é byte-idêntico ao já cadastrado. Todas as
músicas deste mês são reuso; nenhuma música nova foi criada.
"""
import json
import re
import uuid
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parent.parent  # workspace/ministerio-sagrada-familia

# Catálogo próprio, lido direto dos SQLs de importação anteriores
# (dezembro/2026 e 2027) — NÃO usa /tmp/catalogo.json, que está sendo
# reescrito por outros agentes e já inclui meses-irmãos de 2029.
QS = r"'((?:[^']|'')*)'"
RE_MUSICA_FULL = re.compile(
    r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url(?:, origem)?\) values \('([0-9a-f-]{36})', "
    + ", ".join([QS] * 7)
    + r"(?:, "
    + QS
    + r")?"
)


def _unq(s):
    return s.replace("''", "'")


def catalogo_sql():
    """(titulo, autor) -> primeira ocorrência {id, tom, conteudo, youtube,
    fonte, fonte_url, arquivo}. Ordem: dezembro/2026 primeiro, depois 2027
    em ordem cronológica — igual ao lookup de gen_sql_setembro.py."""
    out = {}
    arquivos = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql"))
    arquivos += sorted((BASE / "supabase").glob("import-2027-*.sql"))
    for path in arquivos:
        sql = path.read_text(encoding="utf-8")
        for m in RE_MUSICA_FULL.finditer(sql):
            mid = m.group(1)
            titulo, autor, tom, conteudo, yt, fonte, fonte_url = (
                _unq(g) for g in m.groups()[1:8]
            )
            out.setdefault(
                (titulo, autor),
                {
                    "id": mid,
                    "tom": tom,
                    "conteudo": conteudo,
                    "youtube": yt,
                    "fonte": fonte,
                    "fonte_url": fonte_url,
                    "arquivo": path.name,
                },
            )
    return out


CATALOGO = catalogo_sql()
PRIMEIRO_ID = {k: v["id"] for k, v in CATALOGO.items()}


def musica(titulo, autor):
    """Objeto de música pronto para o JSON, variante canônica (primeira
    ocorrência nos SQLs anteriores — conteúdo byte-idêntico ao cadastrado)."""
    e = CATALOGO.get((titulo, autor))
    assert e, f"não está nos SQLs anteriores: {titulo} || {autor}"
    return {
        "titulo": titulo,
        "autor": autor,
        "tom": e["tom"],
        "youtube": e.get("youtube") or "",
        "fonte": e.get("fonte") or "",
        "fonte_url": e.get("fonte_url") or "",
        "conteudo": e["conteudo"],
    }


FIXOS = {
    "ato-penitencial": ("Senhor, Tende Piedade de Nós", "Irmã Míria T. Kolling"),
    "gloria": ("Glória a Deus nas Alturas", "Pe. Lindomar Lopes Silva"),
    "santo": ("Santo, Senhor, Deus do Universo", "José Acácio Santana"),
    "cordeiro": ("Cordeiro de Deus", "Marcelo Oliveira — letra: Missal Romano"),
}

# (momento, titulo, autor) — 3 opções por momento variável.
SELECAO = {
    "2029-09-02": [
        ("entrada", "Tu És o Messias", "Pe. José Weber"),
        ("entrada", "Vem e Segue-me", "Gen Rosso"),
        ("entrada", "Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
        ("oferendas", "Tomaste nos Ombros a Cruz", "Dom André Martins (Abadia da Ressurreição)"),
        ("oferendas", "Toma, Senhor, Minha Vida", "Glaucio Luiz e Marcia Valéria"),
        ("oferendas", "De Mãos Estendidas", "Coral Palestrina"),
        ("comunhao", "Se o Grão de Trigo Não Morrer", "Pe. José Weber"),
        ("comunhao", "Eu Sou a Videira", "Marcelo Oliveira"),
        ("comunhao", "Pão da Vida", "Eliana Ribeiro"),
        ("pos-comunhao", "Quem Perde Sua Vida a Encontrará", "Adriana Arydes"),
        ("pos-comunhao", "Santa Cruz", "Irmã Kelly Patrícia"),
        ("pos-comunhao", "Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
        ("final", "Nossa Glória é a Cruz", "Pe. José Weber"),
        ("final", "Ide, Anunciai", "Eliana Ribeiro"),
        ("final", "Sal da Terra", "Pe. Zezinho"),
    ],
    "2029-09-09": [
        ("entrada", "Reunidos Aqui", "Católica Jovem"),
        ("entrada", "Amai-vos", "Marcos Pavan"),
        ("entrada", "Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib"),
        ("oferendas", "Um Coração para Amar", "Pe. Zezinho"),
        ("oferendas", "Oferta de Amor", "Willen Soares"),
        ("oferendas", "Minha Oferta", "Elisabete do Prado"),
        ("comunhao", "É Bom Estarmos Juntos", "Ir. Míria T. Kolling"),
        ("comunhao", "Como o Pai Me Amou", "José Miguel Cubeles"),
        ("comunhao", "Quem Come a Minha Carne", "Cristiane e Marcos da Matta"),
        ("pos-comunhao", "Amar como Jesus Amou", "Pe. Zezinho"),
        ("pos-comunhao", "Um Só Corpo", "Comunidade Católica Shalom"),
        ("pos-comunhao", "Te Amarei, Senhor", "Pe. Zezinho"),
        ("final", "Um Novo Caminho", "Adair Bertoni"),
        ("final", "Envia-me, Senhor", "Juventude Missionária"),
        ("final", "Ide por Todo o Mundo", "Renato Caron"),
    ],
    "2029-09-16": [
        ("entrada", "Convertei-vos, Voltai a Mim!", "Pe. Ney Brasil Pereira"),
        ("entrada", "Volta, meu povo, ao teu Senhor", "Pe. José Weber"),
        ("entrada", "Senhor, vem salvar teu povo", "Pe. José Weber"),
        ("oferendas", "Purifica-me, Senhor", "Pe. João Carlos"),
        ("oferendas", "Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
        ("oferendas", "De Mãos Estendidas", "Coral Palestrina"),
        ("comunhao", "Deus É Rico em Misericórdia", "Frei Telles Ramon / Adenor Leonardo Terra"),
        ("comunhao", "Provai e vede quão suave é o Senhor", "Flávio Cardoso Matias"),
        ("comunhao", "Eu Não Sou Digno", "Pe. Zezinho"),
        ("pos-comunhao", "Salmo 102 (103) – O Senhor É Indulgente e Favorável", "Marcela Buback"),
        ("pos-comunhao", "Perdoa-me", "Comunidade Católica Shalom"),
        ("pos-comunhao", "Misericórdia, ó Senhor, pois pecamos", "Salmodiai ao nosso Deus"),
        ("final", "Senhor Fazei de Mim (Um Instrumento de Tua Paz)", "Marcelo Falcão"),
        ("final", "Oração de São Francisco", "Pe. Casimiro Irala, sj"),
        ("final", "Ide, Anunciai", "Eliana Ribeiro"),
    ],
    "2029-09-23": [
        ("entrada", "Servir É Reinar", "Gen Verde"),
        ("entrada", "A Barca (Pescador de Homens)", "Cesáreo Gabarain"),
        ("entrada", "Tua Palavra", "Pe. Zezinho, SCJ"),
        ("oferendas", "Muitos Grãos de Trigo", "José Acácio Santana"),
        ("oferendas", "As Sementes que Me Deste", "José Acácio Santana"),
        ("oferendas", "Nossa Oferta", "Comunidade Católica Shalom"),
        ("comunhao", "Vinde a Mim Todos Vós", "Marcus Vinícius Lima"),
        ("comunhao", "Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
        ("comunhao", "Pão da Vida", "Eliana Ribeiro"),
        ("pos-comunhao", "Em Teu Altar", "Walmir Alencar / Rodrigo Pires"),
        ("pos-comunhao", "Te Amarei, Senhor", "Pe. Zezinho"),
        ("pos-comunhao", "Bendize, Ó Minha Alma, ao Senhor", "Cantando a Santa Missa"),
        ("final", "Ide, Anunciai", "Eliana Ribeiro"),
        ("final", "Sal da Terra", "Pe. Zezinho"),
        ("final", "Um Novo Caminho", "Adair Bertoni"),
    ],
    "2029-09-30": [
        ("entrada", "Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
        ("entrada", "Fala, Senhor, que Teu Servo Escuta", "Reinaldo Cordeiro"),
        ("entrada", "Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
        ("oferendas", "Minha Vida Tem Sentido", "Pe. Zezinho, SCJ"),
        ("oferendas", "Sabes, Senhor", "Caminho de Fé"),
        ("oferendas", "Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
        ("comunhao", "Quem Faz a Vontade de Deus", "Pe. Jocy Rodrigues"),
        ("comunhao", "Eu Sou o Pão Vivo Descido do Céu", "Carlos Silva"),
        ("comunhao", "Eu Sou o Pão que Vem do Céu", "Pe. José Cândido da Silva"),
        ("pos-comunhao", "Te louvo, Senhor", "João Pedro Limeira"),
        ("pos-comunhao", "Bem-aventurados", "Ocimar de Paula"),
        ("pos-comunhao", "Em Tudo Dai Graças", "Ministério Santo Sopro"),
        ("final", "Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ("final", "Ide por Todo o Mundo", "Renato Caron"),
        ("final", "Envia-me, Senhor", "Juventude Missionária"),
    ],
}

TITULOS = {
    "2029-09-02": "22º Domingo do Tempo Comum",
    "2029-09-09": "23º Domingo do Tempo Comum",
    "2029-09-16": "24º Domingo do Tempo Comum",
    "2029-09-23": "25º Domingo do Tempo Comum",
    "2029-09-30": "26º Domingo do Tempo Comum",
}

# Ordem dos momentos no JSON (mesma de dezembro/2026 e março/2027).
ORDEM = ["entrada", "ato-penitencial", "gloria", "santo", "cordeiro",
         "oferendas", "comunhao", "pos-comunhao", "final"]


def leituras_de(data):
    api = json.load(open(HERE / f"api-equiv-{data}.json", encoding="utf-8"))
    L = api["leituras"]
    p1 = L["primeiraLeitura"][0]
    salmo = L["salmo"][0]
    p2 = L["segundaLeitura"][0]
    ev = L["evangelho"][0]
    resumo = (
        f"1ª Leitura: {p1['referencia']} · Salmo: {salmo['referencia']} — refrão: "
        f"{salmo['refrao']} · 2ª Leitura: {p2['referencia']} · Evangelho: {ev['referencia']}"
    )
    completas = {
        "primeira_leitura": {"referencia": p1["referencia"], "titulo": p1["titulo"], "texto": p1["texto"]},
        "salmo": {"referencia": salmo["referencia"], "refrao": salmo["refrao"], "texto": salmo["texto"]},
        "segunda_leitura": {"referencia": p2["referencia"], "titulo": p2["titulo"], "texto": p2["texto"]},
        "evangelho": {"referencia": ev["referencia"], "titulo": ev["titulo"], "texto": ev["texto"]},
    }
    return resumo, completas


def montar(data):
    resumo, completas = leituras_de(data)
    musicas = []
    for momento, titulo, autor in SELECAO[data]:
        m = musica(titulo, autor)
        m = {"momento": momento, **m}
        musicas.append(m)
    # Fixos entram nas posições do modelo (após as entradas).
    fixos = []
    for momento in ["ato-penitencial", "gloria", "santo", "cordeiro"]:
        titulo, autor = FIXOS[momento]
        m = musica(titulo, autor)
        fixos.append({"momento": momento, **m})
    todas = musicas + fixos
    todas.sort(key=lambda m: ORDEM.index(m["momento"]))
    # Estabilidade: dentro do mesmo momento, manter a ordem da seleção.
    todas.sort(key=lambda m: ORDEM.index(m["momento"]))
    doc = {
        "data": data,
        "titulo": TITULOS[data],
        "cor": "verde",
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": todas,
    }
    # Checagem: 19 músicas, sem repetição na missa, 3 por variável / 1 por fixo.
    from collections import Counter
    c = Counter(m["momento"] for m in todas)
    assert len(todas) == 19, (data, len(todas))
    assert c == {"entrada": 3, "ato-penitencial": 1, "gloria": 1, "santo": 1,
                 "cordeiro": 1, "oferendas": 3, "comunhao": 3,
                 "pos-comunhao": 3, "final": 3}, (data, dict(c))
    titulos = [(m["titulo"], m["autor"]) for m in todas]
    assert len(set(titulos)) == len(titulos), f"repetida em {data}"
    out = HERE / f"{data}.json"
    out.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    sem_yt = [m["titulo"] for m in todas if not m.get("youtube")]
    print(f"OK {out.name}: 19 músicas, sem YouTube: {sem_yt}")


if __name__ == "__main__":
    for data in TITULOS:
        montar(data)
