#!/usr/bin/env python3
"""Semana de exemplo de missas de semana (seg–sáb) — 14 a 19/12/2026,
3ª Semana do Advento. Gera os JSONs em repertorio-semana-exemplo/ e os
SQLs idempotentes em supabase/import-semana-2026-12-*.sql.

Regras:
- Só músicas que já existem no banco (backup/musicas.json + missa_itens):
  nada novo, nada inventado. A escolha é por (título, momento); em caso
  de duplicata, vale a versão mais usada naquele momento.
- Missas de semana: 8 cantos (entrada, ato, oferendas, santo, cordeiro,
  comunhão, pós, final), sem Glória (Advento), salmo e aclamação lidos.
- Leituras completas da API de liturgia (v2 ?dia=&mes=&ano=).
- missa id = uuid5(DNS, 'missa:AAAA-MM-DD'); item id =
  uuid5(DNS, 'item:<missa_id>|<momento>|<posicao>'); origem='web',
  sem coluna oficial (tudo opcional, como 2027+).
Uso: python3 gerar_semana_exemplo.py
NÃO importa nada no banco — os SQLs ficam prontos para rodar depois
de validados.
"""
import json
import os
import urllib.request
import uuid

BASE = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(BASE, "..")
DNS = uuid.NAMESPACE_DNS
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
API = "https://liturgia.up.railway.app/v2/?dia={d}&mes={m}&ano={a}"

# (dia, título da missa, cor, entrada, oferendas, comunhão, pós, final)
SEMANA = [
    ("2026-12-14", "São João da Cruz", "branco",
     "Céus, deixai cair o orvalho", "Escuta, Senhor, a Voz do Povo Teu",
     "Vinde a Mim", "Te Amarei, Senhor", "Ó Mãe do Redentor"),
    ("2026-12-15", "3ª feira da 3ª Semana do Advento", "roxo",
     "Alegrai-vos, Ele está bem perto", "As Nossas Mãos Se Abrem",
     "Em Vosso Meio Está Alguém", "Obrigado, Senhor", "Imaculada, Maria de Deus"),
    ("2026-12-16", "4ª feira da 3ª Semana do Advento", "roxo",
     "Das alturas orvalhem os céus", "É Dom de Amor",
     "És Tu o Messias", "A Ti, Senhor, Elevo a Minha Alma (Salmo 25)", "Maria de Nazaré"),
    ("2026-12-17", "5ª feira da 3ª Semana do Advento", "roxo",
     "Ó vem, ó vem, Emanuel", "Recebe, ó Pai",
     "Vem, ó Senhor, com o Teu povo caminhar", "Magnificat", "Mãe do Céu Morena"),
    ("2026-12-18", "6ª feira da 3ª Semana do Advento", "roxo",
     "Alegra-te, Jerusalém", "Um Coração para Amar",
     "Dizei, Gritai aos Corações Desanimados", "O Cântico de Maria", "Estrela da Manhã"),
    ("2026-12-19", "Sábado da 3ª Semana do Advento", "roxo",
     "Senhor, vem salvar teu povo", "As Nossas Ofertas de Vinho e de Pão",
     "Fica Conosco, Senhor", "Em Tudo Dai Graças", "Hoje É Tempo de Louvar a Deus"),
]

ATO = "Senhor, Tende Piedade de Nós"
SANTO = "Santo, Senhor, Deus do Universo"
CORDEIRO = "Cordeiro de Deus"

# catálogo do banco: (titulo, momento) -> registro mais usado naquele momento
musicas = {m["id"]: m for m in json.load(open(os.path.join(RAIZ, "backup", "musicas.json"), encoding="utf-8"))}
itens = json.load(open(os.path.join(RAIZ, "backup", "missa_itens.json"), encoding="utf-8"))
usos = {}
for i in itens:
    m = musicas.get(i["musica_id"])
    if m:
        usos[(m["titulo"], i["momento"])] = usos.get((m["titulo"], i["momento"]), 0) + 1
# resolve o registro de fato (título único por momento na prática; desempata por usos)
por_titulo_momento = {}
for i in itens:
    m = musicas.get(i["musica_id"])
    if not m:
        continue
    chave = (m["titulo"], i["momento"])
    atual = por_titulo_momento.get(chave)
    if atual is None or usos[chave] > usos[(atual["titulo"], i["momento"])]:
        por_titulo_momento[chave] = m


def pegar(titulo, momento):
    m = por_titulo_momento.get((titulo, momento))
    if not m:
        raise SystemExit(f"FALTA no acervo: {titulo!r} como {momento}")
    return m


def primeiro(x):
    if isinstance(x, list):
        return x[0] if x else None
    return x


def buscar_liturgia(data):
    a, m, d = data.split("-")
    with urllib.request.urlopen(API.format(d=int(d), m=int(m), a=int(a)), timeout=30) as r:
        return json.load(r)


def resumo(lc):
    partes = [f"1ª Leitura: {lc['primeira_leitura']['referencia']}"]
    salmo = lc["salmo"]
    partes.append(f"Salmo: {salmo['referencia']} — refrão: {salmo.get('refrao') or ''}".rstrip(" — refrão:"))
    if lc.get("segunda_leitura"):
        partes.append(f"2ª Leitura: {lc['segunda_leitura']['referencia']}")
    partes.append(f"Evangelho: {lc['evangelho']['referencia']}")
    return " · ".join(partes)


def esc(s):
    return (s or "").replace("'", "''")


os.makedirs(os.path.join(BASE, "json"), exist_ok=True)
for data, titulo, cor, entrada, oferendas, comunhao, pos, final in SEMANA:
    api = buscar_liturgia(data)
    leit = api["leituras"]
    lc = {
        "primeira_leitura": primeiro(leit["primeiraLeitura"]),
        "salmo": primeiro(leit["salmo"]),
        "segunda_leitura": primeiro(leit.get("segundaLeitura")) if leit.get("segundaLeitura") else None,
        "evangelho": primeiro(leit["evangelho"]),
    }
    # normaliza o salmo para {referencia, refrao, texto}
    if lc["salmo"] and "refrao" not in lc["salmo"]:
        lc["salmo"]["refrao"] = lc["salmo"].get("refrão") or lc["salmo"].get("refrain") or ""
    musicas_dia = []
    for momento, titulo_musica in [
        ("entrada", entrada),
        ("ato-penitencial", ATO),
        ("oferendas", oferendas),
        ("santo", SANTO),
        ("cordeiro", CORDEIRO),
        ("comunhao", comunhao),
        ("pos-comunhao", pos),
        ("final", final),
    ]:
        m = pegar(titulo_musica, momento)
        musicas_dia.append({
            "momento": momento,
            "titulo": m["titulo"],
            "autor": m.get("autor") or "",
            "tom": m.get("tom") or "",
            "youtube": m.get("youtube_url") or "",
            "fonte": m.get("fonte") or "",
            "fonte_url": m.get("fonte_url") or "",
            "conteudo": m.get("conteudo") or "",
        })
    doc = {
        "data": data,
        "titulo": titulo,
        "cor": cor,
        "horario": "19:00",
        "leituras": resumo(lc),
        "leituras_completas": lc,
        "musicas": musicas_dia,
    }
    with open(os.path.join(BASE, "json", data + ".json"), "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent=2)
        f.write("\n")
    # SQL idempotente, mesmo padrão dos SQLs de 2027
    missa_id = str(uuid.uuid5(DNS, "missa:" + data))
    linhas = [
        f"-- Semana de exemplo {data} — {titulo} ({cor}) — {len(musicas_dia)} músicas",
        f"-- Gerado de repertorio-semana-exemplo/json/{data}.json. Idempotente: pode rodar de novo.",
        "begin;",
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values "
        f"('{missa_id}', '{data}', '19:00', '{esc(titulo)}', '{cor}', '{esc(doc['leituras'])}') "
        f"on conflict (id) do update set horario = excluded.horario, titulo = excluded.titulo, "
        f"cor = excluded.cor, observacoes = excluded.observacoes;",
    ]
    cont = {}
    for pos, m in enumerate(musicas_dia):
        orig = pegar(m["titulo"], m["momento"])
        mid = orig["id"]
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values "
            f"('{mid}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', "
            f"'{esc(m['youtube'])}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') "
            f"on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, "
            f"conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, "
            f"fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        if m["momento"] in FIXOS:
            obs = "NULL"
        else:
            cont[m["momento"]] = cont.get(m["momento"], 0) + 1
            obs = f"'Opção {cont[m['momento']]}'"
        item_id = str(uuid.uuid5(DNS, f"item:{missa_id}|{m['momento']}|{pos}"))
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values "
            f"('{item_id}', '{missa_id}', '{m['momento']}', {pos}, '{mid}', '{esc(m['tom'])}', 0, {obs}) "
            f"on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, "
            f"musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(musicas_dia)}")
    out = os.path.join(RAIZ, "supabase", f"import-semana-{data}.sql")
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(linhas) + "\n")
    print(f"OK {data} — {titulo} ({cor}) — {doc['leituras']}")
print("Semana pronta. Nada foi importado no banco.")
