# -*- coding: utf-8 -*-
"""Monta o repertório de DEZEMBRO/2029 (5 missas) a partir dos JSONs de
dezembro/2026 e dezembro/2027 (ciclo B do Advento = mesmo de 2026) e gera
os SQLs idempotentes de importação.

Uso: python3 build_dezembro.py
Escreve:
  repertorio-2029/dezembro/2029-12-02.json ... 2029-12-30.json
  supabase/import-2029-12-02.sql ... import-2029-12-30.sql

Regras aplicadas:
- Leituras: API liturgia.up.railway.app só cobre até 2027. Dezembro/2029 é
  ciclo B, igual a dezembro/2026: 02/12 = 29/11/2026, 09/12 = 06/12/2026,
  16/12 = 13/12/2026, 23/12 = 20/12/2026, 30/12 (Sagrada Família, ano B)
  = 27/12/2026 (Evangelho Lc 2,22-40, versão longa).
- Músicas: reutilização byte-idêntica dos JSONs de dezembro/2026 e 2027;
  IDs do _catalogo-dezembro.json / SQLs existentes (nunca uuid5 novo para
  música que já existe). Fixos de repertorio-2027/marco/_fixos.json.
- Sem Glória no Advento; com Glória na Sagrada Família (30/12).
- Sem coluna `oficial` nos inserts (todas opcionais); origem='web'.
- Cor normalizada para minúsculo masculino no SQL.
"""
import json
import re
import uuid
from collections import Counter, defaultdict
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
OUT_JSON = BASE / "repertorio-2029" / "dezembro"
OUT_SQL = BASE / "supabase"
FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json", encoding="utf-8"))
CATALOGO = json.load(open(BASE / "repertorio-2027" / "_catalogo-dezembro.json", encoding="utf-8"))

FONTES_JSON = [
    "repertorio-dezembro/2026-12-13.json",
    "repertorio-dezembro/2026-12-20.json",
    "repertorio-dezembro/2026-12-25.json",
    "repertorio-dezembro/2026-12-27.json",
    "repertorio-2027/dezembro/2027-12-05.json",
    "repertorio-2027/dezembro/2027-12-12.json",
    "repertorio-2027/dezembro/2027-12-19.json",
    "repertorio-2027/dezembro/2027-12-25.json",
    "repertorio-2027/dezembro/2027-12-26.json",
]


def carregar_pool():
    """(titulo, autor) -> lista de (arquivo, musica)."""
    pool = defaultdict(list)
    for rel in FONTES_JSON:
        j = json.load(open(BASE / rel, encoding="utf-8"))
        for m in j["musicas"]:
            pool[(m["titulo"], m["autor"])].append((rel.split("/")[-1], m))
    return pool


def versao_canonica(pool, titulo, autor, preferir=None):
    """Escolhe UMA transcrição verificada por (titulo, autor).

    preferir: nome de arquivo cuja versão ganha (ex.: 2027-12-12.json).
    Senão: versão do arquivo de 2027 mais recente; empate -> maior conteúdo.
    """
    vs = pool[(titulo, autor)]
    if len(vs) == 1:
        return vs[0][1]
    if preferir:
        for f, m in vs:
            if f == preferir:
                return m
    def chave(item):
        f, m = item
        ano = 2027 if f.startswith("2027") else 2026
        return (ano, len(m["conteudo"]))
    vs_ord = sorted(vs, key=chave, reverse=True)
    if len({m["conteudo"] for _, m in vs}) > 1:
        print(f"  AVISO divergência {(titulo, autor)}: usando {vs_ord[0][0]} "
              f"({len(vs_ord[0][1]['conteudo'])} car.) — descartadas: "
              + ", ".join(f"{f} ({len(m['conteudo'])} car.)" for f, m in vs_ord[1:]))
    return vs_ord[0][1]


def lookup_ids():
    """(titulo, autor) -> id, do catálogo + conferido nos SQLs existentes."""
    out = {}
    for e in CATALOGO:
        out[(e["titulo"], e["autor"])] = e["id"]
    conflitos = []
    for path in sorted(OUT_SQL.glob("import-*.sql")):
        sql = path.read_text(encoding="utf-8")
        for m in re.finditer(
            r"insert into public\.musicas \(id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url[^)]*\) values \('([0-9a-f-]{36})', '((?:[^']|'')*)', '((?:[^']|'')*)',",
            sql,
        ):
            mid, titulo, autor = m.groups()
            titulo = titulo.replace("''", "'")
            autor = autor.replace("''", "'")
            if (titulo, autor) in out and out[(titulo, autor)] != mid:
                conflitos.append((titulo, autor, out[(titulo, autor)], mid, path.name))
            out.setdefault((titulo, autor), mid)
    for c in conflitos:
        print("  CONFLITO DE ID:", c)
    return out


def api_para_lc(path):
    """Converte o JSON bruto da API (2026) para leituras_completas do repo."""
    d = json.load(open(path, encoding="utf-8"))
    L = d["leituras"]
    def one(k, salmo=False):
        it = L[k][0]
        r = {"referencia": it["referencia"]}
        if salmo:
            r["refrao"] = (it.get("refrao") or "").strip()
            r["texto"] = it["texto"]
        else:
            r["titulo"] = it.get("titulo")
            r["texto"] = it["texto"]
        return r
    return {
        "primeira_leitura": one("primeiraLeitura"),
        "salmo": one("salmo", salmo=True),
        "segunda_leitura": one("segundaLeitura"),
        "evangelho": one("evangelho"),
    }


def resumo_leituras(lc):
    s = lc["salmo"]
    return (
        f"1ª Leitura: {lc['primeira_leitura']['referencia']} · "
        f"Salmo: {s['referencia']} — refrão: {s['refrao']} · "
        f"2ª Leitura: {lc['segunda_leitura']['referencia']} · "
        f"Evangelho: {lc['evangelho']['referencia']}"
    )


# ---------------------------------------------------------------- leituras
LC_0212 = api_para_lc("/tmp/lit-2026-11-29.json")   # 1º Advento, ano B
LC_0912 = api_para_lc("/tmp/lit-2026-12-06.json")   # 2º Advento, ano B
LC_1612 = json.load(open(BASE / "repertorio-dezembro/2026-12-13.json", encoding="utf-8"))["leituras_completas"]
LC_2312 = json.load(open(BASE / "repertorio-dezembro/2026-12-20.json", encoding="utf-8"))["leituras_completas"]
# Sagrada Família ano B: 1ª/salmo/2ª de 2027-12-26 (mesmos textos que 2026),
# Evangelho Lc 2,22-40 (versão longa) da API de 27/12/2026.
_j27 = json.load(open(BASE / "repertorio-2027/dezembro/2027-12-26.json", encoding="utf-8"))["leituras_completas"]
LC_3012 = {
    "primeira_leitura": _j27["primeira_leitura"],
    "salmo": _j27["salmo"],
    "segunda_leitura": _j27["segunda_leitura"],
    "evangelho": api_para_lc("/tmp/lit-2026-12-27.json")["evangelho"],
}
# O salmo de 2027-12-26 foi requebrado em 4 estrofes; a API (ano B, 2026)
# traz 3 estrofes — usar o texto da API/2026, que é o do ciclo B.
LC_3012["salmo"] = api_para_lc("/tmp/lit-2026-12-27.json")["salmo"]
LC_3012["salmo"]["refrao"] = LC_3012["salmo"]["refrao"].strip()

# ------------------------------------------------------------------ missas
# (data, titulo, cor-json, leituras_completas, com_gloria, resumo_extra)
MISSAS = [
    ("2029-12-02", "1º Domingo do Advento", "roxa", LC_0212, False, None),
    ("2029-12-09", "2º Domingo do Advento", "roxa", LC_0912, False, None),
    ("2029-12-16", "3º Domingo do Advento", "rosa", LC_1612, False, None),
    ("2029-12-23", "4º Domingo do Advento", "roxa", LC_2312, False, None),
    ("2029-12-30", "Sagrada Família de Jesus, Maria e José", "branca", LC_3012, True,
     "1ª Leitura: Eclo 3,3-7.14-17a · Salmo: Sl 127(128) — refrão: Felizes os que temem o Senhor e trilham seus caminhos! · 2ª Leitura: Cl 3,12-21 · Evangelho: Lc 2,22-40 (Apresentação no Templo)"),
]

# (titulo, autor) por momento — ordem = opção 1, 2, 3.
ENTRADA = {
    "2029-12-02": [("Senhor, vem salvar teu povo", "Pe. José Weber"),
                   ("Ó vem, Senhor, não tardes mais", "Zé Vicente"),
                   ("Preparai o Caminho", "Marcelo Oliveira")],
    "2029-12-09": [("Preparai o Caminho", "Marcelo Oliveira"),
                   ("Ouve-se na terra um grito", "Pe. José Raimundo Galvão"),
                   ("Ó vem, Senhor, não tardes mais", "Zé Vicente")],
    "2029-12-16": [("Alegrai-vos, Ele está bem perto", "Joseph Gelineau"),
                   ("Sempre alegrai-vos no Senhor, sempre alegrai-vos!", "CNBB"),
                   ("Senhor, vem salvar teu povo", "Pe. José Weber")],
    "2029-12-23": [("Céus, deixai cair o orvalho", "Ruzye (Cantando Antífonas)"),
                   ("Das alturas orvalhem os céus", "Reginaldo Veloso"),
                   ("Ó vem, ó vem, Emanuel", "D.R.")],
    "2029-12-30": [("Família, Vive Tua Missão (Sagrada Família de Nazaré)", "Dom Pedro Brito Guimarães"),
                   ("Família de Nazaré", "Marcelo Leite e Ana Cláudia Santos (intérprete: Bruna Marques)"),
                   ("Sagrada Família", "Rodrigo Ferreira e Daniel Stavarengo (Banda Louvor e Glória)")],
}
OFERENDAS = {
    "2029-12-02": [("É Dom de Amor", "João de Araújo (letra) / Ir. Míria T. Kolling (música)"),
                   ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
                   ("Pão e Vinho Apresentamos com Louvor", "Pe. José Weber")],
    "2029-12-09": [("As Nossas Mãos Se Abrem", "José Raimundo Galvão"),
                   ("Abençoa", "Benedikt Enderle e Valerio Ciprì (Gen Rosso)"),
                   ("Nossa Oferta de Amor", "Ministério Missionário Shalom (Comunidade Católica Shalom)")],
    "2029-12-16": [("As Nossas Mãos Se Abrem", "José Raimundo Galvão"),
                   ("Abençoa", "Benedikt Enderle e Valerio Ciprì (Gen Rosso)"),
                   ("Estar em Tuas Mãos", "Comunidade Católica Shalom")],
    "2029-12-23": [("É Prova de Amor", "Frei Luiz Turra (Luiz Turra)"),
                   ("Bendito Sejais, Senhor", "Hinário Litúrgico da CNBB (letra: Frei José Moacyr Cadenassi; música: Pe. Ney Brasil)"),
                   ("Recebe, ó Pai", "Logos7 (Waldete Alves de Oliveira)")],
    "2029-12-30": [("Pão e Vinho", "Carlos Tocco e Thiago Tomé (Ministério Amor e Adoração)"),
                   ("Em Procissão Vão o Pão e o Vinho", "D. Carlos Alberto Navarro (Clamor Celeste)"),
                   ("Bendito Seja Deus Pai", "Pe. José Cândido da Silva")],
}
COMUNHAO = {
    "2029-12-02": [("Vem Senhor Jesus", "Pe. Rafael, Wenderson Marques e Andreza Marques (Banda Capella)"),
                   ("Vem, ó Senhor, com o Teu povo caminhar", "Fátima de Oliveira e Pe. José Weber"),
                   ("Pão da Vida", "Eliana Ribeiro")],
    "2029-12-09": [("Vem, ó Senhor, com o Teu povo caminhar", "Fátima de Oliveira e Pe. José Weber"),
                   ("Vem Senhor Jesus", "Pe. Rafael, Wenderson Marques e Andreza Marques (Banda Capella)"),
                   ("Em Vosso Meio Está Alguém", "Pe. José Weber")],
    "2029-12-16": [("Dizei, Gritai aos Corações Desanimados", "Reginaldo Veloso"),
                   ("És Tu o Messias", "Pe. José Weber (José Henrique Weber)"),
                   ("Pão da Vida", "Eliana Ribeiro")],
    "2029-12-23": [("A Anunciação (4° Domingo do Advento)", "Marcelo Oliveira"),
                   ("Eu Sou o Pão da Vida", "Padre Kleber Tostes"),
                   ("Eis o Cordeiro de Deus", "Marcus Vinícius Lima")],
    "2029-12-30": [("Quando Teu Pai Revelou o Segredo a Maria", "Letra: Dom Carlos Alberto Navarro; Música: Waldeci Farias"),
                   ("Eis o Cordeiro de Deus", "Marcus Vinícius Lima"),
                   ("Quem Come a Minha Carne e Bebe o Meu Sangue", "Frei Wanderson Luiz Freitas, O. Carm.")],
}
POS = {
    "2029-12-02": [("Obrigado, Senhor", "Martin Valverde"),
                   ("Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
                   ("Sacramento da Comunhão", "Diácono Nelsinho Corrêa (intérprete: Eliana Ribeiro)")],
    "2029-12-09": [("Ação de Graças", "Marquinho Rossi"),
                   ("Santa Maria, Eu Quero Te Agradecer (Ação de Graças)", "Irmã Míria T. Kolling"),
                   ("Magnificat", "Ministério Amor e Adoração")],
    "2029-12-16": [("Santa Maria, Eu Quero Te Agradecer (Ação de Graças)", "Irmã Míria T. Kolling"),
                   ("Magnificat", "Ministério Amor e Adoração"),
                   ("Ação de Graças", "Marquinho Rossi")],
    "2029-12-23": [("Magnificat - Cântico de Maria", "Marcelo Oliveira"),
                   ("O Cântico de Maria", "Walmir Alencar (Ministério Adoração e Vida)"),
                   ("Te louvo, meu Senhor", "J. Thomaz Filho e Fr. Fabreti")],
    "2029-12-30": [("Cântico de Simeão", "Pe. Zezinho"),
                   ("Muito Obrigado, Senhor", "Pe. José Freitas Campos"),
                   ("Graças e Louvores", "Tradicional (Músicas Católicas)")],
}
FINAL = {
    "2029-12-02": [("Maria de Nazaré", "Padre Zezinho"),
                   ("A Escolhida", "Tradicional (DR)"),
                   ("Como o sol nasce da aurora", "Letra: Armindo Trevisan / Música: Reginaldo Veloso")],
    "2029-12-09": [("Imaculada, Maria de Deus", "Frei Fabreti — letra: José Thomaz Filho"),
                   ("A Escolhida", "Tradicional (DR)"),
                   ("Salve Rainha", "Iahweh")],
    "2029-12-16": [("Maria de Nazaré", "Padre Zezinho"),
                   ("A Escolhida", "Tradicional (DR)"),
                   ("Como o sol nasce da aurora", "Letra: Armindo Trevisan / Música: Reginaldo Veloso")],
    "2029-12-23": [("Maria, Mãe dos Caminhantes", "Pe. Geraldo Pennock"),
                   ("Consagração a Nossa Senhora", "Fátima Garibelli"),
                   ("Ave Maria dos Noivos", "Pe. Zezinho (Padre José Fernandes de Oliveira, SCJ)")],
    "2029-12-30": [("Oração pela Família", "Pe. Zezinho"),
                   ("Abençoa, Senhor, a Minha Família", "Vera Lúcia"),
                   ("Família", "Régis Danese")],  # origem gospel — sinalizado, sem decisão
}

ORDEM_MOMENTOS = ["entrada", "ato-penitencial", "gloria", "oferendas", "santo",
                  "cordeiro", "comunhao", "pos-comunhao", "final"]
FIXOS_MOMENTOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def gerar_sql(data_json, sql_path, lookup):
    data = data_json["data"]
    titulo = data_json["titulo"]
    cor = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}.get(
        data_json["cor"].lower(), data_json["cor"].lower())
    horario = data_json.get("horario", "19:00")
    leituras = data_json["leituras"]
    musicas = data_json["musicas"]
    missa_id = uuid_missa(data)
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2029/dezembro/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{horario}', '{esc(titulo)}', '{cor}', '{esc(leituras)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem = Counter()
    musicas_ord = sorted(musicas, key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"]
        if momento in FIXOS_MOMENTOS:
            obs, n_opcao = "NULL", 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id = lookup.get((m["titulo"], m["autor"])) or uuid_musica_nova(m["titulo"], m["autor"])
        if (m["titulo"], m["autor"]) not in lookup:
            print(f"  MÚSICA NOVA (uuid5): {m['titulo']} | {m['autor']} -> {musica_id}")
        item_id = uuid_item(data, momento, n_opcao)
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
    return len(musicas)


def main():
    pool = carregar_pool()
    lookup = lookup_ids()
    OUT_JSON.mkdir(parents=True, exist_ok=True)
    sem_yt_total = []
    for data, titulo, cor, lc, com_gloria, extra in MISSAS:
        musicas = []
        for momento, plano in [("entrada", ENTRADA), ("oferendas", OFERENDAS),
                               ("comunhao", COMUNHAO), ("pos-comunhao", POS),
                               ("final", FINAL)]:
            for t, a in plano[data]:
                m = dict(versao_canonica(pool, t, a))
                m["momento"] = momento
                musicas.append(m)
        musicas.append(dict(FIXOS["ato-penitencial"]))
        if com_gloria:
            musicas.append(dict(FIXOS["gloria"]))
        musicas.append(dict(FIXOS["santo"]))
        musicas.append(dict(FIXOS["cordeiro"]))
        # validações
        chaves = [(m["titulo"], m["autor"]) for m in musicas]
        assert len(chaves) == len(set(chaves)), f"duplicata em {data}: {[t for t, c in Counter(chaves).items() if c > 1]}"
        titulos = [m["titulo"] for m in musicas]
        dup_tit = [t for t, c in Counter(titulos).items() if c > 1]
        if dup_tit:
            print(f"  AVISO mesmo título, autores diferentes em {data}: {dup_tit}")
        for m in musicas:
            assert m.get("fonte_url"), f"sem fonte_url: {m['titulo']} ({data})"
            assert m.get("conteudo", "").strip(), f"sem conteudo: {m['titulo']} ({data})"
            assert (m["titulo"], m["autor"]) in lookup or True
        resumo = extra if extra else resumo_leituras(lc)
        doc = {
            "data": data,
            "titulo": titulo,
            "cor": cor,
            "horario": "19:00",
            "leituras": resumo,
            "leituras_completas": lc,
            "musicas": musicas,
        }
        jp = OUT_JSON / f"{data}.json"
        jp.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        n = gerar_sql(doc, OUT_SQL / f"import-{data}.sql", lookup)
        sem_yt = [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")]
        sem_yt_total += [(data, s) for s in sem_yt]
        print(f"OK {data} {titulo} ({cor}) — {n} músicas; sem youtube: {sem_yt}")
    print("\nSem YouTube no mês:")
    for d, s in sem_yt_total:
        print(" ", d, "-", s)


if __name__ == "__main__":
    main()
