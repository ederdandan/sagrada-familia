# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de outubro/2028 a partir do catálogo de
músicas já verificadas nos meses anteriores (dezembro/2026 e 2027).

Uso: python3 build_outubro_2028.py   (roda a partir de qualquer lugar;
escreve em repertorio-2028/outubro/2028-10-{01,08,15,22,29}.json)

- Cada música é copiada VERBATIM da ocorrência MAIS RECENTE no repo
  (lição de agosto/2027: a transcrição conferida mais recente vence).
- Se um par (titulo, autor) tiver conteúdos diferentes entre meses, o
  script imprime DIVERGENTE e usa a versão mais recente; a divergência
  vai para o relatório final.
- 'Vem, Vem, Vem, Espírito Santo' (Lara Gaya): usa a versão de maio/2027
  (1018 caracteres, conferida contra o Cifra Club) — NUNCA a versão
  simplificada de março/2027 (621 caracteres). A ocorrência mais recente
  no repo (2027-09-26) já é a versão de maio; o script confere o tamanho.
- 'Oração de São Francisco': duas grafias de autor no repo
  ('Pe. Irala' e 'Pe. Casimiro Irala, sj', conteúdos diferentes). Neste
  mês usa-se UMA SÓ: ('Pe. Irala', 1029 caracteres, ocorrência mais
  recente 2027-11-07), em 01/10 (pós-comunhão) e 22/10 (final).

LEITURAS — a API de liturgia (https://liturgia.up.railway.app/v2/) NÃO
TEM dados de 2028 (testado 02/01, 16/04, 01/10, 08/10, 15/10, 22/10,
29/10 e 25/12/2028, e 01/10/2029: todos retornam
{"erro":"Não encontramos nenhuma liturgia para esta data"}; as respostas
estão guardadas em repertorio-2028/_api/api-2028-10-*.json). Por isso:
- 26º, 27º, 29º e 30º domingos: textos integrais da MESMA celebração no
  ciclo C anterior, buscados na API em 2025 (28/09, 05/10, 19/10 e
  26/10/2025; arquivos api-2025-*.json neste diretório). As leituras do
  ciclo C são idênticas; só a data muda. Títulos/cor conferidos em
  js/liturgy.js (diaLiturgico, ciclo C, verde, com Glória) e no
  calendariodaliturgia.com.br (28º: 15/10/2028, verde, ano C).
- 28º domingo (15/10/2028): a API não tem o 28º do ciclo C em nenhum ano
  coberto (em 12/10/2025 caiu a solenidade de Aparecida; 2022/2019/2016
  também sem dados). Textos transcritos da Liturgia Diária da Catedral
  São Francisco Xavier (Joinville), página do 28º Domingo do Tempo Comum
  (09/10/2016, ciclo C):
  https://www.catedraljoinville.com.br/espiritualidade/liturgia-diaria/2016-10-09
  conferidos contra https://catequisar.com.br/texto/ev/2013/out/13.htm
  (mesmo ciclo C, 13/10/2013) e contra
  https://calendariodaliturgia.com.br/2028/10/15/ (referências do dia).
  Correções aplicadas na transcrição: 'Naamã disse estão' -> 'então';
  'E os outro nove' -> 'E os outros nove'; aspas simples -> “ ” no
  padrão da API; 'Naqueles dias:' -> 'Naqueles dias,' no padrão da API.
  Referências: 2Rs 5,14-17 · Sl 97(98),1.2-3ab.3cd-4 · 2Tm 2,8-13 ·
  Lc 17,11-19. Arquivo api-2028-10-15.json neste diretório.
"""
import json
import glob
import re
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent  # workspace/ministerio-sagrada-familia
OUT = BASE / "repertorio-2028" / "outubro"

FIXOS = json.load(open(BASE / "repertorio-2027" / "_fixos.json", encoding="utf-8"))

# (momento, titulo, autor) por domingo — ordem = opção 1, 2, 3
PLANO = {
    "2028-10-01": {  # 26º Domingo do Tempo Comum (ano C) — rico e Lázaro
        "entrada": [
            ("O Espírito do Senhor Repousa Sobre Mim", "Pe. José Weber"),
            ("A lei do Senhor é perfeita", "Músicas Católicas"),
            ("Vem, Vem, Vem, Espírito Santo", "Lara Gaya"),
        ],
        "oferendas": [
            ("Um Coração para Amar", "Pe. Zezinho"),
            ("De Mãos Estendidas", "Coral Palestrina"),
            ("Sabes, Senhor", "Caminho de Fé"),
        ],
        "comunhao": [
            ("Vinde a Mim", "Grupo Chamas"),
            ("Eu sou o pão vivo descido do céu", "Carlos Silva"),
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
        ],
        "pos-comunhao": [
            ("Oração de São Francisco", "Pe. Irala"),
            ("Em Tudo Dai Graças", "Ministério Santo Sopro"),
            ("Te louvo, Senhor", "João Pedro Limeira"),
        ],
        "final": [
            ("Ide por Todo o Mundo", "Renato Caron"),
            ("Eu Creio Num Mundo Novo", "Pe. Geraldo Pennock"),
            ("Senhor Fazei de Mim (Um Instrumento de Tua Paz)", "Marcelo Falcão"),
        ],
    },
    "2028-10-08": {  # 27º Domingo do Tempo Comum (ano C) — fé e serviço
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
    "2028-10-15": {  # 28º Domingo do Tempo Comum (ano C) — gratidão (dez leprosos)
        "entrada": [
            ("Aclamai a Deus", "Marcelo Oliveira"),
            ("Exulte de Alegria Quem Busca a Deus", "Frei Joaquim Fonseca"),
            ("Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib"),
        ],
        "oferendas": [
            ("As Sementes que Me Deste", "José Acácio Santana"),
            ("Bendito Seja Deus Pai", "Pe. José Cândido da Silva"),
            ("Em Tuas Mãos", "Comunidade Católica Palavra Viva"),
        ],
        "comunhao": [
            ("O Senhor é a minha luz e salvação", "Católicas"),
            ("Com Amor Eterno Eu Te Amei", "Irmã Míria T. Kolling"),
            ("Pão da Vida", "Eliana Ribeiro"),
        ],
        "pos-comunhao": [
            ("Cantai ao Senhor", "Vaninha"),
            ("As Misericórdias do Senhor", "Irmã Kelly Patrícia"),
            ("Magnificat", "Irmã Míria T. Kolling"),
        ],
        "final": [
            ("Tu És a Razão da Jornada", "José Acácio Santana"),
            ("Anunciaremos Teu Reino", "Pe. José Weber / Cristóbal Halffter"),
            ("Ave Maria, Cheia de Graça", "CNBB (Hinário Litúrgico)"),
        ],
    },
    "2028-10-22": {  # 29º Domingo do Tempo Comum (ano C) — oração perseverante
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
    "2028-10-29": {  # 30º Domingo do Tempo Comum (ano C) — fariseu e publicano
        "entrada": [
            ("Deus é Amor", "Pe. Ezequiel Dal Pozzo"),
            ("Amai-vos", "Marcos Pavan"),
            ("Reunidos Aqui", "Católica Jovem"),
        ],
        "oferendas": [
            ("Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
            ("As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"),
            ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
        ],
        "comunhao": [
            ("Como o Pai Me Amou", "José Miguel Cubeles"),
            ("Eu Sou o Pão da Vida", "Padre Cícero Roberto Vieira"),
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
        ],
        "pos-comunhao": [
            ("A Voz do Meu Senhor", "Pe. Zezinho"),
            ("O Senhor É Meu Pastor (Salmo 23)", "Chamados a Viver"),
            ("Te Amarei, Senhor", "Pe. Zezinho"),
        ],
        "final": [
            ("À Senhora Aparecida", "Pe. Zezinho"),
            ("Ide Pelo Mundo", "Pe. José Cândido da Silva"),
            ("Brilhe a Vossa Luz", "CNBB"),
        ],
    },
}

# Leituras por domingo: arquivo da API (ciclo C 2025) ou transcrito (28º).
LEITURAS_FONTE = {
    "2028-10-01": OUT / "api-2025-09-28.json",
    "2028-10-08": OUT / "api-2025-10-05.json",
    "2028-10-15": OUT / "api-2028-10-15.json",
    "2028-10-22": OUT / "api-2025-10-19.json",
    "2028-10-29": OUT / "api-2025-10-26.json",
}


def norm_ref(r):
    r = r.replace(", ", ",")
    return r


def fix_texto(t):
    return t.strip()


def carregar_catalogo():
    """(titulo, autor) -> lista de (arquivo, entrada), em ordem cronológica
    (dezembro/2026 primeiro, depois 2027 por data)."""
    arquivos = sorted(glob.glob(str(BASE / "repertorio-dezembro" / "2026-12-*.json")))
    arquivos += sorted(glob.glob(str(BASE / "repertorio-2027" / "*" / "2027-*.json")))
    arquivos.sort(key=lambda p: re.search(r"(20\d\d-\d\d-\d\d)", p).group(1))
    cat = {}
    for p in arquivos:
        try:
            j = json.load(open(p, encoding="utf-8"))
        except Exception:
            continue
        if not isinstance(j, dict) or "musicas" not in j:
            continue
        for m in j["musicas"]:
            cat.setdefault((m["titulo"], m["autor"]), []).append((p, m))
    return cat


def leituras_de(data):
    api = json.load(open(LEITURAS_FONTE[data], encoding="utf-8"))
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
            "texto": fix_texto(sl["texto"]),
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
    return api["liturgia"], resumo, lc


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
        # conferência específica: Vem, Vem, Vem, Espírito Santo tem que ser a de maio (1018)
        for m in musicas:
            if m["titulo"] == "Vem, Vem, Vem, Espírito Santo":
                assert len(m["conteudo"]) == 1018, f"versão errada de Vem, Vem, Vem: {len(m['conteudo'])} chars"
        # fixos na ordem litúrgica: ato-penitencial, gloria, santo, cordeiro
        for fx in ["ato-penitencial", "gloria", "santo", "cordeiro"]:
            musicas.append(dict(FIXOS[fx]))
        # ordena na ordem litúrgica dos momentos
        ordem = ["entrada", "ato-penitencial", "gloria", "oferendas", "santo",
                 "cordeiro", "comunhao", "pos-comunhao", "final"]
        musicas.sort(key=lambda m: ordem.index(m["momento"]))
        titulo, resumo, lc = leituras_de(data)
        j = {
            "data": data,
            "titulo": titulo,
            "cor": "verde",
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
        print("  ", k, "->", files)
        for p, m in cat[k]:
            print(f"     {p.split('/')[-1]} | tom {m['tom']} | conteudo {len(m['conteudo'])} | yt {(m.get('youtube') or '-')[:50]}")


if __name__ == "__main__":
    main()
