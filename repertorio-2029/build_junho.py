# -*- coding: utf-8 -*-
"""Monta o repertório de JUNHO/2029 (4 missas) para o PWA Ministério de
Música Sagrada Família, no formato de dezembro/2026 e março/2027.

Uso: python3 build_junho.py   (roda a partir de qualquer lugar)

- JSONs em repertorio-2029/junho/2029-06-{03,10,17,24}.json
- SQLs idempotentes em supabase/import-2029-06-{03,10,17,24}.sql
- NÃO importa no Supabase, NÃO publica nada.

Fontes das leituras:
- 10, 17 e 24/06: API https://liturgia.up.railway.app/v2/ consultada para as
  mesmas celebrações do ciclo A em 2026 (07, 14 e 24/06/2026) — a API não
  cobre 2029. Referências normalizadas para o padrão do repo (sem espaços).
- 03/06 (9º Domingo do Tempo Comum, Ano A): a API não tem o 9º TC do ciclo A
  em nenhum ano coberto; texto do Lecionário conferido em
  recantodasletras.com.br/mensagensreligiosas/2819409 (1ª, 2ª e Evangelho)
  e presbiteros.org.br / dehonianos.org (Salmo 30(31), refrão "Sede o meu
  refúgio, Senhor"); referências conferidas em calendariodaliturgia.com.br/2029/06/03/.
  Números de versículo inseridos no padrão da API. VERIFICAR no Lecionário
  CNBB quando possível (ver pendências no relatório final).

Músicas: todas reutilizadas de JSONs já prontos (dezembro/2026 e 2027), com
conteúdo byte-idêntico ao da fonte indicada. O gerador de SQL verifica que
o conteúdo coincide com a primeira ocorrência no repo (SQLs de dezembro +
2027, em ordem cronológica) e falha se divergir; música nova usaria
uuid5(DNS, 'musica:<titulo>|<autor>') — neste mês não há música nova.
"""
import copy
import glob
import hashlib
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
OUT_JSON = BASE / "repertorio-2029" / "junho"
OUT_SQL = BASE / "supabase"

FIXOS_PATH = BASE / "repertorio-2027" / "marco" / "_fixos.json"
FIXOS = json.load(open(FIXOS_PATH, encoding="utf-8"))
ORDEM_MOMENTOS = [
    "entrada", "ato-penitencial", "gloria", "oferendas", "santo",
    "cordeiro", "comunhao", "pos-comunhao", "final",
]
ORDEM_JSON = [
    "entrada", "ato-penitencial", "gloria", "santo", "cordeiro",
    "oferendas", "comunhao", "pos-comunhao", "final",
]

# ---------------------------------------------------------------- leituras
LEITURAS_0306 = {
    "primeira_leitura": {
        "referencia": "Dt 11,18.26-28.32",
        "titulo": "Leitura do Livro do Deuteronômio",
        "texto": "Moisés falou ao povo dizendo: 18Incuti estas minhas palavras em vosso coração e em vossa alma; amarrai-as, como sinal, em vossas mãos e colocai-as como faixas sobre a testa. 26Eis que ponho diante de vós bênção e maldição; 27a bênção, se obedecerdes aos mandamentos do Senhor vosso Deus, que hoje vos prescrevo; 28a maldição, se desobedecerdes aos mandamentos do Senhor vosso Deus e vos afastardes do caminho que hoje vos prescrevo, para seguirdes outros deuses que não conhecíeis. 32Tende, pois, grande cuidado em cumprir todos os preceitos e decretos que hoje vos proponho.",
    },
    "salmo": {
        "referencia": "Sl 30(31)",
        "refrao": "Sede o meu refúgio, Senhor.",
        "texto": "– Em vós, Senhor, me refugio, jamais serei confundido, pela vossa justiça, salvai-me. Inclinai para mim os vossos ouvidos, apressai-vos em me libertar.\n– Sede a rocha do meu refúgio e a fortaleza da minha salvação; porque vós sois a minha força e o meu refúgio, por amor do vosso nome, guiai-me e conduzi-me.\n– Fazei brilhar sobre mim a vossa face, salvai-me pela vossa bondade.\n– Tende coragem e animai-vos, vós todos que esperais no Senhor.",
    },
    "segunda_leitura": {
        "referencia": "Rm 3,21-25a.28",
        "titulo": "Leitura da Carta de São Paulo aos Romanos",
        "texto": "Irmãos: 21Agora, sem depender do regime da Lei, a justiça de Deus se manifestou, atestada pela Lei e pelos Profetas; 22justiça de Deus essa, que se realiza mediante a fé em Jesus Cristo, para todos os que têm a fé. Pois diante desta justiça não há distinção: 23todos pecaram e estão privados da glória de Deus, 24e a justificação se dá gratuitamente, por sua graça, em virtude da redenção realizada em Jesus Cristo. 25Deus destinou Jesus Cristo a ser, por seu próprio sangue, instrumento de expiação mediante a realidade da fé. 28Com efeito, julgamos que o homem é justificado pela fé, sem a prática da Lei judaica.",
    },
    "evangelho": {
        "referencia": "Mt 7,21-27",
        "titulo": "Proclamação do Evangelho de Jesus Cristo segundo Mateus",
        "texto": "Naquele tempo, disse Jesus a seus discípulos: 21Nem todo aquele que me diz: “Senhor, Senhor”, entrará no Reino dos Céus, mas o que põe em prática a vontade de meu Pai que está nos céus. 22Naquele dia, muitos vão me dizer: “Senhor, Senhor, não foi em teu nome que profetizamos? Não foi em teu nome que expulsamos demônios? E não foi em teu nome que fizemos muitos milagres?” 23Então eu lhes direi publicamente: “Jamais vos conheci. Afastai-vos de mim, vós que praticais o mal”. 24Portanto, quem ouve estas minhas palavras e as põe em prática, é como um homem prudente, que construiu sua casa sobre a rocha. 25Caiu a chuva, vieram as enchentes, os ventos deram contra a casa, mas a casa não caiu, porque estava construída sobre a rocha. 26Por outro lado, quem ouve estas minhas palavras e não as põe em prática, é como um homem sem juízo, que construiu sua casa sobre a areia. 27Caiu a chuva, vieram as enchentes, os ventos sopraram e deram contra a casa, e a casa caiu, e sua ruína foi completa!",
    },
}
LEITURAS_0306_RESUMO = "1ª Leitura: Dt 11,18.26-28.32 · Salmo: Sl 30(31) — refrão: Sede o meu refúgio, Senhor. · 2ª Leitura: Rm 3,21-25a.28 · Evangelho: Mt 7,21-27"


def leituras_da_api(path_api_json, resumo):
    """Converte a resposta salva da API (2026, mesmo ciclo A) para o formato
    leituras_completas do repo, normalizando referências e títulos."""
    j = json.load(open(path_api_json, encoding="utf-8"))
    L = j["leituras"]

    def norm_ref(r):
        r = re.sub(r"\s+", "", r)
        if r == "Sl138":
            return "Sl 138(139)"
        return re.sub(r"^([A-Za-z]+)(\d)", r"\1 \2", r)

    def um(campo):
        v = L[campo]
        it = v[0] if isinstance(v, list) else v
        return it

    pl = um("primeiraLeitura")
    sl = um("salmo")
    sg = um("segundaLeitura")
    ev = um("evangelho")
    titulo_ev = ev["titulo"].replace(" ✠", "")
    return {
        "primeira_leitura": {
            "referencia": norm_ref(pl["referencia"]),
            "titulo": pl["titulo"],
            "texto": pl["texto"],
        },
        "salmo": {
            "referencia": norm_ref(sl["referencia"]),
            "refrao": sl["refrao"],
            "texto": sl["texto"],
        },
        "segunda_leitura": {
            "referencia": norm_ref(sg["referencia"]),
            "titulo": sg["titulo"],
            "texto": sg["texto"],
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": titulo_ev,
            "texto": ev["texto"],
        },
    }, resumo


# API 2026 salva em /tmp durante a montagem (mesmo ciclo A):
#   /tmp/lit2026-06-7.json  -> 10º TC ; /tmp/lit2026-06-14.json -> 11º TC
#   /tmp/lit2026-06-24.json -> Natividade de São João Batista
LEITURAS_1006, RESUMO_1006 = leituras_da_api(
    "/tmp/lit2026-06-7.json",
    "1ª Leitura: Os 6,3-6 · Salmo: Sl 49(50) — refrão: A todo homem que procede retamente eu mostrarei a salvação que vem de Deus. · 2ª Leitura: Rm 4,18-25 · Evangelho: Mt 9,9-13",
)
LEITURAS_1706, RESUMO_1706 = leituras_da_api(
    "/tmp/lit2026-06-14.json",
    "1ª Leitura: Ex 19,2-6 · Salmo: Sl 99(100) — refrão: Nós somos o povo e o rebanho do Senhor. · 2ª Leitura: Rm 5,6-11 · Evangelho: Mt 9,36-10,8",
)
LEITURAS_2406, RESUMO_2406 = leituras_da_api(
    "/tmp/lit2026-06-24.json",
    "1ª Leitura: Is 49,1-6 · Salmo: Sl 138(139) — refrão: Eu vos louvo e vos dou graças, ó Senhor, porque de modo admirável me formastes! · 2ª Leitura: At 13,22-26 · Evangelho: Lc 1,57-66.80",
)

# ---------------------------------------------------------------- músicas
# (arquivo-fonte, titulo, autor) — conteúdo copiado byte-idêntico do JSON-fonte.
PICKS = {
    "2029-06-03": [
        ("entrada", "repertorio-2027/janeiro/2027-01-31.json", "Tua Palavra", "Pe. Zezinho, SCJ"),
        ("entrada", "repertorio-2027/junho/2027-06-06.json", "Ó Pai, Somos Nós o Povo Eleito", "Pe. José Campos"),
        ("entrada", "repertorio-2027/junho/2027-06-06.json", "Alegres Vamos à Casa do Pai", "Irmã Míria T. Kolling"),
        ("oferendas", "repertorio-2027/marco/2027-03-28.json", "As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"),
        ("oferendas", "repertorio-dezembro/2026-12-13.json", "A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
        ("oferendas", "repertorio-2027/junho/2027-06-06.json", "Eterna Aliança", "Mensageiros da Paz"),
        ("comunhao", "repertorio-2027/junho/2027-06-06.json", "Quem Faz a Vontade de Deus", "Pe. Jocy Rodrigues"),
        ("comunhao", "repertorio-2027/junho/2027-06-27.json", "O Pão da Vida, a Comunhão", "Pe. José Weber"),
        ("comunhao", "repertorio-2027/junho/2027-06-27.json", "Pão da Vida", "Pe. Marcelo Rossi"),
        ("pos-comunhao", "repertorio-dezembro/2026-12-13.json", "Obrigado, Senhor", "Martin Valverde"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-06.json", "Bom É Louvar o Senhor", "Pe. Ney Brasil"),
        ("pos-comunhao", "repertorio-dezembro/2026-12-13.json", "Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
        ("final", "repertorio-2027/junho/2027-06-13.json", "É Missão de Todos Nós", "Zé Vicente"),
        ("final", "repertorio-2027/junho/2027-06-06.json", "Brilhe a Vossa Luz", "Pe. Ney Brasil"),
        ("final", "repertorio-dezembro/2026-12-20.json", "Maria, Mãe dos Caminhantes", "Pe. Geraldo Pennock"),
    ],
    "2029-06-10": [
        ("entrada", "repertorio-2027/junho/2027-06-06.json", "O Senhor É Minha Luz", "Pe. Jocy Rodrigues"),
        ("entrada", "repertorio-2027/janeiro/2027-01-17.json", "Vem e Segue-me", "Gen Rosso"),
        ("entrada", "repertorio-2027/janeiro/2027-01-31.json", "Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
        ("oferendas", "repertorio-2027/marco/2027-03-28.json", "A Terra, Apavorada, Emudeceu", "Frei Joel Postma"),
        ("oferendas", "repertorio-dezembro/2026-12-13.json", "Pão e Vinho Apresentamos com Louvor", "Pe. José Weber"),
        ("oferendas", "repertorio-2027/junho/2027-06-13.json", "As Sementes que Me Deste", "José Acácio Santana"),
        ("comunhao", "repertorio-2027/janeiro/2027-01-17.json", "Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
        ("comunhao", "repertorio-2027/junho/2027-06-06.json", "Minha Mãe e Meus Irmãos", "Pe. José Weber"),
        ("comunhao", "repertorio-2027/junho/2027-06-13.json", "Vinde a Mim Todos Vós", "Marcus Vinícius Lima"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-13.json", "As Misericórdias do Senhor", "Irmã Kelly Patrícia"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-06.json", "Vou Cantar Teu Amor", "Pe. Fábio de Melo"),
        ("pos-comunhao", "repertorio-dezembro/2026-12-27.json", "Muito Obrigado, Senhor", "Pe. José Freitas Campos"),
        ("final", "repertorio-2027/junho/2027-06-06.json", "Glórias ao Rei Jesus", "Anjos de Resgate"),
        ("final", "repertorio-2027/marco/2027-03-28.json", "Ide por Todo o Mundo", "Renato Caron"),
        ("final", "repertorio-2027/janeiro/2027-01-10.json", "Quando Jesus Passar", "Pe. Zezinho"),
    ],
    "2029-06-17": [
        ("entrada", "repertorio-2027/junho/2027-06-27.json", "Povos, Batei Palmas", "C. Silva"),
        ("entrada", "repertorio-2027/junho/2027-06-13.json", "Exulte de Alegria Quem Busca a Deus", "Frei Joaquim Fonseca"),
        ("entrada", "repertorio-2027/janeiro/2027-01-24.json", "Ide, Anunciai", "Eliana Ribeiro"),
        ("oferendas", "repertorio-2027/junho/2027-06-13.json", "A Vós, Senhor, Apresentamos", "Elvira Dordlom"),
        ("oferendas", "repertorio-2027/junho/2027-06-13.json", "Pão e Vinho", "Ministério Amor e Adoração"),
        ("oferendas", "repertorio-dezembro/2026-12-25.json", "A Festa dos Dons", "João de Araújo (letra) / André J. Zamur (música)"),
        ("comunhao", "repertorio-2027/junho/2027-06-13.json", "O Reino de Deus é Como a Semente", "Joaquim Fonseca de Souza"),
        ("comunhao", "repertorio-2027/junho/2027-06-13.json", "Como o Pai Me Amou", "José Miguel Cubeles"),
        ("comunhao", "repertorio-2027/junho/2027-06-06.json", "A Força da Eucaristia", "Irmã Míria T. Kolling"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-13.json", "Magnificat", "Irmã Míria T. Kolling"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-13.json", "Cantarei Eternamente", "Comunidade Católica Shalom"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-20.json", "O Senhor É Bom", "Comunidade Católica Colo de Deus"),
        ("final", "repertorio-2027/janeiro/2027-01-31.json", "Envia, Senhor, Operários para a Messe", "Músicas Católicas"),
        ("final", "repertorio-2027/junho/2027-06-13.json", "Ide Pelo Mundo", "Pe. José Cândido da Silva"),
        ("final", "repertorio-2027/abril/2027-04-04.json", "Eu Confio em Vós", "Pe. Reginaldo Manzotti"),
    ],
    "2029-06-24": [
        ("entrada", "repertorio-dezembro/2026-12-13.json", "Preparai o Caminho", "Marcelo Oliveira"),
        ("entrada", "repertorio-2027/janeiro/2027-01-10.json", "O Espírito do Senhor Repousa Sobre Mim", "Pe. José Weber"),
        ("entrada", "repertorio-2027/junho/2027-06-06.json", "Alegres Vamos à Casa do Pai", "Irmã Míria T. Kolling"),
        ("oferendas", "repertorio-dezembro/2026-12-13.json", "É Dom de Amor", "João de Araújo (letra) / Ir. Míria T. Kolling (música)"),
        ("oferendas", "repertorio-dezembro/2026-12-13.json", "Abençoa", "Benedikt Enderle e Valerio Ciprì (Gen Rosso)"),
        ("oferendas", "repertorio-2027/junho/2027-06-27.json", "Oferta de Amor", "Ministério Koinonya de Louvor"),
        ("comunhao", "repertorio-dezembro/2026-12-13.json", "Em Vosso Meio Está Alguém", "Pe. José Weber"),
        ("comunhao", "repertorio-dezembro/2026-12-13.json", "És Tu o Messias", "Pe. José Weber (José Henrique Weber)"),
        ("comunhao", "repertorio-dezembro/2026-12-13.json", "Vem, ó Senhor, com o Teu povo caminhar", "Fátima de Oliveira e Pe. José Weber"),
        ("pos-comunhao", "repertorio-dezembro/2026-12-13.json", "Sacramento da Comunhão", "Diácono Nelsinho Corrêa (intérprete: Eliana Ribeiro)"),
        ("pos-comunhao", "repertorio-dezembro/2026-12-20.json", "Te louvo, meu Senhor", "J. Thomaz Filho e Fr. Fabreti"),
        ("pos-comunhao", "repertorio-2027/junho/2027-06-20.json", "Deus Está Aqui", "Músicas Católicas"),
        ("final", "repertorio-2027/marco/2027-03-28.json", "Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ("final", "repertorio-2027/janeiro/2027-01-17.json", "Mãe do Céu Morena", "Pe. Zezinho"),
        ("final", "repertorio-2027/janeiro/2027-01-03.json", "Um Novo Caminho", "Adair Bertoni"),
    ],
}

METAS = {
    "2029-06-03": ("9º Domingo do Tempo Comum", "verde", LEITURAS_0306, LEITURAS_0306_RESUMO),
    "2029-06-10": ("10º Domingo do Tempo Comum", "verde", LEITURAS_1006, RESUMO_1006),
    "2029-06-17": ("11º Domingo do Tempo Comum", "verde", LEITURAS_1706, RESUMO_1706),
    "2029-06-24": ("Natividade de São João Batista", "branca", LEITURAS_2406, RESUMO_2406),
}


def carregar_musica(fonte_rel, titulo, autor):
    d = json.load(open(BASE / fonte_rel, encoding="utf-8"))
    for m in d["musicas"]:
        if m["titulo"] == titulo and m["autor"] == autor:
            return copy.deepcopy(m)
    raise ValueError(f"não achei {titulo!r} / {autor!r} em {fonte_rel}")


# ---------------------------------------------------------------- SQL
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


def lookup_musicas_existentes():
    """(titulo, autor) -> {sha1(conteudo): id} na ordem cronológica dos SQLs
    já prontos (dezembro/2026, depois 2027). Só meses prontos; nunca 2029
    (meses-irmãos sendo escritos em paralelo)."""
    arquivos = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql"))
    arquivos += sorted((BASE / "supabase").glob("import-2027-*.sql"))
    mapa = {}
    pat = re.compile(r"insert into public\.musicas \(([^)]*)\) values ", re.I)
    for path in arquivos:
        txt = path.read_text(encoding="utf-8")
        for m in pat.finditer(txt):
            cols = [c.strip() for c in m.group(1).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            key = (row["titulo"].strip(), row["autor"].strip())
            h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
            mapa.setdefault(key, {}).setdefault(h, row["id"])
    return mapa


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


NORM_COR = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}
FIXOS_SET = {"ato-penitencial", "gloria", "santo", "cordeiro"}


def gerar_sql(data_json, sql_path, lookup):
    data = data_json["data"]
    titulo = data_json["titulo"]
    cor = NORM_COR.get(data_json["cor"].lower(), data_json["cor"].lower())
    horario = data_json.get("horario", "19:00")
    leituras = data_json["leituras"]
    musicas = data_json["musicas"]
    missa_id = uuid_missa(data)
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2029/junho/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem = Counter()
    musicas_ord = sorted(
        musicas,
        key=lambda m: ORDEM_MOMENTOS.index(m["momento"]) if m["momento"] in ORDEM_MOMENTOS else 99,
    )
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"]
        if momento in FIXOS_SET:
            obs, n_opcao = "NULL", 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        key = (m["titulo"].strip(), m["autor"].strip())
        h = hashlib.sha1(m["conteudo"].encode("utf-8")).hexdigest()
        if key in lookup and h in lookup[key]:
            musica_id = lookup[key][h]
            origem_id = "reuso"
        elif key in lookup:
            # mesmo (título, autor), conteúdo diferente -> id novo determinístico
            musica_id = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{key[0]}|{key[1]}|{h[:8]}"))
            origem_id = "CONTEÚDO-DIFERENTE-NOVO-ID"
        else:
            musica_id = uuid_musica_nova(m["titulo"], m["autor"])
            origem_id = "nova"
        if origem_id != "reuso":
            print(f"  ATENÇÃO {data} {m['titulo']} ({momento}): {origem_id} -> {musica_id}")
        item_id = uuid_item(data, momento, n_opcao)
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
    Path(sql_path).write_text("\n".join(linhas) + "\n", encoding="utf-8")
    return missa_id


def main():
    OUT_JSON.mkdir(parents=True, exist_ok=True)
    lookup = lookup_musicas_existentes()
    print(f"lookup: {len(lookup)} (titulo, autor) em dezembro/2026 + 2027")
    for data, (titulo, cor, leituras_completas, resumo) in sorted(METAS.items()):
        musicas = []
        for momento, fonte, t, a in PICKS[data]:
            m = carregar_musica(fonte, t, a)
            # o momento é o uso nesta missa (a mesma música pode ter sido
            # usada noutro momento noutro mês); o conteúdo é o verificado.
            m["momento"] = momento
            assert m.get("fonte") and m.get("fonte_url"), (data, t, "sem fonte")
            musicas.append(m)
        # fixos na ordem do JSON-modelo (entrada, ato, gloria, santo, cordeiro, ...)
        fixos = [
            copy.deepcopy(FIXOS["ato-penitencial"]),
            copy.deepcopy(FIXOS["gloria"]),
            copy.deepcopy(FIXOS["santo"]),
            copy.deepcopy(FIXOS["cordeiro"]),
        ]
        todas = [m for m in musicas if m["momento"] == "entrada"]
        todas += fixos
        todas += [m for m in musicas if m["momento"] not in ("entrada",)]
        # ordena como o modelo de março: entrada, ato, gloria, santo, cordeiro,
        # oferendas, comunhao, pos-comunhao, final
        todas.sort(key=lambda m: ORDEM_JSON.index(m["momento"]))
        # validações
        assert len(todas) == 19, (data, len(todas))
        titulos = [m["titulo"] for m in todas]
        assert len(set(titulos)) == len(titulos), (data, "música repetida na missa")
        por_momento = Counter(m["momento"] for m in todas)
        for mom in ("entrada", "oferendas", "comunhao", "pos-comunhao", "final"):
            assert por_momento[mom] == 3, (data, mom, por_momento[mom])
        for mom in ("ato-penitencial", "gloria", "santo", "cordeiro"):
            assert por_momento[mom] == 1, (data, mom, por_momento[mom])
        doc = {
            "data": data,
            "titulo": titulo,
            "cor": cor,
            "horario": "19:00",
            "leituras": resumo,
            "leituras_completas": leituras_completas,
            "musicas": todas,
        }
        jp = OUT_JSON / f"{data}.json"
        jp.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        missa_id = gerar_sql(doc, OUT_SQL / f"import-{data}.sql", lookup)
        sem_yt = [f"{m['titulo']} ({m['momento']})" for m in todas if not m.get("youtube")]
        print(f"OK {data} — {titulo} ({cor}) — 19 músicas, missa {missa_id}")
        print(f"   por momento: {dict(por_momento)}")
        print(f"   sem youtube: {sem_yt}")


if __name__ == "__main__":
    main()
