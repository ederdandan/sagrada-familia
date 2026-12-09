# -*- coding: utf-8 -*-
"""Monta os JSONs do repertório de FEVEREIRO/2028 (5º–8º Domingo do Tempo
Comum, Ano C, verde, com Glória) no formato de dezembro/2026 e março/2027.

Fontes das leituras: API liturgia.up.railway.app NÃO tem 2028 (retorna
"Não encontramos nenhuma liturgia para esta data" para qualquer dia de
2028). Como o ciclo dominical é o C, as leituras são as mesmas dos
domingos correspondentes de 2025 (09/02, 16/02, 23/02 e 02/03/2025),
baixadas para repertorio-2028/fevereiro/_api/api-2028-02-*.json e
conferidas contra o lecionário (CNBB/Paulus): referências e textos
idênticos. Duas correções aplicadas sobre os dados da API (ver CORRECOES):
- 13/02: a API traz "Lv 17, 5-8" mas o título e o texto são de Jeremias
  (Jr 17,5-8) — confirmado pela CNBB.
- 20/02: a API traz "Sl 11(12)" mas o texto é o Sl 103 ("Bendize, ó minha
  alma, ao Senhor...") — confirmado pelo lecionário (Paulus).

Músicas: TODAS reutilizadas do catálogo já verificado de dezembro/2026 e
2027 (conteúdo byte-idêntico, mesmo id). Nenhuma música nova. Os 4 cantos
fixos vêm de repertorio-2027/marco/_fixos.json, byte a byte.

Uso: python3 build_fevereiro.py
"""
import hashlib
import json
import re
import sys
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent.parent  # workspace/ministerio-sagrada-familia
MES = BASE / "repertorio-2028" / "fevereiro"
sys.path.insert(0, str(BASE / "repertorio-2027"))
from canonizar_ids import parse_values  # noqa: E402

# (data, titulo, cor) — conferidos em js/liturgy.js (diaLiturgico) e na API
# (equivalentes 2025, ciclo C).
MISSAS = [
    ("2028-02-06", "5º Domingo do Tempo Comum", "verde", "api-2028-02-06.json"),
    ("2028-02-13", "6º Domingo do Tempo Comum", "verde", "api-2028-02-13.json"),
    ("2028-02-20", "7º Domingo do Tempo Comum", "verde", "api-2028-02-20.json"),
    ("2028-02-27", "8º Domingo do Tempo Comum", "verde", "api-2028-02-27.json"),
]

# Correções de referência sobre os dados da API (ver docstring).
CORRECOES = {
    "2028-02-13": {"primeira_leitura": "Jr 17, 5-8"},
    "2028-02-20": {"salmo": "Sl 102(103)"},
}

# Seleção de músicas variáveis: (momento, titulo, autor).
# Todas existem no catálogo 2026/2027 com UMA única transcrição.
SELECAO = {
    "2028-02-06": [
        ("entrada", "A Barca (Pescador de Homens)", "Cesáreo Gabarain"),
        ("entrada", "Eis-me aqui, Senhor", "Pe. Pedro Brito Guimarães / Frei Fabreti"),
        ("entrada", "Senhor, Se Tu Me Chamas", "Frei Luiz Carlos Susin"),
        ("oferendas", "As Nossas Ofertas de Vinho e de Pão", "Maria de Fátima de Oliveira / André J. Zamur"),
        ("oferendas", "A Nossa Oferta Apresentamos no Altar", "Maria de Fátima de Oliveira / Frei Joel Postma"),
        ("oferendas", "Bendito Sejais, Senhor", "Hinário Litúrgico da CNBB (letra: Frei José Moacyr Cadenassi; música: Pe. Ney Brasil)"),
        ("comunhao", "Vinde a Mim Todos Vós", "Marcus Vinícius Lima"),
        ("comunhao", "Fica Conosco, Senhor", "Pe. João Carlos"),
        ("comunhao", "Pão da Vida", "Eliana Ribeiro"),
        ("pos-comunhao", "Obrigado, Senhor", "Martin Valverde"),
        ("pos-comunhao", "Sempre Te Darei Graças", "Coral Pequenos Cantores de Curitiba"),
        ("pos-comunhao", "Vou Cantar Teu Amor", "Pe. Fábio de Melo"),
        ("final", "Ide por Todo o Mundo", "Renato Caron"),
        ("final", "Envia-me, Senhor", "Juventude Missionária"),
        ("final", "Virgem do silêncio", "Pe. Jonas Abib"),
    ],
    "2028-02-13": [
        ("entrada", "Bem-Aventurados", "Marcos da Matta e Cristiane da Matta"),
        ("entrada", "Alegrai-vos Sempre no Senhor", "Pe. Joãozinho"),
        ("entrada", "O Senhor É Minha Luz", "Pe. Jocy Rodrigues"),
        ("oferendas", "Recebe, Senhor, Nossa Vida", "Eliana Ribeiro (Ofertório JMJ Rio 2013)"),
        ("oferendas", "É Dom de Amor", "João de Araújo (letra) / Ir. Míria T. Kolling (música)"),
        ("oferendas", "Pão e Vinho Apresentamos com Louvor", "Pe. José Weber"),
        ("comunhao", "Bem-Aventurados os que têm um coração de pobre", "Frei Joel Postma"),
        ("comunhao", "Pão da Vida", "Eliana Ribeiro"),
        ("comunhao", "Quem Come a Minha Carne e Bebe o Meu Sangue", "Frei Wanderson Luiz Freitas, O. Carm."),
        ("pos-comunhao", "Vou Cantar Teu Amor", "Pe. Fábio de Melo"),
        ("pos-comunhao", "Graças, Pai", "Pe. Fábio de Melo"),
        ("pos-comunhao", "Muito Obrigado, Senhor", "Pe. José Freitas Campos"),
        ("final", "Estrela da Manhã", "Melissa e Mateus"),
        ("final", "Maria de Nazaré", "Padre Zezinho"),
        ("final", "Virgem do silêncio", "Pe. Jonas Abib"),
    ],
    "2028-02-20": [
        ("entrada", "Amai-vos", "Marcos Pavan"),
        ("entrada", "Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib"),
        ("entrada", "Senhor, quem entrará?", "Pe. Zezinho"),
        ("oferendas", "As Nossas Mãos Se Abrem", "José Raimundo Galvão"),
        ("oferendas", "Senhor, Aceita Nosso Vinho e Nosso Pão", "José Acácio Santana"),
        ("oferendas", "Oferta de Amor", "Ministério Koinonya de Louvor"),
        ("comunhao", "Deus É Rico em Misericórdia", "Frei Telles Ramon / Adenor Leonardo Terra"),
        ("comunhao", "Com Amor Eterno Eu Te Amei", "Irmã Míria T. Kolling"),
        ("comunhao", "Vinde a Mim", "Grupo Chamas"),
        ("pos-comunhao", "Perdão, Senhor", "Pe. Zezinho"),
        ("pos-comunhao", "Misericórdia, ó Senhor, pois pecamos", "Salmodiai ao nosso Deus"),
        ("pos-comunhao", "Salmo 102 (103) – O Senhor É Indulgente e Favorável", "Marcela Buback"),
        ("final", "É Missão de Todos Nós", "Zé Vicente"),
        ("final", "Ide, Anunciai", "Eliana Ribeiro"),
        ("final", "Maria de Nazaré", "Padre Zezinho"),
    ],
    "2028-02-27": [
        ("entrada", "Tua Palavra", "Pe. Zezinho, SCJ"),
        ("entrada", "Vida e Bíblia", "Fr. Luiz Turra"),
        ("entrada", "Reunidos Aqui", "Católica Jovem"),
        ("oferendas", "Muitos Grãos de Trigo", "José Acácio Santana"),
        ("oferendas", "As Sementes que Me Deste", "José Acácio Santana"),
        ("oferendas", "Bendito Sejas, Senhor Deus", "Maria de Fátima Oliveira / Giovani Rodrigues"),
        ("comunhao", "Eu Sou a Videira", "Marcelo Oliveira"),
        ("comunhao", "O Pão da Vida, a Comunhão", "Pe. José Weber"),
        ("comunhao", "Vós Sois o Caminho, a Verdade e a Vida", "Pe. Arcanjo Vigne"),
        ("pos-comunhao", "Bom É Louvar o Senhor", "Pe. Ney Brasil"),
        ("pos-comunhao", "Te louvo, meu Senhor", "J. Thomaz Filho e Fr. Fabreti"),
        ("pos-comunhao", "Graças, Pai", "Pe. Fábio de Melo"),
        ("final", "Um Novo Caminho", "Adair Bertoni"),
        ("final", "É Missão de Todos Nós", "Zé Vicente"),
        ("final", "Maria Imaculada", "Lindemberg Alves"),
    ],
}

# Ordem litúrgica das músicas dentro do JSON (como em março/2027).
ORDEM = ["entrada", "ato-penitencial", "gloria", "oferendas", "santo",
         "cordeiro", "comunhao", "pos-comunhao", "final"]


def catalogo():
    """(titulo, autor) -> {sha1(conteudo): registro}, só de 2026/2027."""
    cat = {}
    pat = re.compile(r"insert into public\.musicas \(([^)]*)\) values ", re.I)
    files = sorted((BASE / "supabase").glob("import-dezembro-2026-*.sql")) + \
        sorted((BASE / "supabase").glob("import-2027-*.sql"))
    for f in files:
        txt = f.read_text(encoding="utf-8")
        for m in pat.finditer(txt):
            cols = [c.strip() for c in m.group(1).split(",")]
            vals, _ = parse_values(txt, m.end())
            row = dict(zip(cols, vals))
            key = (row["titulo"].strip(), row["autor"].strip())
            h = hashlib.sha1(row["conteudo"].encode("utf-8")).hexdigest()
            ent = cat.setdefault(key, {})
            if h not in ent:
                ent[h] = {"id": row["id"], "tom": row.get("tom"),
                          "conteudo": row["conteudo"],
                          "youtube": row.get("youtube_url") or "",
                          "fonte": row.get("fonte") or "",
                          "fonte_url": row.get("fonte_url") or ""}
    return cat


def leituras(api_path, data):
    """leituras_completas + resumo, a partir do JSON da API (2025, ciclo C)."""
    d = json.loads(api_path.read_text(encoding="utf-8"))
    L = d["leituras"]
    def prim(campo):
        itens = L.get(campo, [])
        assert len(itens) == 1, f"{data} {campo}: {len(itens)} opções na API"
        return itens[0]
    p1 = prim("primeiraLeitura")
    sl = prim("salmo")
    p2 = prim("segundaLeitura")
    ev = prim("evangelho")
    corr = CORRECOES.get(data, {})
    ref1 = corr.get("primeira_leitura", p1["referencia"])
    refS = corr.get("salmo", sl["referencia"])
    completas = {
        "primeira_leitura": {"referencia": ref1, "titulo": p1["titulo"], "texto": p1["texto"]},
        "salmo": {"referencia": refS, "refrao": sl["refrao"], "texto": sl["texto"]},
        "segunda_leitura": {"referencia": p2["referencia"], "titulo": p2["titulo"], "texto": p2["texto"]},
        "evangelho": {"referencia": ev["referencia"], "titulo": ev["titulo"], "texto": ev["texto"]},
    }
    resumo = (f"1ª Leitura: {ref1} · Salmo: {refS} — refrão: {sl['refrao']} · "
              f"2ª Leitura: {p2['referencia']} · Evangelho: {ev['referencia']}")
    return completas, resumo


def main():
    cat = catalogo()
    fixos = json.loads((BASE / "repertorio-2027" / "marco" / "_fixos.json").read_text(encoding="utf-8"))
    for data, titulo, cor, api_file in MISSAS:
        completas, resumo = leituras(MES / "_api" / api_file, data)
        musicas = []
        for momento, t, a in SELECAO[data]:
            variantes = cat.get((t, a))
            assert variantes is not None, f"{data}: fora do catálogo: {t} | {a}"
            assert len(variantes) == 1, f"{data}: {t} | {a} tem {len(variantes)} transcrições"
            r = next(iter(variantes.values()))
            musicas.append({"momento": momento, "titulo": t, "autor": a,
                            "tom": r["tom"], "youtube": r["youtube"],
                            "fonte": r["fonte"], "fonte_url": r["fonte_url"],
                            "conteudo": r["conteudo"]})
        # fixos, byte a byte
        for momento in ("ato-penitencial", "gloria", "santo", "cordeiro"):
            f = fixos[momento]
            variantes = cat.get((f["titulo"], f["autor"]))
            assert variantes is not None and len(variantes) == 1
            r = next(iter(variantes.values()))
            assert r["conteudo"] == f["conteudo"], f"fixo {momento} divergiu do catálogo"
            assert r["tom"] == f["tom"] and r["youtube"] == f["youtube"]
            musicas.append(dict(f))
        musicas.sort(key=lambda m: ORDEM.index(m["momento"]))
        vistos = [m["titulo"].lower() for m in musicas]
        assert len(vistos) == len(set(vistos)), f"{data}: música repetida na missa"
        assert len(musicas) == 19, f"{data}: {len(musicas)} músicas (esperado 19)"
        doc = {"data": data, "titulo": titulo, "cor": cor, "horario": "19:00",
               "leituras": resumo, "leituras_completas": completas, "musicas": musicas}
        out = MES / f"{data}.json"
        out.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        sem_yt = [m["titulo"] for m in musicas if not m["youtube"]]
        print(f"OK {out.name}: {len(musicas)} músicas, sem YouTube: {sem_yt}")


if __name__ == "__main__":
    main()
