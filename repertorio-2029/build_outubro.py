# -*- coding: utf-8 -*-
"""Monta os JSONs e SQLs do repertório de outubro/2029 (Ano A).

- Leituras: a API liturgia.up.railway.app NÃO tem 2029 (devolve
  {"erro": "Não encontramos nenhuma liturgia para esta data"} e HTTP 404
  para 07, 14, 21 e 28/10/2029 — o banco da API só vai até 2027).
  Os textos foram tirados da MESMA API, nas ocorrências 2026 do Ano A
  (04, 11, 18 e 25/10/2026: 27º, 28º, 29º e 30º Domingos do Tempo Comum),
  pois o lecionário dominical é fixo por domingo+ciclo — as leituras de
  07/10/2029 são idênticas às de 04/10/2026. Arquivos brutos salvos em
  repertorio-2029/outubro/api-2026-10-*.json. Referências conferidas
  contra o lecionário (Is 5,1-7; Is 25,6-10a; Is 45,1.4-6; Ex 22,20-26;
  Mt 21,33-43; Mt 22,1-14; Mt 22,15-21; Mt 22,34-40) e título/cor/Glória
  conferidos em js/liturgy.js (diaLiturgico: 4 domingos verdes, com Glória).
  Correções aplicadas aos textos da API (mesmo espírito de build_outubro.py
  de 2027): colchetes do corte "mais breve" removidos em Mt 22,1-14
  (forma longa); travessão do salmo normalizado en dash -> em dash, como
  nos JSONs de 2027; "são Paulo"/"evangelho" capitalizados no 28º.
  As referências da API foram mantidas como vieram (ex.: "Is 25,6-10",
  "1Ts 1,1-5", "1Ts 1,5-10"); as formas precisas do lecionário são
  Is 25,6-10a, 1Ts 1,1-5b e 1Ts 1,5c-10 — os textos são exatamente esses
  cortes.
- Músicas: copiadas VERBATIM da ocorrência MAIS RECENTE nos JSONs de
  dezembro/2026 e 2027; o ID reutiliza o do SQL cuja transcrição tem o
  mesmo hash SHA1 do conteúdo copiado (lição de agosto/2027: a transcrição
  conferida mais recente vence). Música nova usaria
  uuid5(DNS, 'musica:<titulo>|<autor>') — neste mês não houve nenhuma.
- SQL idempotente, mesmo padrão de gen_sql_marco.py; NÃO inclui a coluna
  `oficial` (todas as músicas entram como opcionais). Cor em minúsculas
  no masculino ('verde').

Uso: python3 build_outubro.py   (gera JSONs + SQLs de outubro/2029)
"""
import glob
import hashlib
import json
import re
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
OUT = BASE / "repertorio-2029" / "outubro"
SQLDIR = BASE / "supabase"
FIXOS = json.load(open(BASE / "repertorio-2027" / "_fixos.json", encoding="utf-8"))

# (momento, titulo, autor) por domingo — ordem = opção 1, 2, 3
PLANO = {
    "2029-10-07": {  # 27º Domingo do Tempo Comum — a vinha do Senhor
        "entrada": [
            ("Reunidos Aqui", "Católica Jovem"),
            ("Alegres Vamos à Casa do Pai", "CNBB"),
            ("Tua Palavra", "Pe. Zezinho, SCJ"),
        ],
        "oferendas": [
            ("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"),
            ("As Sementes que Me Deste", "José Acácio Santana"),
            ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
        ],
        "comunhao": [
            ("Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
            ("Provai e vede quão suave é o Senhor", "Flávio Cardoso Matias"),
            ("Pão da Vida", "Eliana Ribeiro"),
        ],
        "pos-comunhao": [
            ("Dai graças ao Senhor, porque Ele é bom", "Músicas Católicas"),
            ("Te Amarei, Senhor", "Pe. Zezinho"),
            ("Obrigado, Senhor", "Martin Valverde"),
        ],
        "final": [
            ("Ide por Todo o Mundo", "Renato Caron"),
            ("Sal da Terra", "Pe. Zezinho"),
            ("Anunciaremos Teu Reino", "Pe. José Weber / Cristóbal Halffter"),
        ],
    },
    "2029-10-14": {  # 28º Domingo do Tempo Comum — o banquete do Rei
        "entrada": [
            ("Vem e Segue-me", "Gen Rosso"),
            ("O Senhor é minha luz e salvação", "Católicas"),
            ("Servir É Reinar", "Gen Verde"),
        ],
        "oferendas": [
            ("Tudo é Teu, Senhor", "Fr. Luiz Turra"),
            ("Oferta de Amor", "Willen Soares"),
            ("Senhor, Aceita Nosso Vinho e Nosso Pão", "José Acácio Santana"),
        ],
        "comunhao": [
            ("Quem Come a Minha Carne", "Cristiane e Marcos da Matta"),
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
            ("Eis Jesus, o Pão da Vida", "Músicas Católicas"),
        ],
        "pos-comunhao": [
            ("Guardai-me, ó Deus", "Comunidade Católica Shalom"),
            ("Crer em Ti", "Canal da Graça"),
            ("Cantai ao Senhor", "Vaninha"),
        ],
        "final": [
            ("Ide, Anunciai", "Eliana Ribeiro"),
            ("Maria, Mãe da Igreja", "Rafael Porto"),
            ("Oração de São Francisco", "Pe. Irala"),
        ],
    },
    "2029-10-21": {  # 29º Domingo do Tempo Comum — dai a César o que é de César
        "entrada": [
            ("Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
            ("Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
            ("Aclamai a Deus", "Marcelo Oliveira"),
        ],
        "oferendas": [
            ("Este Sacrifício de Louvor", "Pe. Ney Brasil"),
            ("Minha Vida Tem Sentido", "Pe. Zezinho, SCJ"),
            ("Toma, Senhor, Minha Vida", "Glaucio Luiz e Marcia Valéria"),
        ],
        "comunhao": [
            ("Se o Grão de Trigo Não Morrer", "Pe. José Weber"),
            ("Prova de Amor Maior Não Há", "Pe. José Weber"),
            ("Eu Não Sou Digno", "Pe. Zezinho, SCJ"),
        ],
        "pos-comunhao": [
            ("Santa Cruz", "Irmã Kelly Patrícia"),
            ("Perdão, Senhor", "Pe. Zezinho"),
            ("Quem Perde Sua Vida a Encontrará", "Adriana Arydes"),
        ],
        "final": [
            ("Tu És a Razão da Jornada", "José Acácio Santana"),
            ("Ave Maria, Cheia de Graça", "CNBB (Hinário Litúrgico)"),
            ("Maria, Mãe dos Caminhantes", "Pe. Geraldo Pennock"),
        ],
    },
    "2029-10-28": {  # 30º Domingo do Tempo Comum — o maior mandamento: o amor
        "entrada": [
            ("Deus é Amor", "Pe. Ezequiel Dal Pozzo"),
            ("Amai-vos", "Marcos Pavan"),
            ("Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib"),
        ],
        "oferendas": [
            ("Um Coração para Amar", "Pe. Zezinho"),
            ("Nossa Oferta de Amor", "Comunidade Católica Shalom"),
            ("Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
        ],
        "comunhao": [
            ("Como o Pai Me Amou", "José Miguel Cubeles"),
            ("Com Amor Eterno Eu Te Amei", "Irmã Míria T. Kolling"),
            ("Eu Sou o Pão da Vida", "Padre Cícero Roberto Vieira"),
        ],
        "pos-comunhao": [
            ("Magnificat", "Irmã Míria T. Kolling"),
            ("A Voz do Meu Senhor", "Pe. Zezinho"),
            ("O Senhor É Meu Pastor (Salmo 23)", "Chamados a Viver"),
        ],
        "final": [
            ("Ide Pelo Mundo", "Pe. José Cândido da Silva"),
            ("À Senhora Aparecida", "Pe. Zezinho"),
            ("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ],
    },
}

# data 2029 -> arquivo da API (ocorrência 2026 do Ano A, mesmo domingo)
API_2026 = {
    "2029-10-07": "api-2026-10-04.json",
    "2029-10-14": "api-2026-10-11.json",
    "2029-10-21": "api-2026-10-18.json",
    "2029-10-28": "api-2026-10-25.json",
}

TITULOS = {
    "2029-10-07": "27º Domingo do Tempo Comum",
    "2029-10-14": "28º Domingo do Tempo Comum",
    "2029-10-21": "29º Domingo do Tempo Comum",
    "2029-10-28": "30º Domingo do Tempo Comum",
}

ORDEM_MOMENTOS = [
    "entrada", "ato-penitencial", "gloria", "oferendas",
    "santo", "cordeiro", "comunhao", "pos-comunhao", "final",
]
FIXOS_MOMENTOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}


def sha1(s):
    return hashlib.sha1(s.encode("utf-8")).hexdigest()


def carregar_catalogo():
    """(titulo, autor) -> entrada da ocorrência MAIS RECENTE nos JSONs."""
    arquivos = sorted(glob.glob(str(BASE / "repertorio-dezembro" / "2026-12-*.json")))
    arquivos += sorted(glob.glob(str(BASE / "repertorio-2027" / "*" / "2027-*.json")))
    arquivos.sort(key=lambda p: re.search(r"(20\d\d-\d\d-\d\d)", p).group(1))
    cat = {}
    for p in arquivos:
        try:
            j = json.load(open(p, encoding="utf-8"))
        except Exception:
            continue
        if "musicas" not in j:
            continue
        for m in j["musicas"]:
            cat[(m["titulo"], m["autor"])] = (p, m)
    return cat


def carregar_ids_sql():
    """(titulo, autor, sha1(conteudo)) -> id, lido dos SQLs de 2026/2027."""
    pat = re.compile(
        r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem\) values "
        r"\('([0-9a-f-]{36})', '((?:[^']|'')*)', '((?:[^']|'')*)', '((?:[^']|'')*)', '((?:[^']|'')*)', '((?:[^']|'')*)', '((?:[^']|'')*)', '((?:[^']|'')*)', 'web'\)",
        re.S,
    )
    out = {}
    for p in sorted(glob.glob(str(SQLDIR / "import-*.sql"))):
        txt = open(p, encoding="utf-8").read()
        for m in pat.finditer(txt):
            uid = m.group(1)
            tit = m.group(2).replace("''", "'")
            aut = m.group(3).replace("''", "'")
            conteudo = m.group(5).replace("''", "'")
            out[(tit, aut, sha1(conteudo))] = uid
    return out


def norm_ref(r):
    return r.replace(", ", ",").strip()


def fix_texto(t):
    # colchetes do corte "mais breve" (Mt 22,1-14, forma longa)
    t = t.replace("[", "").replace("]", "")
    # travessão do salmo: en dash da API -> em dash dos JSONs de 2027
    # (no início do texto e após cada quebra de linha; os travessões
    # dentro das frases ficam como vieram)
    if t.startswith("– "):
        t = "— " + t[2:]
    t = t.replace("\n– ", "\n— ")
    return t


def fix_titulo(t):
    return (t.replace("são Paulo", "São Paulo")
             .replace("Proclamação do evangelho", "Proclamação do Evangelho"))


def leituras_de(data):
    api = json.load(open(OUT / API_2026[data], encoding="utf-8"))
    assert api["liturgia"] == TITULOS[data], (data, api["liturgia"])
    assert api["cor"].lower() == "verde", (data, api["cor"])
    L = api["leituras"]

    def um(campo):
        v = L[campo]
        return v[0] if isinstance(v, list) else v

    pl = um("primeiraLeitura")
    sl = um("salmo")
    seg = um("segundaLeitura")
    ev = um("evangelho")
    resumo = (
        f"1ª Leitura: {norm_ref(pl['referencia'])} · "
        f"Salmo: {norm_ref(sl['referencia'])} — refrão: {sl['refrao']} · "
        f"2ª Leitura: {norm_ref(seg['referencia'])} · "
        f"Evangelho: {norm_ref(ev['referencia'])}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": norm_ref(pl["referencia"]),
            "titulo": fix_titulo(pl["titulo"]),
            "texto": fix_texto(pl["texto"]),
        },
        "salmo": {
            "referencia": norm_ref(sl["referencia"]),
            "refrao": sl["refrao"],
            "texto": fix_texto(sl["texto"]),
        },
        "segunda_leitura": {
            "referencia": norm_ref(seg["referencia"]),
            "titulo": fix_titulo(seg["titulo"]),
            "texto": fix_texto(seg["texto"]),
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": fix_titulo(ev["titulo"]),
            "texto": fix_texto(ev["texto"]),
        },
    }
    return resumo, completas


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def montar(data, catalogo, ids_sql, relatorio):
    titulo = TITULOS[data]
    resumo, completas = leituras_de(data)
    musicas = []
    for momento in ["entrada"]:
        for tit, aut in PLANO[data]["entrada"]:
            musicas.append((momento, tit, aut))
    musicas.append(("ato-penitencial", FIXOS["ato-penitencial"]["titulo"], FIXOS["ato-penitencial"]["autor"]))
    musicas.append(("gloria", FIXOS["gloria"]["titulo"], FIXOS["gloria"]["autor"]))
    for momento in ["oferendas"]:
        for tit, aut in PLANO[data]["oferendas"]:
            musicas.append((momento, tit, aut))
    musicas.append(("santo", FIXOS["santo"]["titulo"], FIXOS["santo"]["autor"]))
    musicas.append(("cordeiro", FIXOS["cordeiro"]["titulo"], FIXOS["cordeiro"]["autor"]))
    for momento in ["comunhao", "pos-comunhao", "final"]:
        for tit, aut in PLANO[data][momento]:
            musicas.append((momento, tit, aut))

    # sem repetir a mesma música duas vezes na mesma missa
    vistos = Counter(t for _, t, _ in musicas)
    assert all(v == 1 for v in vistos.values()), f"repetida em {data}: {[k for k, v in vistos.items() if v > 1]}"

    itens = []
    for momento, tit, aut in musicas:
        if momento in FIXOS_MOMENTOS:
            m = FIXOS[momento]
            src = "_fixos.json"
        else:
            src, m = catalogo[(tit, aut)]
        mid = ids_sql.get((tit, aut, sha1(m["conteudo"])))
        if mid is None:
            mid = uuid_musica_nova(tit, aut)
            relatorio.append(f"MÚSICA NOVA (sem ID no repo): {tit} | {aut} -> {mid}")
        itens.append({
            "momento": momento,
            "titulo": tit,
            "autor": aut,
            "tom": m["tom"],
            "youtube": m.get("youtube") or "",
            "fonte": m.get("fonte") or "",
            "fonte_url": m.get("fonte_url") or "",
            "conteudo": m["conteudo"],
            "_id": mid,
            "_src": src,
        })
    doc = {
        "data": data,
        "titulo": titulo,
        "cor": "verde",
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": [{k: v for k, v in it.items() if not k.startswith("_")} for it in itens],
    }
    return doc, itens


def gerar_sql(data, doc, itens):
    cor = "verde"
    missa_id = uuid_missa(data)
    linhas = []
    linhas.append(f"-- Repertório {data} — {doc['titulo']} ({cor}) — {len(itens)} músicas")
    linhas.append(f"-- Gerado de repertorio-2029/outubro/{data}.json. Idempotente: pode rodar de novo.")
    linhas.append("begin;")
    linhas.append(
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '19:00', '{esc(doc['titulo'])}', '{cor}', '{esc(doc['leituras'])}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"
    )
    contagem = Counter()
    ordenados = sorted(itens, key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    for posicao, m in enumerate(ordenados):
        momento = m["momento"]
        if momento in FIXOS_MOMENTOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        item_id = uuid_item(data, momento, n_opcao)
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{m['_id']}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(m['youtube'])}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{m['_id']}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(itens)}")
    return "\n".join(linhas) + "\n", missa_id


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    catalogo = carregar_catalogo()
    ids_sql = carregar_ids_sql()
    print(f"catálogo: {len(catalogo)} músicas; ids no SQL: {len(ids_sql)}")
    relatorio = []
    for data in sorted(PLANO):
        doc, itens = montar(data, catalogo, ids_sql, relatorio)
        json_path = OUT / f"{data}.json"
        json_path.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        sql, missa_id = gerar_sql(data, doc, itens)
        sql_path = SQLDIR / f"import-{data}.sql"
        sql_path.write_text(sql, encoding="utf-8")
        sem_yt = [f"{m['titulo']} ({m['momento']})" for m in itens if not m["youtube"]]
        sem_fonte = [m["titulo"] for m in itens if not m["fonte_url"]]
        print(f"OK {data}: {len(itens)} músicas, missa {missa_id}")
        print("   sem youtube:", len(sem_yt), sem_yt)
        print("   sem fonte_url:", sem_fonte)
        print("   leituras:", doc["leituras"])
    for r in relatorio:
        print("RELATÓRIO:", r)


if __name__ == "__main__":
    main()
