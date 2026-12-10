# -*- coding: utf-8 -*-
"""Monta os JSONs de agosto/2027 copiando os objetos de música EXATOS dos
JSONs já existentes no repo (dezembro/2026 a julho/2027), para que músicas
compartilhadas tenham conteúdo byte a byte idêntico (o ID é uuid5 de
título|autor — conteúdos diferentes sob o mesmo ID quebram a importação).

Uso: python3 build_agosto.py
Escreve repertorio-2027/agosto/2027-08-*.json e imprime o relatório de
conflitos (mesma chave título|autor com conteúdo diferente no repo).
"""
import json
import glob
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent  # workspace/ministerio-sagrada-familia
DIR = BASE / "repertorio-2027" / "agosto"

FIXOS = json.load(open(BASE / "repertorio-2027" / "marco" / "_fixos.json", encoding="utf-8"))

# (titulo, autor) exatos como estão no repo. Ordem: opção 1, 2, 3.
PLANO = {
    "2027-08-01": {
        "entrada": [
            ("Reunidos Aqui", "Católica Jovem"),
            ("Alegres vamos à casa do Pai", "Ir. Míria T. Kolling"),
            ("Tua Palavra", "Pe. Zezinho, SCJ"),
        ],
        "oferendas": [
            ("Pão e Vinho Apresentamos com Louvor", "Pe. José Weber"),
            ("Muitos Grãos de Trigo", "José Acácio Santana"),
            ("A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
        ],
        "comunhao": [
            ("Eu Sou o Pão da Vida", "Padre Cícero Roberto Vieira"),
            ("Eu Sou o Pão Vivo Descido do Céu", "Carlos Silva"),
            ("Pão da Vida", "Eliana Ribeiro"),
        ],
        "pos-comunhao": [
            ("Obrigado, Senhor", "Martin Valverde"),
            ("Em Tudo Dai Graças", "Ministério Santo Sopro"),
            ("Te Amarei, Senhor", "Pe. Zezinho"),
        ],
        "final": [
            ("Um Novo Caminho", "Adair Bertoni"),
            ("Sal da Terra", "Pe. Zezinho"),
            ("Ide, Anunciai", "Eliana Ribeiro"),
        ],
    },
    "2027-08-08": {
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
            ("Eis Jesus, o Pão da Vida", "Músicas Católicas"),
        ],
        "pos-comunhao": [
            ("Graças, Pai", "Pe. Fábio de Melo"),
            ("Continua, Senhor", "Pe. Zezinho"),
            ("Cântico de Simeão", "Pe. Zezinho"),
        ],
        "final": [
            ("Hoje É Tempo de Louvar a Deus", "Mons. Jonas Abib"),
            ("Quando Jesus Passar", "Pe. Zezinho"),
            ("Vem, Vem Louvar", "Arlene Hosea / Karter / Pe. Joãozinho, scj"),
        ],
    },
    "2027-08-15": {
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
            ("Oração de São Francisco", "Pe. Irala"),
            ("Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
        ],
        "final": [
            ("À Senhora Aparecida", "Pe. Zezinho"),
            ("Mãe do Céu Morena", "Pe. Zezinho"),
            ("Imaculada, Maria de Deus", "Frei Fabreti — letra: José Thomaz Filho"),
        ],
    },
    "2027-08-22": {
        "entrada": [
            ("Vem e Segue-me", "Gen Rosso"),
            ("Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
            ("Vinde Após Mim", "Paulo Cesar Brito"),
        ],
        "oferendas": [
            ("Em Tuas Mãos", "Comunidade Católica Palavra Viva"),
            ("Ofertório", "Maria do Rosário"),
            ("Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
        ],
        "comunhao": [
            ("A Quem Iremos, Senhor?", "Pe. José Weber"),
            ("Fica Conosco, Senhor", "Pe. João Carlos"),
            ("Eu Sou a Videira", "Marcelo Oliveira"),
        ],
        "pos-comunhao": [
            ("A Voz do Meu Senhor", "Pe. Zezinho"),
            ("Em Teu Altar", "Walmir Alencar / Rodrigo Pires"),
            ("Cantai ao Senhor", "Vaninha"),
        ],
        "final": [
            ("Envia, Senhor, Operários para a Messe", "Músicas Católicas"),
            ("Eu Confio em Vós", "Pe. Reginaldo Manzotti"),
            ("Vem, Vem, Vem, Espírito Santo", "Lara Gaya"),
        ],
    },
    "2027-08-29": {
        "entrada": [
            ("Senhor, Quem Entrará", "Monsenhor Jonas Abib"),
            ("A lei do Senhor é perfeita", "Músicas Católicas"),
            ("Vinde, Adoremos a Deus", "Gílson Celerino"),
        ],
        "oferendas": [
            ("Purifica-me, Senhor", "Pe. João Carlos"),
            ("Não Pediste, Meu Senhor", "Pe. Zezinho"),
            ("Por Um Pedaço de Pão", "Pe. Zezinho"),
        ],
        "comunhao": [
            ("Eu Não Sou Digno", "Pe. Zezinho, SCJ"),
            ("É Bom Estarmos Juntos", "Ir. Míria T. Kolling"),
            ("Vós Sois o Caminho, a Verdade e a Vida", "Pe. Arcanjo Vigne"),
        ],
        "pos-comunhao": [
            ("Bendize, Ó Minha Alma, ao Senhor", "Cantando a Santa Missa"),
            ("Oração da Noite", "Pe. Zezinho"),
            ("Senhor, Meu Deus, Obrigado, Senhor!", "CNBB"),
        ],
        "final": [
            ("Maria, Mãe dos Caminhantes", "Pe. Geraldo Pennock"),
            ("Maria de Nazaré", "Padre Zezinho"),
            ("Salve Rainha", "Iahweh"),
        ],
    },
}

# Títulos conforme js/liturgy.js (o app detecta a solenidade pelo título).
TITULOS = {
    "2027-08-01": ("18º Domingo do Tempo Comum", "verde"),
    "2027-08-08": ("19º Domingo do Tempo Comum", "verde"),
    "2027-08-15": ("Assunção de Nossa Senhora", "branco"),
    "2027-08-22": ("21º Domingo do Tempo Comum", "verde"),
    "2027-08-29": ("22º Domingo do Tempo Comum", "verde"),
}


def carregar_catalogo():
    """(titulo, autor) -> objeto da música; e lista de conflitos."""
    cat = {}
    conflitos = []
    arquivos = sorted(
        glob.glob(str(BASE / "repertorio-dezembro" / "*.json"))
        + glob.glob(str(BASE / "repertorio-2027" / "janeiro" / "*.json"))
        + glob.glob(str(BASE / "repertorio-2027" / "fevereiro" / "*.json"))
        + glob.glob(str(BASE / "repertorio-2027" / "marco" / "*.json"))
        + glob.glob(str(BASE / "repertorio-2027" / "abril" / "*.json"))
        + glob.glob(str(BASE / "repertorio-2027" / "maio" / "*.json"))
        + glob.glob(str(BASE / "repertorio-2027" / "junho" / "*.json"))
    )
    for f in arquivos:
        if "_fixos" in f or "api-" in f:
            continue
        try:
            j = json.load(open(f, encoding="utf-8"))
        except json.JSONDecodeError:
            print(f"AVISO: ignorado (JSON inválido no momento, outro agente escrevendo?): {f}")
            continue
        if "musicas" not in j:
            continue
        for m in j["musicas"]:
            key = (m["titulo"], m["autor"])
            if key in cat and cat[key] != m:
                conflitos.append((key, f))
            cat.setdefault(key, m)
    # Preferências explícitas: quando o repo tem 2 transcrições da mesma
    # música, usa a versão de março/2027 (unificação deliberada do
    # coordenador de março — a de 21/03 é a versão CNBB, padrão litúrgico;
    # a de 07/03 traz os marcadores de seção).
    for (titulo, autor), arquivo in {
        ("Oração de São Francisco", "Pe. Irala"): "repertorio-2027/marco/2027-03-21.json",
        ("À Senhora Aparecida", "Pe. Zezinho"): "repertorio-2027/marco/2027-03-07.json",
    }.items():
        j = json.load(open(BASE / arquivo, encoding="utf-8"))
        for m in j["musicas"]:
            if m["titulo"] == titulo and m["autor"] == autor:
                cat[(titulo, autor)] = m
    return cat, conflitos


def leituras(api):
    """Monta 'leituras' (resumo) e 'leituras_completas' a partir da API."""
    L = api["leituras"]
    p = L["primeiraLeitura"][0]
    s = L["salmo"][0]
    g = L["segundaLeitura"][0]
    e = L["evangelho"][0]
    resumo = (
        f"1ª Leitura: {p['referencia']} · Salmo: {s['referencia']} — refrão: {s['refrao']} "
        f"· 2ª Leitura: {g['referencia']} · Evangelho: {e['referencia']}"
    )
    # Título do Evangelho sem o ✠ (padrão de dezembro/janeiro).
    # A API usa U+2720 (cruz de Malta); dezembro usava U+271D (cruz latina).
    titulo_ev = e["titulo"].replace("\u2720", "").replace("\u271d", "").replace("\xa0", " ").strip()
    titulo_ev = " ".join(titulo_ev.split())
    completas = {
        "primeira_leitura": {"referencia": p["referencia"], "titulo": p["titulo"], "texto": p["texto"]},
        "salmo": {"referencia": s["referencia"], "refrao": s["refrao"], "texto": s["texto"]},
        "segunda_leitura": {"referencia": g["referencia"], "titulo": g["titulo"], "texto": g["texto"]},
        "evangelho": {"referencia": e["referencia"], "titulo": titulo_ev, "texto": e["texto"]},
    }
    return resumo, completas


def main():
    cat, conflitos = carregar_catalogo()
    print(f"catálogo: {len(cat)} músicas únicas")
    if conflitos:
        print("CONFLITOS no repo (mesma chave, conteúdo diferente):")
        for k, f in sorted(set(conflitos)):
            print(f"  {k} em {f}")
    else:
        print("sem conflitos de conteúdo no repo")

    for data, momentos in PLANO.items():
        titulo, cor = TITULOS[data]
        api = json.load(open(DIR / f"api-{data}.json", encoding="utf-8"))
        resumo, completas = leituras(api)
        # Confere título/cor com a API (a API traz 'Missa do Dia - ...' na
        # Assunção; o título usado é o de js/liturgy.js).
        assert api["liturgia"].split(" - ")[-1].strip().startswith(titulo.split(" ")[0]) or titulo in api["liturgia"] or data == "2027-08-15", (data, api["liturgia"])
        assert api["cor"].lower() == cor, (data, api["cor"], cor)
        musicas = []
        for momento in ["entrada", "ato-penitencial", "gloria", "oferendas", "santo", "cordeiro", "comunhao", "pos-comunhao", "final"]:
            if momento in ("ato-penitencial", "santo", "cordeiro", "gloria"):
                musicas.append(dict(FIXOS[momento]))
            else:
                for t, a in momentos[momento]:
                    if (t, a) not in cat:
                        raise SystemExit(f"FALTA NO CATÁLOGO: {t!r} | {a!r} (missa {data}, {momento})")
                    m = dict(cat[(t, a)])
                    m["momento"] = momento
                    musicas.append(m)
        # Validação da missa
        cont = Counter(m["momento"] for m in musicas)
        assert len(musicas) == 19, (data, len(musicas))
        assert cont["entrada"] == cont["oferendas"] == cont["comunhao"] == cont["pos-comunhao"] == cont["final"] == 3, (data, cont)
        assert cont["ato-penitencial"] == cont["gloria"] == cont["santo"] == cont["cordeiro"] == 1, (data, cont)
        titulos = [m["titulo"] for m in musicas]
        assert len(titulos) == len(set(titulos)), (data, "título duplicado na missa")
        for m in musicas:
            assert m.get("fonte_url"), (data, m["titulo"], "sem fonte_url")
            assert m["conteudo"].startswith("Tom: "), (data, m["titulo"], "conteúdo sem Tom:")
        out = {
            "data": data,
            "titulo": titulo,
            "cor": cor,
            "horario": "19:00",
            "leituras": resumo,
            "leituras_completas": completas,
            "musicas": musicas,
        }
        path = DIR / f"{data}.json"
        path.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        sem_yt = [m["titulo"] for m in musicas if not m.get("youtube")]
        print(f"OK {data} — {titulo} ({cor}): 19 músicas, sem youtube: {sem_yt}")


if __name__ == "__main__":
    main()
