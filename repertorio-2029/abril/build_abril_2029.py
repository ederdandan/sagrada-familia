# -*- coding: utf-8 -*-
"""Monta o repertório de ABRIL/2029 (ciclo A) do Ministério de Música Sagrada Família.

Uso: python3 build_abril_2029.py
Gera: repertorio-2029/abril/2029-04-{01,08,15,22,29}.json
      supabase/import-2029-04-{01,08,15,22,29}.sql

Fontes:
- Leituras: API de liturgia (https://liturgia.up.railway.app/v2/) — a API não
  tem dados de 2029 (nem de 2028), mas 2026 é o mesmo ciclo A (Páscoa
  2026-04-05; 2º-5º domingos 12, 19, 26/04 e 03/05/2026), por isso os
  textos integrais foram buscados nas datas correspondentes de 2026 e
  salvos em repertorio-2029/abril/_api/api-2026-*.json. O Domingo da
  Páscoa tem as mesmas leituras todo ano: conferido, o texto da API de
  2026-04-05 é idêntico ao de repertorio-2027/marco/2027-03-28.json.
- Títulos/cor: confirmados em js/liturgy.js (diaLiturgico) — todos os 5
  domingos são brancos, com Glória; ciclo A.
- Músicas: todas reutilizadas de repertorio-2027/marco e abril, com
  conteúdo byte-idêntico ao dos JSONs de 2027 (nenhuma cifra nova foi
  transcrita aqui). Exceção unificada: "De mãos estendidas" existia em
  2027 em DUAS transcrições diferentes (11/04, Universo Litúrgico,
  1038 caracteres; 25/04, Cifra Club, 1417 caracteres); neste mês usa-se
  só a versão de 25/04 (Cifra Club, mais completa, com intro).
- IDs de música: lookup em TODOS os supabase/import-*.sql existentes
  (dezembro/2026 + 2027), escolhendo o id cujo conteúdo é byte-idêntico
  ao usado; fallback uuid5(DNS, 'musica:<titulo>|<autor>').
- missa: uuid5(DNS, 'missa:<data>'); item: uuid5(DNS, 'item:<data>:<momento>:<n>').
- Todas as músicas entram como opcionais: sem coluna `oficial` nos
  inserts de missa_itens. Cor no SQL normalizada para o masculino
  minúsculo ('branco').
"""
import json
import re
import sys
import uuid
from collections import Counter, defaultdict
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent  # workspace/ministerio-sagrada-familia
OUT_JSON = BASE / "repertorio-2029" / "abril"
OUT_SQL = BASE / "supabase"
FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json", encoding="utf-8"))
ORDEM_MOMENTOS = ["entrada", "ato-penitencial", "gloria", "oferendas", "santo",
                  "cordeiro", "comunhao", "pos-comunhao", "final"]
MOMENTOS_VARIAVEIS = ["entrada", "oferendas", "comunhao", "pos-comunhao", "final"]

# ---------------------------------------------------------------- catálogo 2027
def catalogo():
    """(titulo, autor) -> lista de (arquivo, musica)."""
    cat = defaultdict(list)
    for path in sorted((BASE / "repertorio-2027").glob("*/*.json")):
        if path.name.startswith("_") or path.name.startswith("api-"):
            continue
        try:
            d = json.load(open(path, encoding="utf-8"))
        except Exception:
            continue
        for m in d.get("musicas", []):
            cat[(m["titulo"], m["autor"])].append((str(path.relative_to(BASE)), m))
    return cat

CAT = catalogo()

def musica(titulo, autor, arquivo=None):
    cands = CAT.get((titulo, autor), [])
    if arquivo:
        cands = [c for c in cands if arquivo in c[0]]
    if not cands:
        raise SystemExit(f"MÚSICA NÃO ENCONTRADA NO CATÁLOGO 2027: {titulo!r} / {autor!r}")
    distintos = {}
    for path, m in cands:
        distintos.setdefault(m["conteudo"], (path, m))
    if len(distintos) > 1:
        raise SystemExit(f"MÚSICA COM MAIS DE UMA TRANSCRIÇÃO: {titulo!r} / {autor!r}: {[p for p, _ in distintos.values()]}")
    return dict(next(iter(distintos.values()))[1])

# ---------------------------------------------------------------- leituras (API 2026, ciclo A)
def leituras_de(api_path):
    api = json.load(open(api_path, encoding="utf-8"))
    L = api["leituras"]
    p1, p2, ev, sl = L["primeiraLeitura"][0], L["segundaLeitura"][0], L["evangelho"][0], L["salmo"][0]
    completas = {
        "primeira_leitura": {"referencia": p1["referencia"], "titulo": p1["titulo"], "texto": p1["texto"]},
        "salmo": {"referencia": sl["referencia"], "refrao": sl["refrao"], "texto": sl["texto"]},
        "segunda_leitura": {"referencia": p2["referencia"], "titulo": p2["titulo"], "texto": p2["texto"]},
        "evangelho": {"referencia": ev["referencia"], "titulo": ev["titulo"], "texto": ev["texto"]},
    }
    resumo = (f"1ª Leitura: {p1['referencia']} · Salmo: {sl['referencia']} — refrão: {sl['refrao']} · "
              f"2ª Leitura: {p2['referencia']} · Evangelho: {ev['referencia']}")
    return completas, resumo

# ---------------------------------------------------------------- plano das 5 missas
# (momento, titulo, autor[, arquivo para desambiguar])
E = lambda t, a, f=None: ("entrada", t, a, f)
O = lambda t, a, f=None: ("oferendas", t, a, f)
C = lambda t, a, f=None: ("comunhao", t, a, f)
P = lambda t, a, f=None: ("pos-comunhao", t, a, f)
F = lambda t, a, f=None: ("final", t, a, f)

PLANO = {
    "2029-04-01": {
        "titulo": "Domingo da Páscoa na Ressurreição do Senhor",
        "leituras_fonte": "2027-03-28",  # mesmas leituras todo ano; texto conferido com API 2026-04-05
        "variaveis": [
            E("Cristo Ressuscitou", "Mirna Lopez"), E("O Senhor Ressurgiu", "Pe. Ney Brasil"), E("Ressuscitou", "Músicas Católicas"),
            O("A Terra, Apavorada, Emudeceu", "Frei Joel Postma"), O("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"), O("Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva"),
            C("Fica Conosco, Senhor", "Pe. João Carlos"), C("Celebremos Nossa Páscoa", "Coral Palestrina"), C("Cristo Nossa Páscoa, Foi Imolado", "M. H. Toigo e Ivaldo Roque"),
            P("Procurais a Jesus de Nazaré?", "Paulo Neto"), P("Na Verdade o Cristo Ressuscitou", "Marcelo Oliveira"), P("O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva"),
            F("Este é o Dia do Senhor", "Pe. Geraldo Pennock"), F("Ide por Todo o Mundo", "Renato Caron"), F("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ],
    },
    "2029-04-08": {
        "titulo": "2º Domingo da Páscoa",
        "leituras_fonte": "api-2026-04-12",
        "variaveis": [
            E("O Senhor Ressurgiu", "Pe. Ney Brasil"), E("Cristo Ressuscitou", "Mirna Lopez"), E("Cristo Vive", "Músicas Católicas"),
            O("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"), O("Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva"), O("Recebe, Senhor, nossos dons", "Leandro Dim"),
            C("Celebremos Nossa Páscoa", "Coral Palestrina"), C("Cristo Nossa Páscoa, Foi Imolado", "M. H. Toigo e Ivaldo Roque"), C("Eis Jesus, o Pão da Vida", "Músicas Católicas"),
            P("Meu Senhor e Meu Deus", "Eugênio Jorge"), P("Procurais a Jesus de Nazaré?", "Paulo Neto"), P("O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva"),
            F("Eu Confio em Vós", "Pe. Reginaldo Manzotti"), F("Este é o Dia do Senhor", "Pe. Geraldo Pennock"), F("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ],
    },
    "2029-04-15": {
        "titulo": "3º Domingo da Páscoa",
        "leituras_fonte": "api-2026-04-19",
        "variaveis": [
            E("Aclamai a Deus", "Marcelo Oliveira"), E("O Senhor Ressurgiu", "Pe. Ney Brasil"), E("Cristo Ressuscitou", "Mirna Lopez"),
            O("De mãos estendidas", "Coral Palestrina", "2027-04-25"), O("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"), O("Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva"),
            C("Fica Conosco, Senhor", "Pe. João Carlos"), C("Celebremos Nossa Páscoa", "Coral Palestrina"), C("Cristo Nossa Páscoa, Foi Imolado", "M. H. Toigo e Ivaldo Roque"),
            P("O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva"), P("Procurais a Jesus de Nazaré?", "Paulo Neto"), P("Dai graças ao Senhor, porque Ele é bom", "Músicas Católicas"),
            F("Ide por Todo o Mundo", "Renato Caron"), F("Este é o Dia do Senhor", "Pe. Geraldo Pennock"), F("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ],
    },
    "2029-04-22": {
        "titulo": "4º Domingo da Páscoa",
        "leituras_fonte": "api-2026-04-26",
        "variaveis": [
            E("Ressuscitou", "Músicas Católicas"), E("Cristo Ressuscitou", "Mirna Lopez"), E("O Senhor Ressurgiu", "Pe. Ney Brasil"),
            O("A Terra, Apavorada, Emudeceu", "Frei Joel Postma"), O("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"), O("Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva"),
            C("Eu Sou o Bom Pastor", "Frei Wanderson Luiz Freitas"), C("O Senhor é o meu pastor", "Daiana Máximo — letra: Lecionário"), C("Fica Conosco, Senhor", "Pe. João Carlos"),
            P("O Senhor É Meu Pastor (Salmo 23)", "Chamados a Viver"), P("Na Verdade o Cristo Ressuscitou", "Marcelo Oliveira"), P("O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva"),
            F("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"), F("Este é o Dia do Senhor", "Pe. Geraldo Pennock"), F("Ide por Todo o Mundo", "Renato Caron"),
        ],
    },
    "2029-04-29": {
        "titulo": "5º Domingo da Páscoa",
        "leituras_fonte": "api-2026-05-03",
        "variaveis": [
            E("Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib"), E("Cristo Ressuscitou", "Mirna Lopez"), E("O Senhor Ressurgiu", "Pe. Ney Brasil"),
            O("De mãos estendidas", "Coral Palestrina", "2027-04-25"), O("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"), O("Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva"),
            C("Prova de Amor Maior Não Há", "Pe. José Weber"), C("Fica Conosco, Senhor", "Pe. João Carlos"), C("Eu Sou a Videira", "Marcelo Oliveira"),
            P("Permanecei em Mim", "Pe. Ney Brasil"), P("Na Verdade o Cristo Ressuscitou", "Marcelo Oliveira"), P("O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva"),
            F("Ide, Anunciai", "Eliana Ribeiro"), F("Este é o Dia do Senhor", "Pe. Geraldo Pennock"), F("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ],
    },
}

# ---------------------------------------------------------------- lookup de ids nos SQLs existentes
def parse_sql_strings(text):
    """Lê literais SQL '...' (com '' escapado) de um insert values (...)."""
    vals, i, n = [], 0, len(text)
    while i < n:
        if text[i] == "'":
            j, buf = i + 1, []
            while j < n:
                if text[j] == "'":
                    if j + 1 < n and text[j + 1] == "'":
                        buf.append("'"); j += 2; continue
                    break
                buf.append(text[j]); j += 1
            vals.append("".join(buf)); i = j + 1
        else:
            i += 1
    return vals

def lookup_musicas():
    """(titulo, autor) -> [(id, conteudo)] de todos os import-*.sql existentes."""
    out = defaultdict(list)
    for path in sorted((BASE / "supabase").glob("import-*.sql")):
        sql = path.read_text(encoding="utf-8")
        for m in re.finditer(r"insert into public\.musicas \([^)]*\) values \(", sql):
            chunk = sql[m.end():]
            # o values termina no ');' que fecha o insert — o conteúdo pode ter
            # parênteses, mas o padrão "...', 'web') on conflict" delimita bem.
            end = re.search(r"', 'web'\) on conflict", chunk)
            if not end:
                end = re.search(r"'\) on conflict", chunk)
                if not end:
                    continue
            vals = parse_sql_strings(chunk[: end.end()])
            if len(vals) >= 8:
                mid, titulo, autor, tom, conteudo = vals[0], vals[1], vals[2], vals[3], vals[4]
                if (mid, conteudo) not in [(a, b) for a, b in out[(titulo, autor)]]:
                    out[(titulo, autor)].append((mid, conteudo))
    return out

LOOKUP = lookup_musicas()

def uuid_musica(m):
    cands = LOOKUP.get((m["titulo"], m["autor"]), [])
    for mid, conteudo in cands:
        if conteudo == m["conteudo"]:
            return mid, "reuso"
    if cands:
        print(f"  AVISO: {m['titulo']!r} existe no repo com conteúdo DIFERENTE; novo id via uuid5")
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{m['titulo']}|{m['autor']}")), "novo"

# ---------------------------------------------------------------- montagem dos JSONs
def montar(data):
    plano = PLANO[data]
    if plano["leituras_fonte"] == "2027-03-28":
        d28 = json.load(open(BASE / "repertorio-2027" / "marco" / "2027-03-28.json", encoding="utf-8"))
        completas, resumo = d28["leituras_completas"], d28["leituras"]
    else:
        completas, resumo = leituras_de(BASE / "repertorio-2029" / "abril" / "_api" / f"{plano['leituras_fonte']}.json")
    musicas = []
    for momento, titulo, autor, arquivo in plano["variaveis"]:
        m = musica(titulo, autor, arquivo)
        m = dict(m); m["momento"] = momento
        musicas.append(m)
    # fixos na ordem litúrgica: entrada(3) -> ato -> gloria -> oferendas(3) -> santo -> cordeiro -> comunhao(3) -> pos(3) -> final(3)
    ordem = []
    for mom in ["entrada"]:
        ordem += [m for m in musicas if m["momento"] == mom]
    ordem.append(dict(FIXOS["ato-penitencial"]))
    ordem.append(dict(FIXOS["gloria"]))
    for mom in ["oferendas"]:
        ordem += [m for m in musicas if m["momento"] == mom]
    ordem.append(dict(FIXOS["santo"]))
    ordem.append(dict(FIXOS["cordeiro"]))
    for mom in ["comunhao", "pos-comunhao", "final"]:
        ordem += [m for m in musicas if m["momento"] == mom]
    titulos = [m["titulo"] for m in ordem]
    assert len(ordem) == 19, f"{data}: {len(ordem)} músicas, esperado 19"
    assert len(set(titulos)) == 19, f"{data}: música repetida na mesma missa: {[t for t, c in Counter(titulos).items() if c > 1]}"
    for m in ordem:
        assert m.get("fonte") and m.get("fonte_url"), f"{data}: sem fonte: {m['titulo']}"
    return {
        "data": data,
        "titulo": plano["titulo"],
        "cor": "branca",
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": ordem,
    }

# ---------------------------------------------------------------- geração do SQL (mesmo padrão de dezembro/março 2027)
def esc(s):
    return (s or "").replace("'", "''")

def gerar_sql(dados, sql_path):
    data, titulo = dados["data"], dados["titulo"]
    cor = "branco"  # JSON traz "branca"; o CHECK só aceita o masculino minúsculo
    horario, leituras, musicas = dados["horario"], dados["leituras"], dados["musicas"]
    missa_id = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2029/abril/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem = Counter()
    musicas_ord = sorted(musicas, key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"]
        if momento in ("ato-penitencial", "gloria", "santo", "cordeiro"):
            obs, n_opcao = "NULL", 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id, origem_id = uuid_musica(m)
        item_id = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n_opcao}"))
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{musica_id}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{musica_id}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}")
    Path(sql_path).write_text("\n".join(linhas) + "\n", encoding="utf-8")
    return missa_id

def main():
    OUT_JSON.mkdir(parents=True, exist_ok=True)
    # checagem de colisões no catálogo: mesmo (titulo, autor) com conteúdos diferentes
    for (t, a), cands in sorted(CAT.items()):
        conteudos = {c[1]["conteudo"] for c in cands}
        if len(conteudos) > 1:
            print(f"COLISÃO NO CATÁLOGO 2027: {t!r} / {a!r} — {len(conteudos)} conteúdos distintos em {[c[0] for c in cands]}")
    for data in sorted(PLANO):
        dados = montar(data)
        jp = OUT_JSON / f"{data}.json"
        jp.write_text(json.dumps(dados, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        missa_id = gerar_sql(dados, OUT_SQL / f"import-{data}.sql")
        sem_yt = [f"{m['titulo']} ({m['momento']})" for m in dados["musicas"] if not m.get("youtube")]
        print(f"OK {data}: {dados['titulo']} — 19 músicas, missa {missa_id}")
        print("   sem youtube:", sem_yt or "nenhuma")
        print("   leituras:", dados["leituras"])

if __name__ == "__main__":
    main()
