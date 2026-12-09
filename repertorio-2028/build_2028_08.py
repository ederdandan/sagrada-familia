# -*- coding: utf-8 -*-
"""Monta os JSONs e SQLs de agosto/2028 (repertório Ministério Sagrada Família).

Fontes:
- Leituras: API liturgia.up.railway.app NÃO tem 2028; usam-se as respostas
  da API para as mesmas celebrações/domingos do ano C em 2025
  (repertorio-2028/agosto/api-2025-08-*.json), conferidas contra o lecionário:
  Transfiguração (Dn 7 / 2Pd 1 / Lc 9,28b-36), 19º TC (Sb 18 / Hb 11 /
  Lc 12,32-48), Assunção (Ap 11,19a;12,1-6a.10ab / 1Cor 15,20-27a /
  Lc 1,39-56), 21º TC (Is 66 / Hb 12 / Lc 13,22-30).
  Títulos/cores conferidos com js/liturgy.js (diaLiturgico) e com a API 2025.
- Músicas: objetos EXATOS do lookup SQL de dez/2026+2027
  (supabase/import-dezembro-2026-*.sql + import-2027-*.sql), ou seja,
  conteúdo byte-idêntico ao já importado; id reutilizado. NUNCA meses-irmãos
  de 2028/2029 (outros agentes escrevendo em paralelo).
- Exceção: 'Vem, Vem, Vem, Espírito Santo' (Lara Gaya) usa a versão de
  maio/2027 (1018 caracteres, id 926a760c), NUNCA a simplificada de março
  (621 caracteres, id a8628c57).
- Fixos de repertorio-2027/marco/_fixos.json, byte a byte.
- SQL: sem coluna 'oficial'; cor minúscula no masculino; origem='web'.

Uso: python3 build_2028_08.py [--sql]  (gera JSONs; com --sql gera os SQLs)
"""
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path("/home/hatch/workspace/ministerio-sagrada-familia")
DIR = BASE / "repertorio-2028" / "agosto"
SQLDIR = BASE / "supabase"
FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json", encoding="utf-8"))
LOOKUP = json.load(open(BASE / "repertorio-2028" / "_lookup-sql-2026-2027.json", encoding="utf-8"))

# (titulo, autor) -> (momento) — ordem: opção 1, 2, 3.
PLANO = {
    "2028-08-06": {
        "entrada": [
            ("Transfigurado", "Marcelo Oliveira — letra: Missal Romano"),
            ("O Senhor É Minha Luz", "Pe. Jocy Rodrigues"),
            ("Reunidos Aqui", "Católica Jovem"),
        ],
        "oferendas": [
            ("Pão e Vinho Apresentamos com Louvor", "Pe. José Weber"),
            ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
            ("É Dom de Amor", "João de Araújo (letra) / Ir. Míria T. Kolling (música)"),
        ],
        "comunhao": [
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
            ("Vem, ó Senhor, com o Teu povo caminhar", "Fátima de Oliveira e Pe. José Weber"),
            ("Eis Jesus, o Pão da Vida", "Músicas Católicas"),
        ],
        "pos-comunhao": [
            ("Obrigado, Senhor", "Martin Valverde"),
            ("Em Tudo Dai Graças", "Ministério Santo Sopro"),
            ("Te Amarei, Senhor", "Pe. Zezinho"),
        ],
        "final": [
            ("Hoje É Tempo de Louvar a Deus", "Mons. Jonas Abib"),
            ("Quando Jesus Passar", "Pe. Zezinho"),
            ("Um Novo Caminho", "Adair Bertoni"),
        ],
    },
    "2028-08-13": {
        "entrada": [
            ("Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
            ("A Barca (Pescador de Homens)", "Cesáreo Gabarain"),
            ("Fala, Senhor, que Teu Servo Escuta", "Reinaldo Cordeiro"),
        ],
        "oferendas": [
            ("Tomai, Senhor", "Maria do Rosário"),
            ("Daqui do Meu Lugar", "Pe. Zezinho"),
            ("De Mãos Estendidas", "Coral Palestrina"),
        ],
        "comunhao": [
            ("Quem Come a Minha Carne e Bebe o Meu Sangue", "Frei Wanderson Luiz Freitas, O. Carm."),
            ("Vem Comigo à Minha Mesa", "J. Thomaz Filho (letra) / Ir. Míria T. Kolling (música)"),
            ("Pão da Vida", "Eliana Ribeiro"),
        ],
        "pos-comunhao": [
            ("Graças, Pai", "Pe. Fábio de Melo"),
            ("Continua, Senhor", "Pe. Zezinho"),
            ("Cântico de Simeão", "Pe. Zezinho"),
        ],
        "final": [
            ("Vem, Vem Louvar", "Arlene Hosea / Karter / Pe. Joãozinho, scj"),
            ("Envia, Senhor, Operários para a Messe", "Músicas Católicas"),
            ("Eu Confio em Vós", "Pe. Reginaldo Manzotti"),
        ],
    },
    "2028-08-20": {
        "entrada": [
            ("Ó Mãe do Redentor", "Pe. José Weber"),
            ("A Escolhida", "Tradicional (DR)"),
            ("Maria, Mãe da Igreja", "Rafael Porto"),
        ],
        "oferendas": [
            ("Minha Oferta", "Elisabete do Prado"),
            ("Nossa Oferta", "Comunidade Católica Shalom"),
            ("Um Coração para Amar", "Pe. Zezinho"),
        ],
        "comunhao": [
            ("Magnificat", "Ministério Amor e Adoração"),
            ("O Cântico de Maria", "Walmir Alencar (Ministério Adoração e Vida)"),
            ("Magnificat - Cântico de Maria", "Marcelo Oliveira"),
        ],
        "pos-comunhao": [
            ("Santa Maria, Eu Quero Te Agradecer (Ação de Graças)", "Irmã Míria T. Kolling"),
            ("Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
            ("Bendize, Ó Minha Alma, ao Senhor", "Cantando a Santa Missa"),
        ],
        "final": [
            ("Mãe do Céu Morena", "Pe. Zezinho"),
            ("Imaculada, Maria de Deus", "Frei Fabreti — letra: José Thomaz Filho"),
            ("Maria de Nazaré", "Padre Zezinho"),
        ],
    },
    "2028-08-27": {
        "entrada": [
            ("Vem e Segue-me", "Gen Rosso"),
            ("Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
            ("Tua Palavra", "Pe. Zezinho, SCJ"),
        ],
        "oferendas": [
            ("Em Tuas Mãos", "Comunidade Católica Palavra Viva"),
            ("Ofertório", "Maria do Rosário"),
            ("Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
        ],
        "comunhao": [
            ("A Quem Iremos, Senhor?", "Pe. José Weber"),
            ("É Bom Estarmos Juntos", "Ir. Míria T. Kolling"),
            ("Vós Sois o Caminho, a Verdade e a Vida", "Pe. Arcanjo Vigne"),
        ],
        "pos-comunhao": [
            ("A Voz do Meu Senhor", "Pe. Zezinho"),
            ("Em Teu Altar", "Walmir Alencar / Rodrigo Pires"),
            ("Cantai ao Senhor", "Vaninha"),
        ],
        "final": [
            ("Vem, Vem, Vem, Espírito Santo", "Lara Gaya"),
            ("Ide por Todo o Mundo", "Renato Caron"),
            ("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
        ],
    },
}

# Títulos/cores conforme js/liturgy.js (diaLiturgico) para 2028.
TITULOS = {
    "2028-08-06": ("Transfiguração do Senhor", "branco"),
    "2028-08-13": ("19º Domingo do Tempo Comum", "verde"),
    "2028-08-20": ("Assunção de Nossa Senhora", "branco"),
    "2028-08-27": ("21º Domingo do Tempo Comum", "verde"),
}

# API 2025 (ano C) correspondente a cada missa de 2028.
API_FONTE = {
    "2028-08-06": "api-2025-08-06.json",  # Transfiguração
    "2028-08-13": "api-2025-08-10.json",  # 19º TC ano C
    "2028-08-20": "api-2025-08-17.json",  # Assunção (domingo)
    "2028-08-27": "api-2025-08-24.json",  # 21º TC ano C
}

ORDEM_MOMENTOS = ["entrada", "ato-penitencial", "gloria", "oferendas",
                  "santo", "cordeiro", "comunhao", "pos-comunhao", "final"]


def normalizar_ref(ref):
    """Tira só os espaços após , ; . ('Dn 7, 9-10. 13-14' -> 'Dn 7,9-10.13-14');
    mantém o espaço entre o livro e o capítulo ('Sl 96')."""
    return re.sub(r"(?<=[,;.]) ", "", ref)


def leituras(data):
    api = json.load(open(DIR / API_FONTE[data], encoding="utf-8"))
    L = api["leituras"]
    assert L["extras"] == [], (data, "extras na API")
    p = L["primeiraLeitura"][0]
    s = L["salmo"][0]
    # Transfiguração: a API põe a 2ª leitura (2Pd) em primeiraLeitura[1].
    if data == "2028-08-06":
        assert len(L["primeiraLeitura"]) == 2, "Transfiguração sem 2Pd em primeiraLeitura[1]"
        assert L["segundaLeitura"] == [], "Transfiguração com segundaLeitura separada?"
        g = L["primeiraLeitura"][1]
    else:
        g = L["segundaLeitura"][0]
    e = L["evangelho"][0]
    # Referências: normalização de espaços; Assunção usa a forma completa do
    # lecionário (texto idêntico ao da API 2027-08-15, conferido byte a byte).
    refs = {
        "p": normalizar_ref(p["referencia"]),
        "s": normalizar_ref(s["referencia"]),
        "g": normalizar_ref(g["referencia"]),
        "e": normalizar_ref(e["referencia"]),
    }
    if data == "2028-08-20":
        refs["p"] = "Ap 11,19a;12,1-6a.10ab"
        refs["s"] = "Sl 44(45),10bc.11.12ab.16 (R. 10b)"
    titulo_ev = e["titulo"].replace("\u2720", "").replace("\u271d", "").replace("\xa0", " ").strip()
    titulo_ev = " ".join(titulo_ev.split())
    resumo = (f"1ª Leitura: {refs['p']} · Salmo: {refs['s']} — refrão: {s['refrao']} "
              f"· 2ª Leitura: {refs['g']} · Evangelho: {refs['e']}")
    completas = {
        "primeira_leitura": {"referencia": refs["p"], "titulo": p["titulo"], "texto": p["texto"]},
        "salmo": {"referencia": refs["s"], "refrao": s["refrao"], "texto": s["texto"]},
        "segunda_leitura": {"referencia": refs["g"], "titulo": g["titulo"], "texto": g["texto"]},
        "evangelho": {"referencia": refs["e"], "titulo": titulo_ev, "texto": e["texto"]},
    }
    return api, resumo, completas


def musica_de(titulo, autor):
    """Objeto da música a partir do lookup SQL (dez/2026+2027)."""
    key = f"{titulo}||{autor}"
    if key == "Vem, Vem, Vem, Espírito Santo||Lara Gaya":
        # Versão de maio/2027 (1018 caracteres), id 926a760c — NUNCA a de março.
        rec = dict(LOOKUP[key])
        sql_maio = (SQLDIR / "import-2027-05-16.sql").read_text(encoding="utf-8")
        assert "926a760c-fa44-518c-bf2c-2f2f7fa69841" in sql_maio
        m = json.load(open(BASE / "repertorio-2027" / "maio" / "2027-05-16.json", encoding="utf-8"))
        for mm in m["musicas"]:
            if mm["titulo"] == titulo and mm["autor"] == autor:
                assert len(mm["conteudo"]) == 1018, len(mm["conteudo"])
                return {"titulo": titulo, "autor": autor, "tom": mm["tom"],
                        "youtube": mm["youtube"], "fonte": mm["fonte"],
                        "fonte_url": mm["fonte_url"], "conteudo": mm["conteudo"],
                        "_id": "926a760c-fa44-518c-bf2c-2f2f7fa69841"}
        raise SystemExit("maio/2027 sem Vem, Vem, Vem, Espírito Santo")
    if key not in LOOKUP:
        raise SystemExit(f"FALTA NO LOOKUP SQL: {key!r}")
    r = LOOKUP[key]
    return {"titulo": titulo, "autor": autor, "tom": r["tom"],
            "youtube": r["youtube"], "fonte": r["fonte"],
            "fonte_url": r["fonte_url"], "conteudo": r["conteudo"],
            "_id": r["id"]}


def musica_id(titulo, autor):
    return musica_de(titulo, autor)["_id"]


def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def main():
    gerar_sql = "--sql" in sys.argv
    for data, momentos in PLANO.items():
        titulo, cor = TITULOS[data]
        api, resumo, completas = leituras(data)
        assert api["cor"].lower() == cor, (data, api["cor"], cor)
        musicas = []
        for momento in ORDEM_MOMENTOS:
            if momento in FIXOS:
                fm = dict(FIXOS[momento])
                fkey = f"{fm['titulo']}||{fm['autor']}"
                assert fkey in LOOKUP, f"fixo fora do lookup: {fkey}"
                fm["_id"] = LOOKUP[fkey]["id"]
                musicas.append(fm)
            else:
                for t, a in momentos[momento]:
                    m = musica_de(t, a)
                    m["momento"] = momento
                    musicas.append(m)
        cont = Counter(m["momento"] for m in musicas)
        assert len(musicas) == 19, (data, len(musicas))
        assert cont["entrada"] == cont["oferendas"] == cont["comunhao"] == cont["pos-comunhao"] == cont["final"] == 3, (data, cont)
        assert cont["ato-penitencial"] == cont["gloria"] == cont["santo"] == cont["cordeiro"] == 1, (data, cont)
        tit = [m["titulo"] for m in musicas]
        assert len(tit) == len(set(tit)), (data, "título duplicado na missa")
        for m in musicas:
            assert m.get("fonte_url"), (data, m["titulo"], "sem fonte_url")
            assert m["conteudo"].startswith("Tom: "), (data, m["titulo"], "conteúdo sem Tom:")
        out = {"data": data, "titulo": titulo, "cor": cor, "horario": "19:00",
               "leituras": resumo, "leituras_completas": completas,
               "musicas": [{k: v for k, v in m.items() if k != "_id"} for m in musicas]}
        path = DIR / f"{data}.json"
        path.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        sem_yt = [m["titulo"] for m in musicas if not m.get("youtube")]
        print(f"OK {data} — {titulo} ({cor}): 19 músicas, sem youtube: {sem_yt}")
        if gerar_sql:
            gerar_sql_arquivo(data, titulo, cor, resumo, musicas)


def gerar_sql_arquivo(data, titulo, cor, resumo, musicas):
    missa_id = uuid_missa(data)
    linhas = [f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
               f"-- Gerado de repertorio-2028/agosto/{data}.json. Idempotente: pode rodar de novo.",
               "begin;",
               f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '19:00', '{esc(titulo)}', '{cor}', '{esc(resumo)}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"]
    contagem = Counter()
    musicas_ord = sorted(musicas, key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"]
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem[momento] += 1
            n_opcao = contagem[momento]
            obs = f"'Opção {n_opcao}'"
        musica_id = m["_id"]
        item_id = uuid_item(data, momento, n_opcao)
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('{musica_id}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', '{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;")
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('{item_id}', '{missa_id}', '{momento}', {posicao}, '{musica_id}', '{esc(m['tom'])}', 0, {obs}) on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;")
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas)}")
    sql_path = SQLDIR / f"import-{data}.sql"
    sql_path.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"   SQL {sql_path.name}: {len(musicas)} músicas, missa {missa_id}")


if __name__ == "__main__":
    main()
