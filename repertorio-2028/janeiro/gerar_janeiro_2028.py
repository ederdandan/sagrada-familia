# -*- coding: utf-8 -*-
"""Gera os JSONs e os SQLs do repertório de janeiro/2028 (5 domingos).

Fontes das leituras — a API de liturgia (https://liturgia.up.railway.app/v2/)
NÃO tem dados de 2028 (404 "Não encontramos nenhuma liturgia para esta data"
em todas as datas de 2028 testadas; cobre 2024-2027). Por isso:
- 02/01 Epifania: API de 03/01/2027 (mesma celebração, leituras idênticas).
- 09/01 Batismo (ano C): API de 12/01/2025 (Batismo ano C).
- 16/01 2º TC (ano C): API de 19/01/2025 (2º TC ano C).
- 23/01 3º TC (ano C): API de 26/01/2025 (3º TC ano C).
- 30/01 4º TC (ano C): sem ocorrência do ano C no alcance da API
  (em 2025 o 4º TC caiu em 02/02, substituído pela Apresentação do Senhor;
  2022/2019/2016 são anteriores à cobertura). Textos transcritos do folheto
  oficial da Arquidiocese de Goiânia "4º Domingo do Tempo Comum – Ano C,
  30 de janeiro de 2022" (mesma tradução CNBB da API), arquivos
  folheto-4dtc-2022-p0c2.txt / p1c0.txt nesta pasta.
Títulos/cores conferidos também em js/liturgy.js (diaLiturgico) e no
calendário: ciclo dominical C, Glória em todos os 5 domingos.

Músicas: reutilizadas dos JSONs de janeiro/2027 (já verificadas contra as
fontes reais), com 3 ajustes do ano C e 3 unificações exigidas pela regra
"mesma música entre domingos do mês com conteúdos diferentes -> uma só
transcrição verificada":
- 16/01 entrada: sai "Fala, Senhor, que Teu Servo Escuta" (1Sm 3, ano B);
  entra "Cantai ao Senhor um Cântico Novo" (refrão do Sl 95 do dia).
- 16/01 comunhão: entra "Vinho Novo (Bodas de Caná)" (Maria Ritta, tom D),
  cifra conferida no Cifra Club em 09/12/2026; sai "Eu Vim Para Que Todos
  Tenham Vida" (fica só em 30/01, na versão Reginaldo Veloso / José Weber).
- 23/01 entrada: sai "Vinde Após Mim" (Paulo Cesar Brito, origem evangélica,
  sem decisão de Eder desde jan/2027); entra "Tua Palavra" (Domingo da
  Palavra de Deus).
- 30/01 pos-comunhão: sai "Cantai ao Senhor" (Vaninha); entra "Deus é Amor"
  (Pe. Ezequiel Dal Pozzo, 1Cor 13).
- "A Mesa Santa": unificada na versão em A (Pe. Almir / Fr. Valtair, folheto
  de Goiânia) em 09/01 e 30/01; a versão em Bb (Irmã Custódia) não é usada.
- "Oração de São Francisco": unificada na versão Pe. Casimiro Irala, sj
  (Cifra Club /imprimir.html) em 02/01 e 30/01.
Fixos copiados verbatim de repertorio-2027/marco/_fixos.json.

IDs (mesmo padrão de dezembro/março 2027, verificado nos SQLs):
- missa: uuid5(DNS, 'missa:<data>')
- item:  uuid5(DNS, 'item:<data>:<momento>:<n>'), n = nº da opção (1-based)
- musica: reutiliza o id do primeiro SQL do repo (dezembro/2026 primeiro,
  depois 2027 em ordem cronológica) quando o conteúdo é byte-idêntico;
  senão uuid5(DNS, 'musica:<titulo>|<autor>').
SQL sem a coluna 'oficial' (todas opcionais); cor normalizada para o CHECK
(minúsculas, masculino); origem='web'. Idempotente.
Uso: python3 gerar_janeiro_2028.py   (gera os 5 JSONs aqui e os 5 SQLs em ../supabase/)
"""
import glob
import hashlib
import json
import os
import re
import uuid
from collections import Counter

BASE = os.path.expanduser("~/workspace/ministerio-sagrada-familia")
JAN28 = os.path.join(BASE, "repertorio-2028", "janeiro")
JAN27 = os.path.join(BASE, "repertorio-2027", "janeiro")
MAI27 = os.path.join(BASE, "repertorio-2027", "maio")
OUT = os.path.join(BASE, "supabase")
DNS = uuid.NAMESPACE_DNS
FIXOS = {"ato-penitencial", "gloria", "santo", "cordeiro"}
ORDEM_MOMENTOS = ["entrada", "ato-penitencial", "gloria", "oferendas",
                  "santo", "cordeiro", "comunhao", "pos-comunhao", "final"]


def esc(s):
    return (s or "").replace("'", "''")


def norm_ref(r):
    return re.sub(r",\s+", ",", (r or "").strip())


def norm_titulo(t):
    t = (t or "").strip().replace("✠", "").replace("\xa0", " ")
    t = re.sub(r"\s+", " ", t)
    if t.startswith("Leitura do Livro do Profeta"):
        t = "Leitura do livro do profeta " + t[len("Leitura do Livro do Profeta "):]
    elif t.startswith("Leitura do Livro de"):
        t = "Leitura do livro de " + t[len("Leitura do Livro de "):]
    elif t.startswith("Leitura do Livro do"):
        t = "Leitura do livro do " + t[len("Leitura do Livro do "):]
    elif t.startswith("Leitura da Primeira Carta"):
        t = "Leitura da primeira carta " + t[len("Leitura da Primeira Carta "):]
    elif t.startswith("Leitura da Carta"):
        t = "Leitura da carta " + t[len("Leitura da Carta "):]
    elif t.startswith("Proclamação do Evangelho"):
        t = "Proclamação do Evangelho de Jesus Cristo segundo " + t.split("segundo")[-1].strip()
    return t.strip()


def build_lc(api):
    L = api["leituras"]
    p, s, e = L["primeiraLeitura"][0], L["salmo"][0], L["evangelho"][0]
    lc = {
        "primeira_leitura": {"referencia": norm_ref(p["referencia"]),
                             "titulo": norm_titulo(p["titulo"]), "texto": p["texto"]},
        "salmo": {"referencia": norm_ref(s["referencia"]), "refrao": s.get("refrao", ""),
                  "texto": s["texto"].replace("—", "–")},
    }
    if L.get("segundaLeitura"):
        g = L["segundaLeitura"][0]
        lc["segunda_leitura"] = {"referencia": norm_ref(g["referencia"]),
                                 "titulo": norm_titulo(g["titulo"]), "texto": g["texto"]}
    lc["evangelho"] = {"referencia": norm_ref(e["referencia"]),
                       "titulo": norm_titulo(e["titulo"]), "texto": e["texto"]}
    return lc


def resumo(lc):
    def compacta(ref):
        # tira os espaços dentro da referência numérica, mas mantém o espaço
        # entre a sigla do livro e o capítulo ("Is 60,1-6", "Ef 3,2-3a.5-6")
        return re.sub(r"(?<=[,.;])\s+", "", ref)
    salmo_curto = re.match(r"(Sl\s+\d+[A-Za-z]?(?:\(\d+\))?)", lc["salmo"]["referencia"])
    salmo = salmo_curto.group(1) if salmo_curto else lc["salmo"]["referencia"]
    partes = [f"1ª Leitura: {compacta(lc['primeira_leitura']['referencia'])}",
              f"Salmo: {salmo} — refrão: {lc['salmo']['refrao']}"]
    if "segunda_leitura" in lc:
        partes.append(f"2ª Leitura: {compacta(lc['segunda_leitura']['referencia'])}")
    partes.append(f"Evangelho: {compacta(lc['evangelho']['referencia'])}")
    return " · ".join(partes)


# ---------------- leituras do 4º TC ano C (folheto Goiânia 30/01/2022) ------
LC_4DTC = {
    "primeira_leitura": {
        "referencia": "Jr 1,4-5.17-19",
        "titulo": "Leitura do livro do profeta Jeremias",
        "texto": ("Nos dias de Josias, rei de Judá, 4foi-me dirigida a palavra do Senhor, dizendo: "
                  "5“Antes de formar-te no ventre materno, eu te conheci; antes de saíres do seio de tua mãe, "
                  "eu te consagrei e te fiz profeta das nações. "
                  "17Vamos, põe a roupa e o cinto, levanta-te e comunica-lhes tudo que eu te mandar dizer: "
                  "não tenhas medo, senão, eu te farei tremer na presença deles. "
                  "18Com efeito, eu te transformarei hoje numa cidade fortificada, numa coluna de ferro, "
                  "num muro de bronze contra todo o mundo, frente aos reis de Judá e seus príncipes, "
                  "aos sacerdotes e ao povo da terra; "
                  "19eles farão guerra contra ti, mas não prevalecerão, porque eu estou contigo para "
                  "defender-te”, diz o Senhor."),
    },
    "salmo": {
        "referencia": "Sl 70(71)",
        "refrao": "Minha boca anunciará todos os dias vossas graças incontáveis, ó Senhor.",
        "texto": ("– Eu procuro meu refúgio em vós, Senhor: que eu não seja envergonhado para sempre! "
                  "Porque sois justo, defendei-me e libertai-me! Escutai a minha voz, vinde salvar-me!\n"
                  "– Sede uma rocha protetora para mim, um abrigo bem seguro que me salve! "
                  "Porque sois, a minha força e meu amparo, o meu refúgio, proteção e segurança! "
                  "Libertai-me, ó meu Deus, das mãos do ímpio!\n"
                  "– Porque sois, ó Senhor Deus, minha esperança, em vós confio desde a minha juventude! "
                  "Sois meu apoio desde antes que eu nascesse, desde o seio maternal, o meu amparo!\n"
                  "– Minha boca anunciará todos os dias vossa justiça e vossas graças incontáveis, ó Senhor. "
                  "Vós me ensinastes desde a minha juventude, e até hoje canto as vossas maravilhas."),
    },
    "segunda_leitura": {
        "referencia": "1Cor 12,31-13,13",
        "titulo": "Leitura da primeira carta de São Paulo aos Coríntios",
        "texto": ("Irmãos, 31aspirai aos dons mais elevados. Eu vou ainda mostrar-vos um caminho "
                  "incomparavelmente superior. "
                  "13,1Se eu falasse todas as línguas, as dos homens e as dos anjos, mas não tivesse caridade, "
                  "eu seria como um bronze que soa ou um címbalo que retine. "
                  "2Se eu tivesse o dom da profecia, se conhecesse todos os mistérios e toda a ciência, "
                  "se tivesse toda a fé, a ponto de transportar montanhas, mas se não tivesse caridade, "
                  "eu não seria nada. "
                  "3Se eu gastasse todos os meus bens para sustento dos pobres, se entregasse o meu corpo "
                  "às chamas, mas não tivesse caridade, isso de nada me serviria. "
                  "4A caridade é paciente, é benigna; não é invejosa, não é vaidosa, não se ensoberbece; "
                  "5não faz nada de inconveniente, não é interesseira, não se encoleriza, não guarda rancor; "
                  "6não se alegra com a iniquidade, mas se regozija com a verdade. "
                  "7Suporta tudo, crê tudo, espera tudo, desculpa tudo. "
                  "8A caridade não acabará nunca. As profecias desaparecerão, as línguas cessarão, "
                  "a ciência desaparecerá. "
                  "9Com efeito, o nosso conhecimento é limitado e a nossa profecia é imperfeita. "
                  "10Mas, quando vier o que é perfeito, desaparecerá o que é imperfeito. "
                  "11Quando eu era criança, falava como criança, pensava como criança, raciocinava como criança. "
                  "Quando me tornei adulto, rejeitei o que era próprio de criança. "
                  "12Agora nós vemos num espelho, confusamente, mas, então, veremos face na face. "
                  "Agora, conheço apenas de modo imperfeito, mas, então, conhecerei como sou conhecido. "
                  "13Atualmente permanecem estas três coisas: fé, esperança, caridade. "
                  "Mas a maior delas é a caridade."),
    },
    "evangelho": {
        "referencia": "Lc 4,21-30",
        "titulo": "Proclamação do Evangelho de Jesus Cristo segundo Lucas",
        "texto": ("Naquele tempo, estando Jesus na sinagoga, começou a dizer: "
                  "21“Hoje se cumpriu esta passagem da Escritura que acabastes de ouvir”. "
                  "22Todos davam testemunho a seu respeito, admirados com as palavras cheias de encanto "
                  "que saíam de sua boca. E diziam: “Não é este o filho de José?”. "
                  "23Jesus, porém, disse: “Sem dúvida, vós me repetireis o provérbio: Médico, cura-te a ti mesmo. "
                  "Faze também aqui, em tua terra, tudo o que ouvimos dizer que fizeste em Cafarnaum”. "
                  "24E acrescentou: “Em verdade, eu vos digo que nenhum profeta é bem recebido em sua pátria. "
                  "25De fato, eu vos digo: no tempo do profeta Elias, quando não choveu durante três anos "
                  "e seis meses e houve grande fome em toda a região, havia muitas viúvas em Israel. "
                  "26No entanto, a nenhuma delas foi enviado Elias, senão a uma viúva que vivia em Sarepta, "
                  "na Sidônia. "
                  "27E no tempo do profeta Eliseu, havia muitos leprosos em Israel. Contudo, nenhum deles "
                  "foi curado, mas sim Naamã, o sírio”. "
                  "28Quando ouviram estas palavras de Jesus, todos na sinagoga ficaram furiosos. "
                  "29Levantaram-se e o expulsaram da cidade. Levaram-no até o alto do monte sobre o qual "
                  "a cidade estava construída, com a intenção de lançá-lo no precipício. "
                  "30Jesus, porém, passando pelo meio deles, continuou o seu caminho."),
    },
}

# ---------------- músicas ---------------------------------------------------
fixos = json.load(open(os.path.join(BASE, "repertorio-2027", "marco", "_fixos.json")))


def load_jan27(data):
    return json.load(open(os.path.join(JAN27, data + ".json"), encoding="utf-8"))


def pick(missa, momento, titulo):
    for m in missa["musicas"]:
        if m["momento"] == momento and m["titulo"] == titulo:
            return dict(m)
    raise KeyError(f"{titulo} ({momento}) não achado em {missa['data']}")


def pick_any(missa, titulo):
    for m in missa["musicas"]:
        if m["titulo"] == titulo:
            return dict(m)
    raise KeyError(f"{titulo} não achado em {missa['data']}")


epi27 = load_jan27("2027-01-03")
bat27 = load_jan27("2027-01-10")
d2_27 = load_jan27("2027-01-17")
d3_27 = load_jan27("2027-01-24")
d4_27 = load_jan27("2027-01-31")
mai02 = json.load(open(os.path.join(MAI27, "2027-05-02.json"), encoding="utf-8"))

VINHO_NOVO = {
    "momento": "comunhao",
    "titulo": "Vinho Novo (Bodas de Caná)",
    "autor": "Maria Ritta",
    "tom": "D",
    "youtube": "https://www.youtube.com/watch?v=hIfrBTqKBho",
    "fonte": "Cifra Club",
    "fonte_url": "https://www.cifraclub.com.br/maria-ritta/vinho-novo-bodas-de-cana/imprimir.html",
    "conteudo": """Tom: D

D                        A
Este foi o início dos sinais de Jesus
      G                      A          A7
Em Caná da Galileia, manifestou a sua glória
          D
Por intermédio de sua mãe
          A
Que percebeu o vinho a faltar
      G                   Em
Seis talhas pediu aos serventes
       A                 A7
E o milagre se deu em Caná
   D                              F#m
Maria, nossas talhas estão tão vazias
      G                        Em
Intercede por nós junto a seu filho
           A                 A7
E faremos tudo o que Ele disser

                 D    A/C#
Refrão: Água em Vinho
        Bm
Pão em Vida
         G       Em
Vem, Senhor Jesus
                    A A7
Tua presença nos sacia
      D                G
Tua graça vem transformar
       Em                       A  A7
Nossas águas, Senhor, em vinho novo
          D
No teu altar""",
}


def var(missa, momento):
    return [dict(m) for m in missa["musicas"] if m["momento"] == momento]


def montar(data, titulo, cor, lc, musicas):
    # ordena na ordem litúrgica; dentro do momento mantém a ordem dada
    musicas = sorted(musicas, key=lambda m: ORDEM_MOMENTOS.index(m["momento"]))
    return {
        "data": data,
        "titulo": titulo,
        "cor": cor,
        "horario": "19:00",
        "leituras": resumo(lc),
        "leituras_completas": lc,
        "musicas": musicas,
    }


F = fixos  # ato-penitencial, gloria, santo, cordeiro
MISSAS = []

# 02/01 Epifania — igual a 2027-01-03 (leituras idênticas)
lc_epi = build_lc(json.load(open(os.path.join(JAN28, "api-epifania-2027-01-03.json"))))
MISSAS.append(montar("2028-01-02", "Epifania do Senhor", "branco", lc_epi,
                     list(epi27["musicas"])))

# 09/01 Batismo — igual a 2027-01-10, só o Evangelho muda (Lc 3, ano C)
lc_bat = build_lc(json.load(open(os.path.join(JAN28, "api-batismo-2025-01-12.json"))))
MISSAS.append(montar("2028-01-09", "Batismo do Senhor", "branco", lc_bat,
                     list(bat27["musicas"])))

# 16/01 2º TC ano C — base 2027-01-17 com os 2 ajustes do ano C
lc_2 = build_lc(json.load(open(os.path.join(JAN28, "api-2dtc-2025-01-19.json"))))
m16 = []
m16 += [pick(bat27, "pos-comunhao", "Cantai ao Senhor um Cântico Novo")]
m16[0]["momento"] = "entrada"
m16 += [pick(d2_27, "entrada", "Vem e Segue-me"),
        pick(d2_27, "entrada", "Reunidos Aqui")]
m16 += [F["ato-penitencial"], F["gloria"]]
m16 += var(d2_27, "oferendas")
m16 += [F["santo"], F["cordeiro"]]
m16 += [VINHO_NOVO,
        pick(d2_27, "comunhao", "Vós Sois o Caminho, a Verdade e a Vida"),
        pick(d2_27, "comunhao", "Fica Conosco")]
m16 += var(d2_27, "pos-comunhao")
m16 += var(d2_27, "final")
MISSAS.append(montar("2028-01-16", "2º Domingo do Tempo Comum", "verde", lc_2, m16))

# 23/01 3º TC ano C — base 2027-01-24; "Tua Palavra" no lugar de "Vinde Após Mim"
lc_3 = build_lc(json.load(open(os.path.join(JAN28, "api-3dtc-2025-01-26.json"))))
m23 = []
m23 += [pick(d3_27, "entrada", "A Barca (Pescador de Homens)"),
        pick(d4_27, "entrada", "Tua Palavra"),
        pick(d3_27, "entrada", "Convertei-vos e Crede no Evangelho")]
m23 += [F["ato-penitencial"], F["gloria"]]
m23 += var(d3_27, "oferendas")
m23 += [F["santo"], F["cordeiro"]]
m23 += var(d3_27, "comunhao")
m23 += var(d3_27, "pos-comunhao")
m23 += var(d3_27, "final")
MISSAS.append(montar("2028-01-23", "3º Domingo do Tempo Comum", "verde", lc_3, m23))

# 30/01 4º TC ano C — base 2027-01-31 com as unificações + "Deus é Amor"
m30 = []
m30 += var(d4_27, "entrada")
m30 += [F["ato-penitencial"], F["gloria"]]
m30 += [pick(d4_27, "oferendas", "Minha Oferta"),
        pick(bat27, "oferendas", "A Mesa Santa"),
        pick(d4_27, "oferendas", "Minha Vida Tem Sentido")]
m30 += [F["santo"], F["cordeiro"]]
m30 += var(d4_27, "comunhao")
m30 += [pick(d4_27, "pos-comunhao", "Em Teu Altar"),
        pick(d4_27, "pos-comunhao", "Bendize, Ó Minha Alma, ao Senhor")]
_deus_amor = pick(mai02, "entrada", "Deus é Amor")
_deus_amor["momento"] = "pos-comunhao"
m30 += [_deus_amor]
_oracao = pick(epi27, "pos-comunhao", "Oração de São Francisco")
_oracao["momento"] = "final"
m30 += [_oracao,
        pick(d4_27, "final", "Ide, Anunciai"),
        pick(d4_27, "final", "Envia, Senhor, Operários para a Messe")]
MISSAS.append(montar("2028-01-30", "4º Domingo do Tempo Comum", "verde", LC_4DTC, m30))

# ---------------- lookup de ids por conteúdo (dezembro primeiro) ------------
def split_sql_vals(s):
    parts, cur, i, inq = [], [], 0, False
    while i < len(s):
        c = s[i]
        if inq:
            if c == "'":
                if i + 1 < len(s) and s[i + 1] == "'":
                    cur.append("'"); i += 2; continue
                inq = False; i += 1; continue
            cur.append(c); i += 1; continue
        if c == "'":
            inq = True; i += 1; continue
        if c == ",":
            parts.append("".join(cur)); cur = []; i += 1; continue
        cur.append(c); i += 1
    parts.append("".join(cur))
    return parts


def sql_files_chronological():
    files = sorted(glob.glob(os.path.join(OUT, "import-dezembro-2026-*.sql")))
    files += [os.path.join(OUT, "import-pdfs-13-12.sql")]
    files += sorted(glob.glob(os.path.join(OUT, "import-2027-*.sql")))
    return [f for f in files if os.path.exists(f)]


por_conteudo = {}   # sha1(conteudo) -> id (primeira ocorrência cronológica)
for path in sql_files_chronological():
    sql = open(path, encoding="utf-8").read()
    for m in re.finditer(r"insert into public\.musicas \([^)]*\) values \((.*?)\) on conflict \(id\)",
                         sql, re.DOTALL):
        vals = split_sql_vals(m.group(1))
        if len(vals) not in (8, 9):
            continue
        mid, conteudo = vals[0].strip(), vals[4].strip()
        por_conteudo.setdefault(hashlib.sha1(conteudo.encode("utf-8")).hexdigest(), mid)


def musica_id(m):
    h = hashlib.sha1(m["conteudo"].encode("utf-8")).hexdigest()
    if h in por_conteudo:
        return por_conteudo[h], True
    return str(uuid.uuid5(DNS, "musica:" + m["titulo"].strip() + "|" + m["autor"].strip())), False


# ---------------- gera JSONs + SQLs -----------------------------------------
NORM_COR = {"branca": "branco", "roxa": "roxo", "vermelha": "vermelho"}
for d in MISSAS:
    data = d["data"]
    # validações
    assert len(d["musicas"]) == 19, (data, len(d["musicas"]))
    cont = Counter(m["momento"] for m in d["musicas"])
    for mom in ("entrada", "oferendas", "comunhao", "pos-comunhao", "final"):
        assert cont[mom] == 3, (data, mom, cont[mom])
    for mom in ("ato-penitencial", "gloria", "santo", "cordeiro"):
        assert cont[mom] == 1, (data, mom, cont[mom])
    assert len({m["titulo"] for m in d["musicas"]}) >= 18, data  # só "Convertei-vos" repete o título (2 músicas diferentes)
    for m in d["musicas"]:
        assert m.get("fonte") and m.get("fonte_url"), (data, m["titulo"])
    with open(os.path.join(JAN28, data + ".json"), "w", encoding="utf-8") as f:
        json.dump(d, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print(f"JSON {data}.json — {len(d['musicas'])} músicas")

    cor = NORM_COR.get(d["cor"].lower(), d["cor"].lower())
    missa_id = str(uuid.uuid5(DNS, "missa:" + data))
    linhas = [f"-- Repertório {data} — {d['titulo']} ({cor}) — {len(d['musicas'])} músicas",
              f"-- Gerado de repertorio-2028/janeiro/{data}.json. Idempotente: pode rodar de novo.",
              "begin;",
              f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values "
              f"('{missa_id}', '{data}', '{esc(d['horario'])}', '{esc(d['titulo'])}', '{cor}', "
              f"'{esc(d['leituras'])}') on conflict (id) do update set horario = excluded.horario, "
              f"titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"]
    cont_opcao = Counter()
    reuso = 0
    for posicao, m in enumerate(d["musicas"]):
        momento = m["momento"]
        mid, foi_reuso = musica_id(m)
        reuso += foi_reuso
        if momento in FIXOS:
            obs, n_opcao = "NULL", 1
        else:
            cont_opcao[momento] += 1
            n_opcao = cont_opcao[momento]
            obs = f"'Opção {n_opcao}'"
        item_id = str(uuid.uuid5(DNS, f"item:{data}:{momento}:{n_opcao}"))
        yt = m.get("youtube") or ""
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values "
            f"('{mid}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', "
            f"'{esc(yt)}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') "
            f"on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, "
            f"conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, "
            f"fonte_url = excluded.fonte_url, origem = excluded.origem;")
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values "
            f"('{item_id}', '{missa_id}', '{momento}', {posicao}, '{mid}', '{esc(m['tom'])}', 0, {obs}) "
            f"on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, "
            f"musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;")
    linhas.append("commit;")
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(d['musicas'])}")
    out = os.path.join(OUT, f"import-{data}.sql")
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(linhas) + "\n")
    sem_yt = [f"{m['titulo']} ({m['momento']})" for m in d["musicas"] if not m.get("youtube")]
    print(f"SQL {out} — missa {missa_id} — reuso de id: {reuso}/19 — sem YouTube: {len(sem_yt)} {sem_yt}")
print("OK")
