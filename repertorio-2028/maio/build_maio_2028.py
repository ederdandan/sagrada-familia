# -*- coding: utf-8 -*-
"""Monta o repertório de MAIO/2028 (4 missas) no formato de dezembro/2026
e março/2027, e gera os SQLs idempotentes de importação.

Leituras: a API https://liturgia.up.railway.app/v2/ NÃO tem dados de 2028
(retorna erro para qualquer data de 2028 e de 2029). 2028 é ano C, igual
a 2025, então as leituras foram buscadas na API para os domingos
correspondentes de 2025 (mesmo ciclo, mesmo lecionário) e salvas em
api-2028-05-*.json (o campo "data" dentro do arquivo é o de 2025):
  07/05/2028 4º Páscoa  <- 11/05/2025
  14/05/2028 5º Páscoa  <- 18/05/2025
  21/05/2028 6º Páscoa  <- 25/05/2025
  28/05/2028 Ascensão   <- 01/06/2025
Títulos/cores conferidos ainda com js/liturgy.js (Páscoa 2028 = 16/04,
Ascensão = P+42 = 28/05, ciclo C). As referências seguem a convenção de
2027: sem espaços depois da vírgula ("At 1,1-11"); textos copiados da
API verbatim (só "✠ " removido do título do evangelho e "são João" ->
"São João" no título da 2ª leitura). Quando a API oferece 2 segundas
leituras, usa-se a primeira (Ef 1,17-23 na Ascensão, como em 2027).

Músicas: copiadas VERBATIM dos JSONs de 2026/2027 indicados na tabela
ESPEC (nada transcrito à mão). Os 4 cantos fixos vêm de
repertorio-2027/marco/_fixos.json byte a byte.
"Vem, Vem, Vem, Espírito Santo" (Lara Gaya) usa a versão de maio/2027
(2027-05-16.json, 1018 caracteres), NUNCA a simplificada de março/2027.

IDs (regras de 2028):
- missa: uuid5(DNS, 'missa:<data>'); item: uuid5(DNS,
  'item:<data>:<momento>:<n>') (n = nº da opção no momento; fixos usam 1)
- musica: reutiliza o id da ocorrência MAIS ANTIGA quando (titulo, autor,
  conteudo) já existe nos SQLs de dezembro/2026 ou de 2027 (lookup por
  conteúdo, não só por (titulo, autor)); música nova usa
  uuid5(DNS, 'musica:<titulo>|<autor>') — com sufixo sha1 do conteúdo
  se esse uuid já existir no repo com conteúdo diferente (precedente do
  canonizar_ids.py de 2027). Base de reuso: SÓ 2026/2027 + o próprio mês;
  NUNCA meses-irmãos de 2028.
- missa_itens NÃO tem coluna `oficial` (todas opcionais); origem='web';
  cor em minúsculas no masculino ('branco' etc.).

Uso: python3 build_maio_2028.py   (gera os 4 JSONs e os 4 SQLs)
"""
import copy
import hashlib
import json
import re
import sys
import uuid
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent  # workspace/ministerio-sagrada-familia
OUT_JSON = BASE / "repertorio-2028" / "maio"
OUT_SQL = BASE / "supabase"
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
ORDEM_MOMENTOS = [
    "entrada", "ato-penitencial", "gloria", "oferendas", "santo",
    "cordeiro", "comunhao", "pos-comunhao", "final",
]
CORES_SQL = {"branco", "verde", "roxo", "vermelho", "rosa"}
NORM_COR = {
    "branca": "branco", "Branca": "branco", "Branco": "branco",
    "roxa": "roxo", "Roxa": "roxo", "Roxo": "roxo",
    "vermelha": "vermelho", "Vermelha": "vermelho", "Vermelho": "vermelho",
    "Verde": "verde", "Rosa": "rosa",
}

# (arquivo-fonte em repertorio-2027 ou repertorio-dezembro, titulo, autor)
ESPEC = {
    "2028-05-07": [  # 4º Domingo da Páscoa (Bom Pastor)
        ("marco/2027-03-28.json", "Cristo Ressuscitou", "Mirna Lopez", "entrada"),
        ("marco/2027-03-28.json", "O Senhor Ressurgiu", "Pe. Ney Brasil", "entrada"),
        ("abril/2027-04-25.json", "Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib", "entrada"),
        ("marco/2027-03-28.json", "As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur", "oferendas"),
        ("marco/2027-03-28.json", "A Terra, Apavorada, Emudeceu", "Frei Joel Postma", "oferendas"),
        ("marco/2027-03-28.json", "Bendito Sejas, Ó Rei da Glória", "Pe. José Cândido da Silva", "oferendas"),
        ("abril/2027-04-18.json", "Eu Sou o Bom Pastor", "Frei Wanderson Luiz Freitas", "comunhao"),
        ("abril/2027-04-18.json", "O Senhor é o meu pastor", "Daiana Máximo — letra: Lecionário", "comunhao"),
        ("marco/2027-03-28.json", "Fica Conosco, Senhor", "Pe. João Carlos", "comunhao"),
        ("abril/2027-04-18.json", "O Senhor É Meu Pastor (Salmo 23)", "Chamados a Viver", "pos-comunhao"),
        ("marco/2027-03-28.json", "Na Verdade o Cristo Ressuscitou", "Marcelo Oliveira", "pos-comunhao"),
        ("marco/2027-03-28.json", "O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva", "pos-comunhao"),
        ("marco/2027-03-28.json", "Este é o Dia do Senhor", "Pe. Geraldo Pennock", "final"),
        ("marco/2027-03-28.json", "Ide por Todo o Mundo", "Renato Caron", "final"),
        ("marco/2027-03-28.json", "Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock", "final"),
    ],
    "2028-05-14": [  # 5º Domingo da Páscoa (mandamento novo)
        ("maio/2027-05-02.json", "Amai-vos", "Marcos Pavan", "entrada"),
        ("maio/2027-05-02.json", "Deus é Amor", "Pe. Ezequiel Dal Pozzo", "entrada"),
        ("marco/2027-03-28.json", "Ressuscitou", "Músicas Católicas", "entrada"),
        ("maio/2027-05-02.json", "Oferta de Amor", "Willen Soares", "oferendas"),
        ("maio/2027-05-02.json", "Nossa Oferta de Amor", "Comunidade Católica Shalom", "oferendas"),
        ("maio/2027-05-02.json", "Recebe, Senhor, sobre Este Altar", "Wodson Mota", "oferendas"),
        ("maio/2027-05-02.json", "Permanecei em Mim", "Ney Brasil", "comunhao"),
        ("maio/2027-05-02.json", "Eu Sou a Videira", "CNBB", "comunhao"),
        ("maio/2027-05-02.json", "Pão da Vida", "Músicas Católicas", "comunhao"),
        ("maio/2027-05-30.json", "Amar como Jesus Amou", "Pe. Zezinho", "pos-comunhao"),
        ("maio/2027-05-02.json", "Vem, Espírito Santo", "Comunidade Católica Shalom", "pos-comunhao"),
        ("marco/2027-03-28.json", "Procurais a Jesus de Nazaré?", "Paulo Neto", "pos-comunhao"),
        ("maio/2027-05-02.json", "Ide Anunciai", "Eliana Ribeiro", "final"),
        ("maio/2027-05-02.json", "Anunciamos o Rei", "Comunidade Palavra Viva", "final"),
        ("maio/2027-05-30.json", "Sal da Terra", "Pe. Zezinho", "final"),
    ],
    "2028-05-21": [  # 6º Domingo da Páscoa (Espírito Santo prometido)
        ("maio/2027-05-16.json", "Vem Espírito Santo", "Eliana Ribeiro", "entrada"),
        ("maio/2027-05-16.json", "Vem, Espírito Santo Vem", "Comunidade Missões", "entrada"),
        ("maio/2027-05-16.json", "Divino Espírito Santo", "Músicas Católicas", "entrada"),
        ("maio/2027-05-16.json", "Bendito Sejas, Senhor Deus", "Maria de Fátima Oliveira / Giovani Rodrigues", "oferendas"),
        ("maio/2027-05-16.json", "Que Irá Se Tornar Para Nós", "Walberto Giordano", "oferendas"),
        ("maio/2027-05-16.json", "Bendito Seja Deus Pai", "Pe. José Cândido da Silva", "oferendas"),
        ("maio/2027-05-16.json", "Todos Ficaram Cheios do Espírito Santo", "Frei Joel Postma", "comunhao"),
        ("maio/2027-05-16.json", "Vem Espírito Santo", "Cláudio Castro", "comunhao"),
        ("marco/2027-03-28.json", "Celebremos Nossa Páscoa", "Coral Palestrina", "comunhao"),
        ("maio/2027-05-16.json", "Vem, Vem, Vem, Espírito Santo", "Lara Gaya", "pos-comunhao"),
        ("maio/2027-05-16.json", "Fortalecei-me, Ó Espírito Santo", "Santo Agostinho", "pos-comunhao"),
        ("maio/2027-05-16.json", "Vem Espírito Santo", "Laércio Oliveira", "pos-comunhao"),
        ("maio/2027-05-16.json", "Ide e Anunciai a Meus Irmãos", "Caminho Neocatecumenal", "final"),
        ("maio/2027-05-16.json", "Um Só Corpo", "Comunidade Católica Shalom", "final"),
        ("maio/2027-05-16.json", "Vem Espírito Santo", "Wellington de Moraes", "final"),
    ],
    "2028-05-28": [  # Ascensão do Senhor
        ("maio/2027-05-09.json", "Aleluia! Batei Palmas, Povos Todos", "Jocy Rodrigues / Ronaldo Pelaquim", "entrada"),
        ("maio/2027-05-09.json", "O Senhor Subiu ao Céu", "Marcus Vinícius Lima", "entrada"),
        ("maio/2027-05-09.json", "Não Fiqueis Tristes", "Pe. José Pedro Martins", "entrada"),
        ("maio/2027-05-09.json", "Eis a Procissão", "Reginaldo Veloso", "oferendas"),
        ("maio/2027-05-09.json", "Cristo Ressuscitou, o Sertão Se Abriu em Flor", "Reginaldo Veloso", "oferendas"),
        ("maio/2027-05-09.json", "Recebe, Ó Pai, Esta Nossa Oblação", "Almery Bezerra", "oferendas"),
        ("maio/2027-05-09.json", "O Senhor Subiu ao Céu", "Reginaldo Veloso", "comunhao"),
        ("maio/2027-05-09.json", "Tu Nos Atraíste", "Nicodemos Costa / Cristiano Pinheiro / Leonardo Biondo / Wilde Fabio / Leozany / Fernando Martins", "comunhao"),
        ("maio/2027-05-09.json", "Eu Parti, Mas Não Vos Deixo", "Fr. José Moacyr Cadenassi / Pe. Ney Brasil", "comunhao"),
        ("maio/2027-05-09.json", "Diante do Rei", "Walmir Alencar", "pos-comunhao"),
        ("marco/2027-03-28.json", "O Cristo Venceu, Aleluia!", "Pe. José Cândido da Silva", "pos-comunhao"),
        ("marco/2027-03-28.json", "Na Verdade o Cristo Ressuscitou", "Marcelo Oliveira", "pos-comunhao"),
        ("marco/2027-03-28.json", "Ide por Todo o Mundo", "Renato Caron", "final"),
        ("maio/2027-05-09.json", "Anunciaremos Teu Reino", "Pe. José Weber / Cristóbal Halffter", "final"),
        ("junho/2027-06-13.json", "Ide Pelo Mundo", "Pe. José Cândido da Silva", "final"),
    ],
}

TITULOS = {
    "2028-05-07": "4º Domingo da Páscoa",
    "2028-05-14": "5º Domingo da Páscoa",
    "2028-05-21": "6º Domingo da Páscoa",
    "2028-05-28": "Ascensão do Senhor",
}


def norm_ref(ref):
    return ref.replace(", ", ",").replace(" ;", ";").replace("; ", ";")


def norm_titulo(t):
    t = t.replace("✠ ", "").replace("✠", "")
    t = t.replace("de são João", "de São João")
    return t.strip()


def leituras_de(api_path):
    """API (2025, ciclo C) -> (leituras_resumo, leituras_completas)."""
    api = json.loads(Path(api_path).read_text(encoding="utf-8"))
    L = api["leituras"]

    def first(v):
        return v[0] if isinstance(v, list) else v

    p1 = first(L["primeiraLeitura"])
    sal = first(L["salmo"])
    p2 = first(L["segundaLeitura"])  # 1ª opção quando há duas
    ev = first(L["evangelho"])
    resumo = (
        f"1ª Leitura: {norm_ref(p1['referencia'])}"
        f" · Salmo: {norm_ref(sal['referencia'])} — refrão: {sal['refrao']}"
        f" · 2ª Leitura: {norm_ref(p2['referencia'])}"
        f" · Evangelho: {norm_ref(ev['referencia'])}"
    )
    completas = {
        "primeira_leitura": {
            "referencia": norm_ref(p1["referencia"]),
            "titulo": norm_titulo(p1["titulo"]),
            "texto": p1["texto"],
        },
        "salmo": {
            "referencia": norm_ref(sal["referencia"]),
            "refrao": sal["refrao"],
            "texto": sal["texto"],
        },
        "segunda_leitura": {
            "referencia": norm_ref(p2["referencia"]),
            "titulo": norm_titulo(p2["titulo"]),
            "texto": p2["texto"],
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": norm_titulo(ev["titulo"]),
            "texto": ev["texto"],
        },
    }
    return resumo, completas, api["liturgia"], api["cor"]


def carregar_musica(fonte, titulo, autor, momento):
    base = BASE / "repertorio-2027" if fonte.split("/")[0] in {
        "janeiro", "fevereiro", "marco", "abril", "maio", "junho", "julho",
        "agosto", "setembro", "outubro", "novembro", "dezembro",
    } else BASE / "repertorio-dezembro"
    d = json.loads((base / fonte).read_text(encoding="utf-8"))
    missas = d if isinstance(d, list) else [d]
    for mm in missas:
        for m in mm.get("musicas", []):
            if (m["titulo"], m["autor"], m["momento"]) == (titulo, autor, momento):
                return copy.deepcopy(m)
    raise SystemExit(f"MÚSICA NÃO ACHADA: {fonte} | {titulo} | {autor} | {momento}")


def montar_json(data):
    api_path = OUT_JSON / f"api-{data}.json"
    resumo, completas, titulo_api, cor_api = leituras_de(api_path)
    titulo = TITULOS[data]
    assert titulo in titulo_api, (titulo, titulo_api)
    assert NORM_COR.get(cor_api, cor_api.lower()) == "branco", cor_api
    fixos = json.loads((BASE / "repertorio-2027" / "marco" / "_fixos.json").read_text(encoding="utf-8"))
    musicas = []
    for fonte, titulo_m, autor, momento in ESPEC[data]:
        musicas.append(carregar_musica(fonte, titulo_m, autor, momento))
    # ordem do JSON-modelo (2027-03-28): entrada, ato, gloria, santo,
    # cordeiro, oferendas, comunhao, pos-comunhao, final
    ordem_json = ["entrada", "ato-penitencial", "gloria", "santo", "cordeiro",
                  "oferendas", "comunhao", "pos-comunhao", "final"]
    seq = []
    for mom in ordem_json:
        if mom in FIXOS:
            seq.append(copy.deepcopy(fixos[mom]))
        else:
            seq.extend([m for m in musicas if m["momento"] == mom])
    assert len(seq) == 19, (data, len(seq))
    doc = {
        "data": data,
        "titulo": titulo,
        "cor": "branca",
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": completas,
        "musicas": seq,
    }
    path = OUT_JSON / f"{data}.json"
    path.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return doc


# ------------------------------------------------------------------ SQL
def esc(s):
    return (s or "").replace("'", "''")


def uuid_missa(data):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"missa:{data}"))


def uuid_item(data, momento, n):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"item:{data}:{momento}:{n}"))


def uuid_musica_nova(titulo, autor):
    return str(uuid.uuid5(uuid.NAMESPACE_DNS, f"musica:{titulo}|{autor}"))


def _separar_valores(s):
    vals, cur, i, inq = [], [], 0, False
    while i < len(s):
        c = s[i]
        if inq:
            if c == "'":
                if i + 1 < len(s) and s[i + 1] == "'":
                    cur.append("'")
                    i += 2
                    continue
                inq = False
                i += 1
                continue
            cur.append(c)
            i += 1
            continue
        if c == "'":
            inq = True
            i += 1
            continue
        if c == ",":
            vals.append("".join(cur).strip())
            cur = []
            i += 1
            continue
        cur.append(c)
        i += 1
    vals.append("".join(cur).strip())
    return vals


def _musicas_de_sql(path):
    sql = Path(path).read_text(encoding="utf-8")
    out = []
    for m in re.finditer(r"insert into public\.musicas \(([^)]*)\) values \(", sql):
        cols = [c.strip() for c in m.group(1).split(",")]
        j, depth, inq = m.end(), 1, False
        while j < len(sql):
            c = sql[j]
            if inq:
                if c == "'":
                    if j + 1 < len(sql) and sql[j + 1] == "'":
                        j += 2
                        continue
                    inq = False
            else:
                if c == "'":
                    inq = True
                elif c == "(":
                    depth += 1
                elif c == ")":
                    depth -= 1
                    if depth == 0:
                        break
            j += 1
        vals = _separar_valores(sql[m.end():j])
        out.append(dict(zip(cols, vals)))
    return out


def lookup_anteriores():
    """(titulo, autor, conteudo) -> id da ocorrência MAIS ANTIGA.
    Só dezembro/2026 e 2027. Também devolve id -> (titulo, autor, conteudo)
    para detectar colisão de uuid novo."""
    arquivos = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql"))
    arquivos += sorted((BASE / "supabase").glob("import-2027-*.sql"))
    lookup, por_id = {}, {}
    for path in arquivos:
        for row in _musicas_de_sql(path):
            chave = (row["titulo"], row["autor"], row["conteudo"])
            if chave not in lookup:
                lookup[chave] = row["id"]
            por_id.setdefault(row["id"], chave)
    return lookup, por_id


def gerar_sql(doc):
    data = doc["data"]
    titulo = doc["titulo"]
    cor = NORM_COR.get(doc["cor"], doc["cor"].lower())
    assert cor in CORES_SQL, cor
    musicas = doc["musicas"]
    missa_id = uuid_missa(data)
    lookup, por_id = lookup_anteriores()
    linhas = [
        f"-- Repertório {data} — {titulo} ({cor}) — {len(musicas)} músicas",
        f"-- Gerado de repertorio-2028/maio/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values ('{missa_id}', '{data}', '{doc.get('horario', '19:00')}', '{esc(titulo)}', '{cor}', '{esc(doc['leituras'])}') on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    contagem_opcao = Counter()
    novos, reutilizados = [], []
    musicas_ord = sorted(
        musicas,
        key=lambda m: ORDEM_MOMENTOS.index(m["momento"].replace("_", "-"))
        if m["momento"].replace("_", "-") in ORDEM_MOMENTOS else 99,
    )
    for posicao, m in enumerate(musicas_ord):
        momento = m["momento"].replace("_", "-")
        if momento in FIXOS:
            obs = "NULL"
            n_opcao = 1
        else:
            contagem_opcao[momento] += 1
            n_opcao = contagem_opcao[momento]
            obs = f"'Opção {n_opcao}'"
        chave = (m["titulo"], m["autor"], m["conteudo"])
        musica_id = lookup.get(chave)
        if musica_id:
            reutilizados.append(m["titulo"])
        else:
            musica_id = uuid_musica_nova(m["titulo"], m["autor"])
            if musica_id in por_id and por_id[musica_id] != chave:
                sha = hashlib.sha1(m["conteudo"].encode("utf-8")).hexdigest()[:8]
                musica_id = str(uuid.uuid5(
                    uuid.NAMESPACE_DNS,
                    f"musica:{m['titulo']}|{m['autor']}|{sha}"))
                print(f"  AVISO colisão uuid: {m['titulo']} -> id com sufixo sha1 {sha}")
            novos.append(m["titulo"])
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
    sql_path = OUT_SQL / f"import-{data}.sql"
    sql_path.write_text("\n".join(linhas) + "\n", encoding="utf-8")
    print(f"OK {sql_path.name}: {len(musicas)} músicas, missa {missa_id}")
    print("  por momento:", dict(Counter(m["momento"] for m in musicas)))
    print("  reutilizadas:", len(reutilizados), "| novas:", novos or "nenhuma")
    print("  sem youtube:", [f"{m['titulo']} ({m['momento']})" for m in musicas if not m.get("youtube")])
    print("  sem fonte_url:", [m["titulo"] for m in musicas if not m.get("fonte_url")])
    return sql_path


def main():
    for data in ["2028-05-07", "2028-05-14", "2028-05-21", "2028-05-28"]:
        doc = montar_json(data)
        print(f"JSON {data}.json: {doc['titulo']} — {len(doc['musicas'])} músicas")
        gerar_sql(doc)


if __name__ == "__main__":
    main()
