# -*- coding: utf-8 -*-
"""Monta os JSONs e os SQLs do repertório de MARÇO/2029 (Quaresma, ciclo A).

Uso: python3 build_marco.py   (gera os 4 JSONs e os 4 SQLs)

Leituras
--------
A API https://liturgia.up.railway.app/v2/ só cobre 2026-2027: para 2029 ela
devolve {"erro": "Não encontramos nenhuma liturgia para esta data"}. Por
isso as leituras vêm dos domingos equivalentes do ciclo A em 2026
(08, 15, 22 e 29/03/2026), salvos em api-ciclo-a-2026-03-*.json, e foram
conferidas data a data para 2029 no espelho da CNBB
https://www.nsraperpetuosocorro.com.br/liturgia?date=2029-03-DD
(título, cor e referências batem; ver liturgia-2029-03-25.html).
- 04/03 = 3º Domingo da Quaresma (roxo): Ex 17,3-7 · Sl 94(95) · Rm 5,1-2.5-8 · Jo 4,5-42
- 11/03 = 4º Domingo da Quaresma / Laetare (rosa): 1Sm 16,1.6-7.10-13 · Sl 22(23) · Ef 5,8-14 · Jo 9,1-41
- 18/03 = 5º Domingo da Quaresma (roxo): Ez 37,12-14 · Sl 129(130) · Rm 8,8-11 · Jo 11,1-45
- 25/03 = Domingo de Ramos da Paixão do Senhor (vermelho): Is 50,4-7 · Sl 21 · Fl 2,6-11 ·
  Paixão Mt 26,14–27,66 (forma longa) + Procissão Mt 21,1-11.
A Paixão não está na API (o evangelho da API para Ramos é o da procissão);
o texto integral vem da página de 25/03/2029 acima (liturgia-2029-03-25.html),
extraído para paixao-mt-2029-03-25.txt no estilo contínuo da API (números de
versículo em linha, aspas curvas). Correções feitas na transcrição da fonte:
retirada a aspa solteira sem par em Mt 26,74 ("que não conhecia esse homem!"")
e retirada a aclamação final "Palavra da Salvação" (nenhum evangelho de 2027
a traz no texto). O título da 1ª leitura de 11/03 foi grafado como na CNBB
("Leitura do Primeiro Livro de Samuel"); a API traz "primeiro" minúsculo.

Músicas
-------
3 opções por momento variável (entrada, oferendas, comunhão, pós-comunhão,
final) e 1 por fixo (ato-penitencial, santo, cordeiro). NÃO há Glória: é
Quaresma (inclusive Laetare) e Domingo de Ramos. Todas as músicas foram
reutilizadas do acervo já verificado de 2027 (fevereiro/março/maio), copiadas
verbatim do JSON-fonte e com o ID do SQL de 2026/2027 quando o conteúdo é
byte-idêntico. Nenhuma música nova foi criada. Nenhuma música se repete
dentro do mês (exceto os fixos). Casos de atenção (ver relatório):
- "Vem, Vem, Vem, Espírito Santo" (Lara Gaya): usada a versão de maio/2027
  (1018 caracteres, conferida contra o Cifra Club), nunca a de março/2027
  (621 caracteres, simplificada).
- "Convertei-vos e crede no Evangelho" existe em 3 versões diferentes no
  acervo (CNBB, Fr. Luiz Turra, Pe. José Weber); aqui só entra a da CNBB.
- "Ide por Todo o Mundo" (Músicas Católicas, 03/07) tem o mesmo conteúdo
  (1647 caracteres) da versão atribuída a Renato Caron (03/28 em diante);
  mantido o registro de 03/07 (id 73a7066b).
- "Eis o tempo de conversão" tem o mesmo conteúdo (1714 caracteres) com
  título em caixa diferente e 2 ids (02/14: 3ebfeffd; 03/07: 0d2a7852);
  usado o de 02/14 (primeira ocorrência).
- "Este Sacrifício de Louvor": a versão de 03/07 (Pe. Ney Brasil Pereira,
  793 caracteres, com YouTube) difere da de 02/21 (Pe. Ney Brasil,
  1123 caracteres, sem YouTube); usada a de 03/07.
- "Eu Vim Para Que Todos Tenham Vida": a versão de Ramos 03/21 (3776
  caracteres) difere da de 01/17 (2258 caracteres); usada a de 03/21.
- "Minha Oferta": a versão de 03/14 (1477 caracteres) difere da de 01/31
  (1479 caracteres) por 2 caracteres; usada a de 03/14.
- "Oração de São Francisco": a versão de 03/07 e 03/21 (1029 caracteres)
  difere da de 01/31 (1186 caracteres); usada a de 03/07=03/21.
- "À Senhora Aparecida": a versão de 03/07 (3101 caracteres) difere da
  de 01/17 (3020 caracteres); usada a de 03/07.

IDs (mesmo esquema dos SQLs de 2027, cf. gen_sql_marco.py):
- missa:  uuid5(DNS, 'missa:<data>')
- item:   uuid5(DNS, 'item:<data>:<momento>:<n>')  (n = nº da opção, 1-based)
- musica: id já existente no repo (dezembro/2026 ou 2027) quando o conteúdo
  é byte-idêntico; música nova usaria uuid5(DNS, 'musica:<titulo>|<autor>').
  O lookup usa SÓ dezembro/2026 e 2027 — nunca os SQLs de 2028/2029,
  que estão sendo escritos em paralelo.
SQL idempotente (on conflict do update), origem='web', sem a coluna
`oficial` (todas entram como opcionais), cor normalizada para o CHECK
(minúsculas no masculino: roxo/rosa/vermelho).
"""
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "repertorio-2027"))
from canonizar_ids import parse_values  # noqa: E402

BASE = Path(__file__).resolve().parent.parent
DIR = Path(__file__).resolve().parent  # repertorio-2029
MARCO = DIR / "marco"
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
ORDEM_MOMENTOS = [
    "entrada",
    "ato-penitencial",
    "gloria",
    "oferendas",
    "santo",
    "cordeiro",
    "comunhao",
    "pos-comunhao",
    "final",
]
NORM_COR = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def load(p):
    return json.load(open(p, encoding="utf-8"))


# ---------------------------------------------------------------- catálogo
def catalogo():
    """(titulo, autor) -> [registros do SQL] e conteúdo -> [registros].

    Só dezembro/2026 e 2027. Os SQLs de 2028 e 2029 estão sendo escritos
    em paralelo (os de 2028 nem existiam quando este trabalho começou e
    já mudaram durante ele) e NÃO entram aqui.
    """
    recs = []
    for path in sorted((BASE / "supabase").glob("import-*.sql")):
        if re.search(r"import-202[89]-", path.name):
            continue
        sql = path.read_text(encoding="utf-8")
        for m in re.finditer(
            r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, "
            r"youtube_url, fonte, fonte_url, origem\) values ",
            sql,
        ):
            vals, _ = parse_values(sql, m.end())
            recs.append(
                {
                    "id": vals[0],
                    "titulo": vals[1],
                    "autor": vals[2],
                    "tom": vals[3],
                    "conteudo": vals[4],
                    "youtube": vals[5] or "",
                    "fonte": vals[6],
                    "fonte_url": vals[7],
                    "arquivo": path.name,
                }
            )
    return recs


CAT = catalogo()


def resolver_id(m):
    """Devolve o registro do catálogo com o mesmo (titulo, autor) e o mesmo
    conteúdo byte-idêntico. Falha alto se não houver, para nada ser
    inventado. Título comparado sem diferenciar maiúsculas/minúsculas,
    porque o banco traz 'Convertei-vos e crede no Evangelho' e o JSON
    'Convertei-vos e Crede no Evangelho' para o mesmo registro."""
    cands = [
        r
        for r in CAT
        if r["autor"] == m["autor"]
        and r["titulo"].lower() == m["titulo"].lower()
        and r["conteudo"] == m["conteudo"]
    ]
    if not cands:
        raise SystemExit(
            f"SEM ID NO CATÁLOGO (conteúdo não bate com 2026/2027): "
            f"{m['titulo']!r} ({m['autor']}) len={len(m['conteudo'])}"
        )
    ids = []
    for r in cands:
        if r["id"] not in ids:
            ids.append(r["id"])
    if len(ids) > 1:
        # Mesmo conteúdo com 2+ ids: vale a primeira ocorrência (ordem
        # cronológica dos arquivos, dezembro/2026 primeiro), como em
        # canonizar_ids.py.
        print(
            f"  AVISO: conteúdo com 2+ ids, usando o da primeira ocorrência: "
            f"{m['titulo']!r} ({m['autor']}) -> {ids[0]} (outros: {ids[1:]})"
        )
    return [r for r in cands if r["id"] == ids[0]][0]


def song(src_rel, titulo, momento, autor=None):
    """Busca a música no JSON-fonte e devolve cópia verbatim (momento
    normalizado para hífen)."""
    src = load(BASE / src_rel)
    for m in src["musicas"]:
        if (
            m["titulo"] == titulo
            and m["momento"].replace("_", "-") == momento
            and (autor is None or m["autor"] == autor)
        ):
            out = dict(m)
            out["momento"] = momento
            return out
    raise SystemExit(f"{titulo!r} ({momento}) não achado em {src_rel}")


FIXOS_JSON = load(BASE / "repertorio-2027" / "marco" / "_fixos.json")


def fixo(momento):
    out = dict(FIXOS_JSON[momento])
    out["momento"] = momento
    return out


# ---------------------------------------------------------------- leituras
def norm_ref(ref):
    """Mq 5, 1-4a -> Mq 5,1-4a; 'Jo 4,5-42 (forma breve em colchetes)' -> 'Jo 4,5-42';
    'Jo 9,1-41 ou 1.6-9.13-17.34-38' -> 'Jo 9,1-41' (forma longa)."""
    ref = re.sub(r",\s+", ",", re.sub(r"\.\s+", ".", ref)).strip()
    ref = re.split(r"\s+\(| ou ", ref)[0].strip()
    return ref


def leituras(api_path, paixao_txt=None):
    api = load(api_path)
    L = api["leituras"]
    pl = L["primeiraLeitura"][0]
    sl = L["salmo"][0]
    sl2 = L["segundaLeitura"][0]
    ev = L["evangelho"][0]

    # A 1ª leitura de 08/03/2026 vem com o texto embutido no título
    # ("Leitura do Livro do Êxodo \xad– Naqueles dias, 3o povo...") e o
    # campo texto traz só "Palavra do Senhor.".
    titulo_pl = pl["titulo"].replace("\xad", "")
    texto_pl = pl["texto"].strip()
    if "– " in titulo_pl and texto_pl in ("Palavra do Senhor.", ""):
        titulo_pl, texto_pl = [p.strip() for p in titulo_pl.split("– ", 1)]
    # Grafia da CNBB (a API traz "primeiro" minúsculo).
    titulo_pl = titulo_pl.replace(
        "Leitura do primeiro livro de Samuel",
        "Leitura do Primeiro Livro de Samuel",
    )

    ref_salmo = sl["referencia"].split(",")[0]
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
            "texto": texto_pl,
        },
        "salmo": {
            "referencia": ref_salmo,
            "refrao": sl["refrao"],
            "texto": sl["texto"].strip(),
        },
        "segunda_leitura": {
            "referencia": norm_ref(sl2["referencia"]),
            "titulo": sl2["titulo"],
            "texto": sl2["texto"].strip(),
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": ev["titulo"].replace("\xa0", " ").replace("✠ ", "").strip(),
            "texto": ev["texto"].strip(),
        },
    }
    if paixao_txt is not None:
        resumo = resumo.replace(
            f"Evangelho: {norm_ref(ev['referencia'])}",
            "Evangelho (Paixão): Mt 26,14–27,66 · Procissão: Mt 21,1-11",
        )
        completas["evangelho"] = {
            "referencia": "Mt 26,14–27,66",
            "titulo": "Paixão de Nosso Senhor Jesus Cristo segundo Mateus",
            "texto": paixao_txt,
        }
    return resumo, completas


# ---------------------------------------------------------------- plano
# (momento, titulo, json-fonte, autor ou None)
FEV14 = "repertorio-2027/fevereiro/2027-02-14.json"
FEV21 = "repertorio-2027/fevereiro/2027-02-21.json"
FEV28 = "repertorio-2027/fevereiro/2027-02-28.json"
MAR07 = "repertorio-2027/marco/2027-03-07.json"
MAR14 = "repertorio-2027/marco/2027-03-14.json"
MAR21 = "repertorio-2027/marco/2027-03-21.json"
MAI16 = "repertorio-2027/maio/2027-05-16.json"

PLAN = {
    "2029-03-04": {
        "titulo": "3º Domingo da Quaresma",
        "cor": "roxa",
        "api": MARCO / "api-ciclo-a-2026-03-08.json",
        "sel": [
            ("entrada", "Convertei-vos e crede no Evangelho", FEV14, "CNBB"),
            ("entrada", "Eis o tempo de conversão", FEV14, None),
            ("entrada", "Volta, meu povo, ao teu Senhor", FEV28, None),
            ("oferendas", "Purifica-me, Senhor", FEV28, None),
            ("oferendas", "A Mesa Santa", FEV14, None),
            ("oferendas", "Aceita, ó Pai, a nossa oferta", FEV28, None),
            ("comunhao", "A Quem Iremos, Senhor?", FEV14, None),
            ("comunhao", "Eu sou o pão vivo descido do céu", FEV14, None),
            ("comunhao", "Vinde a mim", FEV28, "Ministério São João Paulo II"),
            ("pos-comunhao", "Perdão, Senhor", FEV14, None),
            ("pos-comunhao", "Misericórdia, ó Senhor, pois pecamos", FEV14, None),
            ("pos-comunhao", "Perdoa-me", FEV14, None),
            ("final", "Senhora das Dores", FEV28, None),
            ("final", "Bendita sejais, Senhora das Dores", FEV28, None),
            ("final", "Ó Mãe de bondade", FEV28, None),
        ],
    },
    "2029-03-11": {
        "titulo": "4º Domingo da Quaresma",
        "cor": "rosa",
        "api": MARCO / "api-ciclo-a-2026-03-15.json",
        "sel": [
            ("entrada", "Alegra-te, Jerusalém", MAR07, None),
            ("entrada", "O Senhor é minha luz e salvação", FEV21, None),
            ("entrada", "Senhor, Quem Entrará", MAR07, "Monsenhor Jonas Abib"),
            ("oferendas", "Este Sacrifício de Louvor", MAR07, "Pe. Ney Brasil Pereira"),
            ("oferendas", "Escuta, Senhor, a Voz do Povo Teu", MAR07, None),
            ("oferendas", "Nossos Dons Apresentamos", MAR07, None),
            ("comunhao", "Tu És a Luz, Senhor", MAR07, None),
            ("comunhao", "O Senhor é o meu pastor", FEV21, None),
            ("comunhao", "Salmo 22 — O Senhor é o Pastor que me Conduz", MAR07, None),
            ("pos-comunhao", "Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma", MAR07, None),
            ("pos-comunhao", "Louvarei a Deus", MAR07, None),
            ("pos-comunhao", "Crer em Ti", FEV21, None),
            ("final", "Peregrinos de Esperança (Hino Oficial do Jubileu 2025)", MAR07, None),
            ("final", "À Senhora Aparecida", MAR07, None),
            ("final", "Ide por Todo o Mundo", MAR07, "Músicas Católicas"),
        ],
    },
    "2029-03-18": {
        "titulo": "5º Domingo da Quaresma",
        "cor": "roxa",
        "api": MARCO / "api-ciclo-a-2026-03-22.json",
        "sel": [
            ("entrada", "Convertei-vos, Voltai a Mim!", MAR14, None),
            ("entrada", "Eis-me aqui, Senhor", FEV21, None),
            ("entrada", "A lei do Senhor é perfeita", FEV28, None),
            ("oferendas", "Toma, Senhor, Minha Vida", MAR14, None),
            ("oferendas", "Em Tuas Mãos", MAR14, None),
            ("oferendas", "Minha Oferta", MAR14, None),
            ("comunhao", "Se o Grão de Trigo Não Morrer", MAR14, None),
            ("comunhao", "Mesa da Partilha", MAR14, None),
            ("comunhao", "Eu Sou o Pão da Vida", MAR14, "Padre Cícero Roberto Vieira"),
            ("pos-comunhao", "Criai em Mim um Coração que Seja Puro", MAR14, None),
            ("pos-comunhao", "A Ti, Senhor, Elevo a Minha Alma (Salmo 25)", MAR14, None),
            ("pos-comunhao", "Sois, Senhor, para Mim, Alegria e Refúgio (Salmo 31)", MAR14, None),
            ("final", "Senhor Fazei de Mim (Um Instrumento de Tua Paz)", MAR14, None),
            ("final", "Vem, Vem, Vem, Espírito Santo", MAI16, None, "pos-comunhao"),
            ("final", "Santa Cruz", FEV28, None, "pos-comunhao"),
        ],
    },
    "2029-03-25": {
        "titulo": "Domingo de Ramos da Paixão do Senhor",
        "cor": "vermelha",
        "api": MARCO / "api-ciclo-a-2026-03-29.json",
        "sel": [
            ("entrada", "Hosana ao Filho de Davi", MAR21, None),
            ("entrada", "Aclamação para a Benção dos Ramos", MAR21, None),
            ("entrada", "Glória, Louvor, Honra a Ti (Hino a Cristo Rei)", MAR21, None),
            ("oferendas", "Volta o Teu Olhar, Senhor", MAR21, None),
            ("oferendas", "O Insulto Me Partiu o Coração", MAR21, None),
            ("oferendas", "Tomaste nos Ombros a Cruz", MAR21, None),
            ("comunhao", "Eu Vim Para Que Todos Tenham Vida", MAR21, None),
            ("comunhao", "Prova de Amor Maior Não Há", MAR21, None),
            ("comunhao", "Com Amor Eterno Eu Te Amei", MAR21, None),
            ("pos-comunhao", "Ó Pai, em Tuas Mãos Eu Entrego o Meu Espírito (Salmo 30)", MAR21, None),
            ("pos-comunhao", "Oração de São Francisco", MAR21, None),
            ("pos-comunhao", "O Senhor É Meu Pastor (Salmo 23)", MAR21, None),
            ("final", "Nossa Glória é a Cruz", MAR21, None),
            ("final", "Ó Morte, Estás Vencida", MAR21, None),
            ("final", "Cristo Vence", MAR21, None),
        ],
    },
}

# Ordem das músicas dentro do JSON (a mesma dos modelos de 2027).
ORDEM_JSON = [
    "entrada",
    "ato-penitencial",
    "santo",
    "cordeiro",
    "oferendas",
    "comunhao",
    "pos-comunhao",
    "final",
]


def montar(data, spec):
    paixao = None
    if data == "2029-03-25":
        paixao = (MARCO / "paixao-mt-2029-03-25.txt").read_text(encoding="utf-8").strip()
    resumo, completas = leituras(spec["api"], paixao)
    musicas = []
    for entry in spec["sel"]:
        momento, titulo, src, autor = entry[0], entry[1], entry[2], entry[3]
        momento_fonte = entry[4] if len(entry) > 4 else momento
        m = song(src, titulo, momento_fonte, autor)
        m["momento"] = momento
        reg = resolver_id(m)
        # O registro do banco é a verdade (título/autor/tom/YouTube/fonte);
        # o conteúdo já foi conferido byte a byte em resolver_id().
        for campo in ("titulo", "autor", "tom", "youtube", "fonte", "fonte_url"):
            if m.get(campo, "") != reg[campo]:
                print(
                    f"  AVISO {data}: {titulo!r}: JSON {campo}={m.get(campo, '')!r} "
                    f"!= SQL {campo}={reg[campo]!r} — usando o do SQL"
                )
                m[campo] = reg[campo]
        m["id"] = reg["id"]
        musicas.append(m)
    for momento in ("ato-penitencial", "santo", "cordeiro"):
        m = fixo(momento)
        reg = resolver_id(m)
        m["id"] = reg["id"]
        musicas.append(m)
    # validações
    assert len(musicas) == 18, (data, len(musicas))
    cont = Counter(m["momento"] for m in musicas)
    for momento in ("entrada", "oferendas", "comunhao", "pos-comunhao", "final"):
        assert cont[momento] == 3, (data, momento, cont[momento])
    for momento in ("ato-penitencial", "santo", "cordeiro"):
        assert cont[momento] == 1, (data, momento, cont[momento])
    titulos = [m["titulo"] for m in musicas]
    assert len(set(titulos)) == len(titulos), (
        data,
        [t for t, c in Counter(titulos).items() if c > 1],
    )
    musicas.sort(key=lambda m: ORDEM_JSON.index(m["momento"]))
    doc = {
        "data": data,
        "titulo": spec["titulo"],
        "cor": spec["cor"],
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": [
            {k: m[k] for k in ("momento", "titulo", "autor", "tom", "youtube", "fonte", "fonte_url", "conteudo")}
            for m in musicas
        ],
    }
    # guarda os ids resolvidos para o SQL
    doc["_ids"] = {m["titulo"]: m["id"] for m in musicas}
    return doc


def gerar_sql(data, doc):
    titulo = doc["titulo"]
    cor = NORM_COR.get(doc["cor"].lower(), doc["cor"].lower())
    missa_id = uuid_missa(data)
    musicas = doc["musicas"]
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2029/marco/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '19:00', '{esc(titulo)}', '{cor}', '{esc(doc['leituras'])}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem = Counter()
    musicas_ord = sorted(
        musicas,
        key=lambda m: ORDEM_MOMENTOS.index(m["momento"].replace("_", "-")),
    )
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id = doc["_ids"][m["titulo"]]
        item_id = uuid_item(data, momento, n_opcao)
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{musica_id}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(m.get('youtube', ''))}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{musica_id}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(
        f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar 18"
    )
    return "\n".join(linhas) + "\n"


def main():
    usados_mes = Counter()
    for data, spec in PLAN.items():
        print(f"== {data} {spec['titulo']} ==")
        doc = montar(data, spec)
        for m in doc["musicas"]:
            usados_mes[m["titulo"]] += 1
        ids = doc.pop("_ids")
        doc["_ids"] = ids  # mantém fora do JSON escrito abaixo
        out_json = dict(doc)
        out_json.pop("_ids")
        jp = MARCO / f"{data}.json"
        jp.write_text(
            json.dumps(out_json, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
        sp = BASE / "supabase" / f"import-{data}.sql"
        sp.write_text(gerar_sql(data, doc), encoding="utf-8")
        sem_yt = [m["titulo"] for m in doc["musicas"] if not m.get("youtube")]
        print(f"   JSON {jp.name} + SQL {sp.name} | sem YouTube: {len(sem_yt)}")
        for t in sem_yt:
            print(f"     - {t}")
    repetidas = {t: c for t, c in usados_mes.items() if c > 1}
    fixos = {"Senhor, Tende Piedade de Nós", "Santo, Senhor, Deus do Universo", "Cordeiro de Deus"}
    repetidas = {t: c for t, c in repetidas.items() if t not in fixos}
    print("repetições no mês fora dos fixos:", repetidas or "nenhuma")


if __name__ == "__main__":
    main()
