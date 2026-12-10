# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de outubro/2027 a partir do catálogo de
músicas já verificadas nos meses anteriores (dezembro/2026 e 2027-01..09).

- Cada música é copiada VERBATIM da ocorrência MAIS RECENTE no repo
  (lição de agosto/2027: a transcrição conferida mais recente vence;
  ex.: 'Vem, Vem, Vem, Espírito Santo' — Lara Gaya).
- Se um par (titulo, autor) tiver conteúdos diferentes entre meses, o
  script imprime DIVERGENTE e usa a versão mais recente; a divergência
  vai para o relatório final.
- Leituras: API liturgia.up.railway.app (ano B, primeira entrada de cada
  lista). Correções documentadas da API aplicadas em build_outubro.py:
  'O,rei' -> 'Orei' (Sb 7,7), 'APalavra' -> 'A Palavra' (Hb 4,12),
  Mc 10,17-30 completado no v. 30 (a API corta em 'durante esta vida';
  fim conferido na CNBB: '— casa, irmãos, irmãs, mães, filhos e campos,
  com perseguições — e, no mundo futuro, a vida eterna'),
  'Sl 17(18),2-.3a' -> 'Sl 17(18),2-3a.3bc-4.47.51ab' (erro de OCR),
  referências normalizadas sem espaço ('Mc 10, 2-16' -> 'Mc 10,2-16'),
  símbolo ✠ removido dos títulos dos Evangelhos,
  colchetes do corte 'mais breve' removidos em Mc 10,35-45 (forma longa).
"""
import json
import glob
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
OUT = BASE / "repertorio-2027" / "outubro"

FIXOS = json.load(open(BASE / "repertorio-2027" / "_fixos.json", encoding="utf-8"))

# (momento, titulo, autor) por domingo — ordem = opção 1, 2, 3
PLANO = {
    "2027-10-03": {
        "entrada": [
            ("Família, Vive Tua Missão (Sagrada Família de Nazaré)", "Dom Pedro Brito Guimarães"),
            ("Reunidos Aqui", "Católica Jovem"),
            ("Alegres Vamos à Casa do Pai", "CNBB"),
        ],
        "oferendas": [
            ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
            ("Bendito Sejas, Senhor Deus", "Maria de Fátima Oliveira / Giovani Rodrigues"),
            ("As Nossas Mãos Se Abrem", "José Raimundo Galvão"),
        ],
        "comunhao": [
            ("Família, Santuário da Vida", "Glaucio Luiz"),
            ("Deixai Vir a Mim as Criancinhas", "Aldemar Pinheiro"),
            ("Pão da Vida", "Eliana Ribeiro"),
        ],
        "pos-comunhao": [
            ("Sagrada Família", "Jonny (Jonny Mendes)"),
            ("Te Amarei, Senhor", "Pe. Zezinho"),
            ("Obrigado, Senhor", "Martin Valverde"),
        ],
        "final": [
            ("Oração pela Família", "Pe. Zezinho"),
            ("Maria, Mãe dos Caminhantes", "Pe. Geraldo Pennock"),
            ("Virgem do silêncio", "Pe. Jonas Abib"),
        ],
    },
    "2027-10-10": {
        "entrada": [
            ("Tua Palavra", "Pe. Zezinho, SCJ"),
            ("O Senhor é minha luz e salvação", "Católicas"),
            ("Vem e Segue-me", "Gen Rosso"),
        ],
        "oferendas": [
            ("Tudo é Teu, Senhor", "Fr. Luiz Turra"),
            ("Oferta de Amor", "Willen Soares"),
            ("Senhor, Aceita Nosso Vinho e Nosso Pão", "José Acácio Santana"),
        ],
        "comunhao": [
            ("Eu Vim Para Que Todos Tenham Vida", "Pe. José Weber"),
            ("Provai e vede quão suave é o Senhor", "Flávio Cardoso Matias"),
            ("Quem Come a Minha Carne", "Cristiane e Marcos da Matta"),
        ],
        "pos-comunhao": [
            ("Dai graças ao Senhor, porque Ele é bom", "Músicas Católicas"),
            ("Crer em Ti", "Canal da Graça"),
            ("Guardai-me, ó Deus", "Comunidade Católica Shalom"),
        ],
        "final": [
            ("Ide por Todo o Mundo", "Renato Caron"),
            ("Sal da Terra", "Pe. Zezinho"),
            ("Estrela da Manhã", "Melissa e Mateus"),
        ],
    },
    "2027-10-17": {
        "entrada": [
            ("Servir É Reinar", "Gen Verde"),
            ("Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
            ("Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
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
            ("Oração de São Francisco", "Pe. Irala"),
            ("Ide, Anunciai", "Eliana Ribeiro"),
            ("Maria, Mãe da Igreja", "Rafael Porto"),
        ],
    },
    "2027-10-24": {
        "entrada": [
            ("Aclamai a Deus", "Marcelo Oliveira"),
            ("Exulte de Alegria Quem Busca a Deus", "Frei Joaquim Fonseca"),
            ("Reunidos aqui", "Padre Marcelo Rossi"),
        ],
        "oferendas": [
            ("As Sementes que Me Deste", "José Acácio Santana"),
            ("Bendito Seja Deus Pai", "Pe. José Cândido da Silva"),
            ("Em Tuas Mãos", "Comunidade Católica Palavra Viva"),
        ],
        "comunhao": [
            ("O Senhor é a minha luz e salvação", "Católicas"),
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
            ("Vinde a Mim", "Grupo Chamas"),
        ],
        "pos-comunhao": [
            ("Te louvo, Senhor", "João Pedro Limeira"),
            ("Cantai ao Senhor", "Vaninha"),
            ("As Misericórdias do Senhor", "Irmã Kelly Patrícia"),
        ],
        "final": [
            ("Tu És a Razão da Jornada", "José Acácio Santana"),
            ("Anunciaremos Teu Reino", "Pe. José Weber / Cristóbal Halffter"),
            ("Ave Maria, Cheia de Graça", "CNBB (Hinário Litúrgico)"),
        ],
    },
    "2027-10-31": {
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
            ("À Senhora Aparecida", "Pe. Zezinho"),
            ("Ide Pelo Mundo", "Pe. José Cândido da Silva"),
            ("Brilhe a Vossa Luz", "CNBB"),
        ],
    },
}

# Leituras (ano B) — referência normalizada, título e texto vêm da API;
# correções de OCR da API documentadas no cabeçalho deste arquivo.
CORRECOES_TEXTO = [
    ("“O,rei, e foi-me dada a prudência", "Orei, e foi-me dada a prudência"),
    ("em suas mãos”.", "em suas mãos."),
    ("APalavra de Deus é viva", "A Palavra de Deus é viva"),
    ("receberá cem vezes mais agora, durante esta vida ",
     "receberá cem vezes mais agora, durante esta vida — casa, irmãos, irmãs, mães, filhos e campos, com perseguições — e, no mundo futuro, a vida eterna."),
]
CORRECOES_REF = {
    "Sl 17(18),2-.3a.3bc-4.47.51ab (R. 2)": "Sl 17(18),2-3a.3bc-4.47.51ab",
}


def norm_ref(r):
    r = CORRECOES_REF.get(r, r)
    r = r.replace(" (Mais longo)", "").replace(" ou mais breve 10, 17-27", "")
    r = r.replace(" ou mais breve 10, 42-45", "")
    r = r.replace(", ", ",")
    return r


def fix_texto(t):
    for a, b in CORRECOES_TEXTO:
        t = t.replace(a, b)
    # colchetes do corte "mais breve" (Mc 10,35-45, forma longa)
    t = t.replace("[", "").replace("]", "")
    return t


def carregar_catalogo():
    """(titulo, autor) -> lista de (arquivo, entrada), em ordem cronológica
    (dezembro/2026 primeiro, depois 2027 por data)."""
    import re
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
            cat.setdefault((m["titulo"], m["autor"]), []).append((p, m))
    return cat


def leituras_de(data):
    dia = int(data[-2:])
    api = json.load(open(OUT / f"api-2027-10-{dia}.json", encoding="utf-8"))
    L = api["leituras"]
    def prim(k):
        v = L[k]
        return v[0] if isinstance(v, list) else v
    p1 = prim("primeiraLeitura")
    sl = prim("salmo")
    p2 = prim("segundaLeitura")
    ev = prim("evangelho")
    lc = {
        "primeira_leitura": {
            "referencia": norm_ref(p1["referencia"]),
            "titulo": p1["titulo"],
            "texto": fix_texto(p1["texto"]),
        },
        "salmo": {
            "referencia": norm_ref(sl["referencia"]),
            "refrao": sl["refrao"],
            "texto": sl["texto"],
        },
        "segunda_leitura": {
            "referencia": norm_ref(p2["referencia"]),
            "titulo": p2["titulo"],
            "texto": fix_texto(p2["texto"]),
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": " ".join(ev["titulo"].replace("✠", "").replace(" ", " ").split()),
            "texto": fix_texto(ev["texto"]),
        },
    }
    resumo = (
        f"1ª Leitura: {lc['primeira_leitura']['referencia']} · "
        f"Salmo: {lc['salmo']['referencia']} — refrão: {lc['salmo']['refrao']} · "
        f"2ª Leitura: {lc['segunda_leitura']['referencia']} · "
        f"Evangelho: {lc['evangelho']['referencia']}"
    )
    return resumo, lc


def main():
    cat = carregar_catalogo()
    faltando = []
    divergentes = []
    for data, plano in PLANO.items():
        musicas = []
        for momento in ["entrada", "oferendas", "comunhao", "pos-comunhao", "final"]:
            for titulo, autor in plano[momento]:
                occ = cat.get((titulo, autor))
                if not occ:
                    faltando.append((data, momento, titulo, autor))
                    continue
                sigs = {(m["tom"], m["conteudo"], m.get("youtube", ""), m.get("fonte_url", "")) for _, m in occ}
                if len(sigs) > 1:
                    divergentes.append(((titulo, autor), [p.split("/")[-1] for p, _ in occ]))
                # cópia verbatim da ocorrência mais recente
                entry = dict(occ[-1][1])
                entry["momento"] = momento
                musicas.append(entry)
        # fixos na ordem litúrgica: ato-penitencial, gloria, santo, cordeiro
        for fx in ["ato-penitencial", "gloria", "santo", "cordeiro"]:
            musicas.append(dict(FIXOS[fx]))
        # ordena na ordem litúrgica dos momentos
        ordem = ["entrada", "ato-penitencial", "gloria", "oferendas", "santo",
                 "cordeiro", "comunhao", "pos-comunhao", "final"]
        musicas.sort(key=lambda m: ordem.index(m["momento"]))
        resumo, lc = leituras_de(data)
        api = json.load(open(OUT / f"api-2027-10-{int(data[-2:])}.json", encoding="utf-8"))
        titulo = api["liturgia"]
        cor = "verde"
        j = {
            "data": data,
            "titulo": titulo,
            "cor": cor,
            "horario": "19:00",
            "leituras": resumo,
            "leituras_completas": lc,
            "musicas": musicas,
        }
        out = OUT / f"{data}.json"
        out.write_text(json.dumps(j, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        sem_yt = [m["titulo"] for m in musicas if not m.get("youtube")]
        print(f"OK {data} — {titulo}: {len(musicas)} músicas, sem YouTube: {len(sem_yt)} {sem_yt}")

    print()
    print("FALTANDO NO CATÁLOGO:", faltando if faltando else "nenhuma")
    print("DIVERGENTES (conteúdo/tom/yt/fonte difere entre meses):")
    for k, files in divergentes:
        print("  ", k)
        for p, m in cat[k]:
            print(f"     {p.split('/')[-1]} | tom {m['tom']} | conteudo {len(m['conteudo'])} chars | yt {(m.get('youtube') or '-')[:60]} | {m.get('fonte_url','')[:60]}")


if __name__ == "__main__":
    main()
