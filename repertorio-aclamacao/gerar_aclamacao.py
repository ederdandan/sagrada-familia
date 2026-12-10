#!/usr/bin/env python3
"""Gera os arquivos de importação dos versículos da Aclamação ao Evangelho
dos domingos.

Fonte: Escola de Liturgia (https://escoladeliturgia.com.br/liturgia/DD-MM-AAAA/,
textos da CNBB) — páginas brutas já salvas em repertorio-aclamacao/_fonte/<AAAA-MM-DD>.html;
nada é buscado da internet aqui. Segunda fonte de conferência: liturgia.mexy.dev
(todas as 55 conferidas: versículo e refrão batem 55/55) e minhabibliacatolica.com
(só cobre 2026; conferida 2026-12-27, bate).

Escopo: os mesmos 55 domingos do lote de salmos — 13, 20 e 27/12/2026 + os
52 domingos de 2027. (25/12/2026, 25/12/2027 e os dias 14–19/12/2026 não são
domingos e ficam fora deste lote.)

Regras:
- Uma música por versículo distinto (refrão + versículo normalizados:
  sem acento, minúsculas, sem pontuação). Mesmo versículo em vários
  domingos = uma música só, reutilizada nos itens. Versículos que só
  diferem em pontuação (ex.: Jo 3,16 em 28/02 e 07/03/2027) = uma música só.
- Título: "Aclamação — <primeiras palavras do versículo>" (até 55 caracteres,
  cortado no fim de uma palavra). Se dois versículos diferentes derem o
  mesmo título, o título ganha a festa para distinguir.
- Autor NULL, tom NULL (sem acordes), origem 'web', fonte 'Escola de
  Liturgia (CNBB)', fonte_url da página do dia.
- Música id = uuid5('musica:<titulo>|') — mesmo esquema do canonizar_ids.py.
- Item id = uuid5('item:<missa_id>|aclamacao|0'); missa id =
  uuid5('missa:<data>') — conferido contra os SQLs já importados.
- Item sempre OPCIONAL: a coluna 'oficial' não entra no insert (default
  false). Nunca oficial — o versículo está sem cifra.
- Escolha quando a página traz 2 aclamações (a 1ª é a do dia; a 2ª é de
  outra missa/opção — vigília ou evangelho alternativo). A escolha foi
  feita pelo evangelho da missa local (repertorio-2027/*/ e
  repertorio-dezembro/):
  * 2026-12-27: 1ª (Cl 3,15a.16a) — Ev Lc 2,22-40; 2ª (Hb 1,1-2) é da
    opção alternativa de 2ª leitura, ignorada.
  * 2027-01-10: 1ª (Mc 9,6) — Ev Mc 1,7-11; 2ª (Jo 1,29) é do evangelho
    alternativo (ciclo A), ignorada.
  * 2027-03-07: 1ª (Jo 3,16) — Ev Jo 3,14-21; 2ª (Jo 8,12) é do evangelho
    alternativo (escrutínios), ignorada.
  * 2027-07-04: 2ª (Mt 16,18) — Ev Mt 16,13-19 (Santos Pedro e Paulo);
    1ª (Jo 21,17d) é da Missa da Vigília, ignorada.
  * 2027-08-15: 2ª ("Maria é elevada ao céu") — Ev Lc 1,39-56 (Assunção);
    1ª (Lc 11,28) é da Missa da Vigília, ignorada.
  * 2027-12-26: 1ª (Cl 3,15a.16a) — Ev Lc 2,41-52; 2ª (At 16,14b) é da
    opção alternativa, ignorada.
  * 2027-05-16: as 2 seções são idênticas (Pentecostes) — usa-se a 1ª.
- Textos fiéis à fonte, normalizados só em NFC (algumas páginas trazem
  caracteres decompostos, ex.: "João", "nós" — guardados na forma composta).
  Versículos sem ponto final na fonte (14/02, 28/03 e 05/12/2027) ficam
  sem ponto, como vieram.
- Referência vazia na fonte (Pentecostes 16/05/2027 e Assunção 15/08/2027):
  o versículo não tem referência bíblica — fica "não informada na fonte"
  no conteúdo. Em 30/05/2027 a referência vem no rótulo da seção
  ("Cf. Jo 17,17B.a"), não num span próprio.

Saídas:
- repertorio-aclamacao/aclamacao-catalogo.json (músicas: novas + reutilizadas)
- repertorio-aclamacao/<AAAA-MM>/<AAAA-MM-DD>.json (1 por domingo, mesmo
  formato dos JSONs de repertório: data, titulo, cor, horario, leituras,
  leituras_completas.aclamacao, musicas:[{momento:'aclamacao', ...}])
- supabase/import-aclamacao-<AAAA-MM-DD>.sql (1 por domingo, idempotente:
  insert da música nova + insert do item; sem insert de missa, que já
  existe no banco)

NADA é importado por este script — só arquivos. A importação é depois,
com validação do Eder, via pg_net como os lotes anteriores.
"""
import glob
import json
import os
import re
import html
import unicodedata
import uuid
from collections import OrderedDict

DNS = uuid.NAMESPACE_DNS
BASE = 'repertorio-aclamacao'
FONTE_URL = 'https://escoladeliturgia.com.br/liturgia/{dd}-{m}-{y}/'

# Datas dos 55 domingos (ordem cronológica) — as mesmas do lote de salmos
import datetime
DOMINGOS = ['2026-12-13', '2026-12-20', '2026-12-27']
_d = datetime.date(2027, 1, 3)
while _d.year == 2027:
    DOMINGOS.append(_d.isoformat())
    _d += datetime.timedelta(days=7)
DOMINGOS = sorted(set(DOMINGOS))
assert len(DOMINGOS) == 55, len(DOMINGOS)

# Qual seção da página vale para a missa (índice 0 = 1ª). Ver docstring.
ESCOLHA = {
    '2027-07-04': 1,  # Mt 16,18 (Ev Mt 16,13-19); 1ª é da Vigília (Jo 21,17d)
    '2027-08-15': 1,  # "Maria é elevada ao céu" (Ev Lc 1,39-56); 1ª é da Vigília (Lc 11,28)
}
# Verificação: o versículo escolhido tem que ser este (protege contra re-execução
# com a página mudada). Normalizado.
ESPERADO = {
    '2026-12-27': 'que a paz de cristo reine em vossos coracoes',
    '2027-01-10': 'abriram se os ceus e fez se ouvir a voz do pai',
    '2027-03-07': 'tanto deus amou o mundo que lhe deu seu filho unico',
    '2027-07-04': 'tu es pedro e sobre esta pedra eu irei construir',
    '2027-08-15': 'maria e elevada ao ceu alegram se os coros dos anjos',
    '2027-12-26': 'que a paz de cristo reine em vossos coracoes',
}


def norm(s):
    s = unicodedata.normalize('NFD', s or '').encode('ascii', 'ignore').decode()
    s = re.sub(r'[^a-z0-9 ]', ' ', s.lower())
    return re.sub(r'\s+', ' ', s).strip()


def nfc(s):
    return unicodedata.normalize('NFC', (s or '').strip())


def limpar_html(s):
    s = re.sub(r'<br\s*/?>', '\n', s)
    s = re.sub(r'<[^>]+>', '', s)
    s = html.unescape(s)
    s = re.sub(r'[ \t]+', ' ', s)
    linhas = [ln.strip() for ln in s.split('\n')]
    return '\n'.join(ln for ln in linhas if ln)


def parse_pagina(iso):
    h = open(f'{BASE}/_fonte/{iso}.html', encoding='utf-8').read()
    secs = re.findall(r'<section class="parte parte--aclamacao".*?</section>', h, re.S)
    out = []
    for s in secs:
        ref = re.search(r'<span class="parte__ref">(.*?)</span>', s, re.S)
        if ref:
            ref = limpar_html(ref.group(1))
        else:
            rot = re.search(r'<p class="parte__rotulo">(.*?)</p>', s, re.S)
            rot = limpar_html(rot.group(1)) if rot else ''
            ref = re.sub(r'^Aclamação Ao Evangelho\s*', '', rot, flags=re.I).strip()
        txt = re.search(r'<div class="parte__texto">(.*?)</div>', s, re.S)
        txt = limpar_html(txt.group(1)) if txt else ''
        m = re.search(r'R\.\s*(.*?)\s*V\.\s*(.*)', txt, re.S)
        if m:
            refrao, vers = m.group(1).strip(), m.group(2).strip()
        else:
            refrao, vers = '', txt
        out.append({
            'referencia': nfc(ref),
            'refrao': nfc(re.sub(r'\s+', ' ', refrao)),
            'versiculo': nfc(re.sub(r'\s+', ' ', vers)),
        })
    return out


def sql_str(v):
    if v is None:
        return 'NULL'
    return "'" + str(v).replace("'", "''") + "'"


def musica_id(titulo):
    return str(uuid.uuid5(DNS, 'musica:' + titulo + '|'))


# Exceção dezembro/2026: as 4 missas importadas de dezembro/2026 (12, 13, 20
# e 27/12) foram apagadas no app entre 21:04 e 23:31 de 09/12/2026 e a missa
# de 13/12 foi recriada à mão no app (id c1184220, 18:30, 9 cantos oficiais
# escolhidos à mão). Só 13/12 tem missa viva no banco; 20/12 e 27/12 estão
# pendentes de decisão do Eder (ver README) e NÃO têm missa para receber a
# aclamação — os SQLs deles continuam apontando para as missas apagadas e não
# podem ser importados como estão.
MISSA_ID_VIVO = {'2026-12-13': 'c1184220-fae4-4b1a-b8d4-dd2782c8fcdc'}


def missa_id(data):
    return MISSA_ID_VIVO.get(data) or str(uuid.uuid5(DNS, 'missa:' + data))


# --- confere os ids de missa contra os SQLs já importados -------------------
_ids_sql = {}
for f in glob.glob('supabase/import-*.sql'):
    s = open(f, encoding='utf-8').read()
    for m in re.finditer(
        r"insert into public\.missas \(id, data, horario, titulo, cor, observacoes\) "
        r"values \('([^']+)', '(\d{4}-\d{2}-\d{2})'", s
    ):
        _ids_sql[m.group(2)] = m.group(1)
for d in DOMINGOS:
    if d in MISSA_ID_VIVO:
        continue  # id vivo difere de propósito do SQL importado (ver acima)
    assert _ids_sql.get(d) == missa_id(d), f'missa id divergente em {d}'

# --- lê as aclamações das páginas salvas ------------------------------------
domingos = []  # {data, referencia, refrao, versiculo, liturgia}
for iso in DOMINGOS:
    secs = parse_pagina(iso)
    assert len(secs) >= 1, f'{iso}: sem aclamação na fonte'
    idx = ESCOLHA.get(iso, 0)
    assert idx < len(secs), f'{iso}: escolha {idx} fora do alcance ({len(secs)} seções)'
    if len(secs) > 1:
        print(f'AVISO {iso}: página trouxe {len(secs)} aclamações; usada a {idx + 1}ª '
              f'({secs[idx]["referencia"] or secs[idx]["versiculo"][:40]}), '
              f'ignorada(s): {[s["referencia"] or s["versiculo"][:30] for i, s in enumerate(secs) if i != idx]}')
    s = secs[idx]
    if iso in ESPERADO:
        assert norm(s['versiculo']).startswith(ESPERADO[iso]), f'{iso}: versículo escolhido divergente: {s["versiculo"][:60]}'
    assert s['versiculo'], f'{iso}: versículo vazio'
    assert s['refrao'], f'{iso}: refrão vazio'
    domingos.append({'data': iso, **s})

# --- agrupa por (refrão + versículo) normalizados ---------------------------
grupos = OrderedDict()
for d in domingos:
    grupos.setdefault((norm(d['refrao']), norm(d['versiculo'])), []).append(d)

musicas = []
for (_ref, _ver), ds in grupos.items():
    ds_sorted = sorted(ds, key=lambda x: x['data'])
    d0 = ds_sorted[0]
    musicas.append({
        'datas': [d['data'] for d in ds_sorted],
        'referencia': d0['referencia'],
        'refrao': d0['refrao'],
        'versiculo': d0['versiculo'],
        'festa': None,
    })


def titulo_de(m, festa=None):
    # Primeiras palavras do versículo, até 55 caracteres, no fim de uma palavra.
    # Sem deixar o título terminar numa palavrinha solta ("e", "que", "de"...).
    v = m['versiculo']
    curto = v if len(v) <= 55 else v[:55].rsplit(' ', 1)[0]
    curto = curto.strip(' .,;:!?—-')
    while True:
        partes = curto.rsplit(' ', 1)
        if len(partes) == 2 and partes[1].lower().strip('.,;:!?') in {
                'e', 'que', 'de', 'do', 'da', 'dos', 'das', 'em', 'o', 'a', 'os',
                'as', 'se', 'me', 'meu', 'minha', 'teu', 'tua', 'seu', 'sua',
                'nosso', 'nossa', 'vosso', 'vossa', 'este', 'esta', 'isto',
                'esse', 'essa', 'isso', 'um', 'uma', 'uns', 'umas', 'na', 'no',
                'nas', 'nos', 'ao', 'aos', 'à', 'às', 'por', 'pelo', 'pela',
                'pelos', 'pelas', 'com', 'num', 'numa'}:
            curto = partes[0].strip(' .,;:!?—-')
        else:
            break
    t = f'Aclamação — {curto}'
    if festa:
        t += f' ({festa})'
    return t


def conteudo_de(m):
    ref = m['referencia'] or 'não informada na fonte'
    return ('SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.\n'
            f'Referência: {ref}\n\n[Refrão]\n{m["refrao"]}\n\n[Versículo]\n{m["versiculo"]}')


# título da missa, para desambiguar só se houver colisão de título
def festa_de(iso):
    pats = [p for p in glob.glob(f'repertorio-2027/*/{iso}.json') if '_api' not in p] \
        + glob.glob(f'repertorio-dezembro/{iso}.json')
    j = json.load(open(pats[0], encoding='utf-8'))
    return j.get('titulo')


for m in musicas:
    m['titulo'] = titulo_de(m)
    m['conteudo'] = conteudo_de(m)
    assert 1 <= len(m['titulo']) <= 200, m['titulo']
    assert len(m['conteudo']) <= 40000
    m['id'] = musica_id(m['titulo'])
    m['reutilizada'] = None

# colisão de título entre versículos diferentes -> festa no título
vistos = {}
for m in musicas:
    if m['titulo'] in vistos:
        outro = vistos[m['titulo']]
        for mm in (outro, m):
            if not mm.get('festa'):
                mm['festa'] = festa_de(mm['datas'][0])
                mm['titulo'] = titulo_de(mm, mm['festa'])
                mm['id'] = musica_id(mm['titulo'])
        print(f'AVISO: título repetido, desambiguado com a festa: {m["titulo"]}')
    vistos[m['titulo']] = m

# colisões de id / título
live_ids = set(json.load(open('/tmp/live_ids.json')))
novos = [m for m in musicas if not m['reutilizada']]
assert len({m['id'] for m in novos}) == len(novos), 'ids duplicados entre as novas'
assert not ({m['id'] for m in novos} & live_ids), 'id novo colide com o acervo'
assert len({norm(m['titulo']) for m in novos}) == len(novos), 'títulos duplicados'

# --- quase-reutilização: o versículo exato já existe cifrado no acervo? -----
live = json.load(open('/tmp/live_musicas.json'))
for m in musicas:
    for x in live:
        c = norm(x.get('conteudo') or '')
        if c and norm(m['versiculo']) in c:
            print(f'QUASE-REUTILIZAÇÃO {m["datas"][0]}: versículo dentro de '
                  f'"{x["titulo"]}" (tom {x.get("tom")}) — conferir se é a mesma música')

# --- catálogo ----------------------------------------------------------------
os.makedirs(BASE, exist_ok=True)
catalogo = []
for m in musicas:
    d0 = m['datas'][0]
    y, mo, dd = d0.split('-')
    catalogo.append({
        'id': m['id'],
        'titulo': m['titulo'],
        'autor': None,
        'tom': None,
        'conteudo': m['conteudo'],
        'youtube_url': None,
        'fonte': 'Escola de Liturgia (CNBB)',
        'fonte_url': FONTE_URL.format(dd=dd, m=mo, y=y),
        'origem': 'web',
        'referencia': m['referencia'],
        'refrao': m['refrao'],
        'domingos': m['datas'],
        'reutilizada_do_acervo': False,
    })
with open(f'{BASE}/aclamacao-catalogo.json', 'w', encoding='utf-8') as f:
    json.dump(catalogo, f, ensure_ascii=False, indent=2)

# --- JSON por domingo + SQL por domingo ---------------------------------------
por_data = {d['data']: d for d in domingos}
por_musica = {}
for m in musicas:
    for dt in m['datas']:
        por_musica[dt] = m


def info_missa(iso):
    pats = [p for p in glob.glob(f'repertorio-2027/*/{iso}.json') if '_api' not in p] \
        + glob.glob(f'repertorio-dezembro/{iso}.json')
    assert pats, f'sem JSON de repertório para {iso}'
    j = json.load(open(pats[0], encoding='utf-8'))
    return j.get('titulo'), j.get('cor'), j.get('horario'), j.get('leituras')


n_sql = 0
for iso in DOMINGOS:
    d = por_data[iso]
    m = por_musica[iso]
    titulo_missa, cor, horario, leituras = info_missa(iso)
    mid = missa_id(iso)
    item_id = str(uuid.uuid5(DNS, f'item:{mid}|aclamacao|0'))
    y, mo, dd = iso.split('-')
    fonte_url = FONTE_URL.format(dd=dd, m=mo, y=y)

    j = {
        'data': iso,
        'titulo': titulo_missa,
        'cor': cor,
        'horario': horario,
        'leituras': leituras,
        'leituras_completas': {
            'aclamacao': {
                'referencia': d['referencia'],
                'refrao': d['refrao'],
                'versiculo': d['versiculo'],
            }
        },
        'musicas': [{
            'momento': 'aclamacao',
            'titulo': m['titulo'],
            'autor': None,
            'tom': None,
            'conteudo': m['conteudo'],
            'youtube': None,
            'fonte': 'Escola de Liturgia (CNBB)',
            'fonte_url': fonte_url,
            'origem': 'web',
            'musica_id': m['id'],
            'reutilizada_do_acervo': False,
        }],
    }
    mes_dir = f"{BASE}/{iso[:4]}-{iso[5:7]}"
    os.makedirs(mes_dir, exist_ok=True)
    with open(f'{mes_dir}/{iso}.json', 'w', encoding='utf-8') as f:
        json.dump(j, f, ensure_ascii=False, indent=2)

    linhas = [
        f"-- Aclamação ao Evangelho {iso} — {titulo_missa} ({cor}) — 1 música",
        f"-- Gerado de repertorio-aclamacao/{iso[:4]}-{iso[5:7]}/{iso}.json. "
        f"Idempotente: pode rodar de novo.",
        f"-- Fonte: Escola de Liturgia (CNBB) ({fonte_url}).",
        "-- A missa já existe no banco (não há insert de missa aqui).",
        "-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):",
        "-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial",
        "-- antes de ter cifra.",
        'begin;',
        f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values "
        f"({sql_str(m['id'])}, {sql_str(m['titulo'])}, NULL, NULL, {sql_str(m['conteudo'])}, NULL, "
        f"{sql_str('Escola de Liturgia (CNBB)')}, {sql_str(fonte_url)}, 'web') "
        f"on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, "
        f"conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, "
        f"fonte_url = excluded.fonte_url, origem = excluded.origem;",
        f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values "
        f"({sql_str(item_id)}, {sql_str(mid)}, 'aclamacao', 0, {sql_str(m['id'])}, NULL, 0, 'Aclamação do dia') "
        f"on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, "
        f"musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;",
        'commit;',
        f"-- verificação: select count(*) from public.missa_itens where missa_id = '{mid}' and momento = 'aclamacao'; -- deve dar 1",
    ]
    with open(f'supabase/import-aclamacao-{iso}.sql', 'w', encoding='utf-8') as f:
        f.write('\n'.join(linhas) + '\n')
    n_sql += 1

print(f'domingos: {len(DOMINGOS)}')
print(f'músicas no catálogo: {len(catalogo)} (novas: {len(novos)}, reutilizadas: 0)')
print(f'itens de missa: {len(DOMINGOS)} (1 por domingo)')
print(f'arquivos SQL: {n_sql}')
print('refrões diferentes de Aleluia:')
for m in sorted({(mm['refrao'], mm['datas'][0]) for mm in musicas}):
    if 'aleluia' not in norm(m[0]):
        print(' ', m[1], '—', m[0])
print('títulos mais longos:')
for m in sorted(catalogo, key=lambda x: -len(x['titulo']))[:3]:
    print(' ', len(m['titulo']), m['titulo'])
