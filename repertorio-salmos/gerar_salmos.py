#!/usr/bin/env python3
"""Gera os arquivos de importação dos salmos responsoriais dos domingos.

Fonte: API de liturgia https://liturgia.up.railway.app/v2/ (respostas brutas
já salvas em repertorio-salmos/_api/<AAAA-MM-DD>.json — nada é buscado da
API aqui; para refazer a coleta, ver o passo 1 do relatório).

Escopo: os 55 domingos com missa no banco e cobertura na API — 13, 20 e
27/12/2026 + os 52 domingos de 2027. (25/12/2026, 25/12/2027 e os dias
14–19/12/2026 não são domingos e ficam fora deste lote.)

Regras:
- Uma música por salmo (nº do salmo + refrão). Mesmo salmo com refrão
  diferente = música diferente; mesmo refrão com versos diferentes
  (Sl 33, 08/08 vs 22/08) = duas músicas, com a festa no título para
  distinguir. Mesmo refrão e mesmos versos (Sl 127(128), Sl 125) = uma
  música só, reutilizada nos dois domingos.
- Título: "Salmo N — <refrão>" (cânticos: "Magnificat (Lc 1) — ...",
  "Cântico de Isaías (Is 12) — ..."). Autor NULL, tom NULL (sem acordes),
  origem 'web', fonte 'Liturgia Diária (API)'.
- Música id = uuid5('musica:<titulo>|') — determinístico, mesmo esquema
  'musica:<titulo>|<autor>' do canonizar_ids.py (autor vazio).
- Item id = uuid5('item:<missa_id>|salmo|0'); missa id =
  uuid5('missa:<data>') — conferido contra os SQLs já importados.
- Item sempre OPCIONAL: a coluna 'oficial' não entra no insert (default
  false). Nunca oficial — o salmo está sem cifra.
- Exceção: 28/11/2027 (Sl 24(25)) reutiliza a música que já existe no
  acervo, "Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma"
  (6c638243, tom Am, já cifrada) — refrão idêntico ao da API.
- Reparos documentados (nada inventado, só limpeza de artefato da API):
  * Sl 127(128) 2027-12-26: a API quebrou a palavra ("teme o Senh\\n O
    Senhor..."); usado o texto limpo de 2026-12-27, mesma festa e mesmo
    salmo, que também bate com o JSON local repertorio-2027/dezembro.
  * Refrao de 27/12/2026 tinha espaço sobrando no fim ("...caminhos! ").

Saídas:
- repertorio-salmos/salmos-catalogo.json (53 músicas: 52 novas + 1 reutilizada)
- repertorio-salmos/<AAAA-MM>/<AAAA-MM-DD>.json (1 por domingo, mesmo
  formato dos JSONs de repertório: data, titulo, cor, horario, leituras,
  leituras_completas.salmo, musicas:[{momento:'salmo', ...}])
- supabase/import-salmos-<AAAA-MM-DD>.sql (1 por domingo, idempotente:
  insert da música nova + insert do item; sem insert de missa, que já
  existe no banco)

NADA é importado por este script — só arquivos. A importação é depois,
com validação do Eder, via pg_net como os lotes anteriores.
"""
import glob
import hashlib
import json
import re
import unicodedata
import uuid
from collections import OrderedDict

DNS = uuid.NAMESPACE_DNS
BASE = 'repertorio-salmos'
API_URL = 'https://liturgia.up.railway.app/v2/?dia={d}&mes={m}&ano={y}'
REUTILIZADA = {  # data -> música que já existe no acervo (mesmo salmo e mesmo refrão)
    '2027-11-28': {
        'id': '6c638243-b688-5f01-afa3-23392056ec27',
        'titulo': 'Salmo 24 — Senhor Meu Deus, a Vós Elevo a Minha Alma',
        'tom': 'Am',
    },  # Esther Bimbato, já cifrada
}

# Datas dos 55 domingos (ordem cronológica)
DOMINGOS = (
    ['2026-12-13', '2026-12-20', '2026-12-27']
    + [(f'2027-01-03') ]
)
import datetime
_d = datetime.date(2027, 1, 3)
while _d.year == 2027:
    if _d.isoformat() not in DOMINGOS:
        DOMINGOS.append(_d.isoformat())
    _d += datetime.timedelta(days=7)
DOMINGOS = sorted(set(DOMINGOS))
assert len(DOMINGOS) == 55, len(DOMINGOS)


def norm(s):
    s = unicodedata.normalize('NFD', s or '').encode('ascii', 'ignore').decode()
    return re.sub(r'\s+', ' ', s.lower().strip(' .!?"“”')).strip()


def num_salmo(ref):
    """'Sl 33(34) (R. 9a)' -> '33'; 'Sl Lc 1' -> 'Lc 1'; 'Is 12,2-3...' -> 'Is 12'.
    Só o número principal (sem o parêntese de numeração alternativa), para
    que 'Sl 125' e 'Sl 125(126)' caiam no mesmo grupo."""
    m = re.search(r'(?:Sl|Is)\s*([A-Za-z]{0,2}\s*\d+)', ref or '')
    return re.sub(r'\s+', '', m.group(1)).lower() if m else norm(ref)


def titulo_numero(ref):
    """Número como aparece no título: 'Sl 71' -> '71'; 'Sl 28(29),...' -> '28(29)'."""
    m = re.search(r'Sl\s+(\d+(?:\(\d+\))?)', ref or '')
    return m.group(1) if m else None


def limpar_texto(texto):
    linhas = [ln.strip() for ln in (texto or '').split('\n')]
    return '\n'.join(ln for ln in linhas if ln)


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
# pendentes de decisão do Eder (ver README) e NÃO têm missa para receber o
# salmo — os SQLs deles continuam apontando para as missas apagadas e não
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

# --- lê os salmos da API (respostas brutas salvas) --------------------------
domingos = []  # {data, liturgia, referencia, refrao, texto}
for iso in DOMINGOS:
    api = json.load(open(f'{BASE}/_api/{iso}.json', encoding='utf-8'))
    sal = (api.get('leituras') or {}).get('salmo') or []
    assert len(sal) >= 1, f'{iso}: sem salmo na API'
    if len(sal) > 1:
        # 2027-10-10 traz 2: Sl 89 (o do dia) + Sl 22(23) (alternativo).
        # Usa-se o 1º, que é o do JSON local de repertório.
        print(f'AVISO {iso}: API trouxe {len(sal)} salmos; usado o 1º '
              f'({sal[0].get("referencia")}), ignorado {[s.get("referencia") for s in sal[1:]]}')
    s = sal[0]
    domingos.append({
        'data': iso,
        'liturgia': api.get('liturgia'),
        'referencia': (s.get('referencia') or '').strip(),
        'refrao': (s.get('refrao') or '').strip(),
        'texto': limpar_texto(s.get('texto')),
    })

# --- reparo documentado: Sl 127(128) 2027-12-26 -----------------------------
# A API quebrou a palavra ("teme o Senh\n O Senhor..."). O texto limpo é o
# de 2026-12-27 (mesma festa, mesmo salmo), que bate com o JSON local.
for d in domingos:
    if d['data'] == '2027-12-26':
        limpo = next(x for x in domingos if x['data'] == '2026-12-27')
        assert d['referencia'] == limpo['referencia'] and norm(d['refrao']) == norm(limpo['refrao'])
        d['texto'] = limpo['texto']
        d['reparo'] = 'texto da API com a palavra quebrada ("teme o Senh"); usado o texto limpo de 2026-12-27, mesma festa e mesmo salmo'

# --- agrupa por (nº do salmo, refrão) ---------------------------------------
grupos = OrderedDict()
for d in domingos:
    grupos.setdefault((num_salmo(d['referencia']), norm(d['refrao'])), []).append(d)

# Sl 33 "Provai e vede...": 08/08 e 22/08 têm os MESMOS refrão mas versos
# diferentes -> duas músicas; o título ganha a festa para distinguir.
# Sl 125 "Maravilhas fez conosco...": 24/10 e 05/12 têm os MESMOS versos,
# só muda pontuação (vírgulas e o "!" final) -> uma música só, com o texto
# de 24/10, que está completo.
MERGE_TEXTO = {
    ('125', 'maravilhas fez conosco o senhor, exultemos de alegria'): '2027-10-24',
}
musicas = []  # {id, titulo, referencia, refrao, texto, domingos, reutilizada}
for (num, _ref), ds in grupos.items():
    textos = {d['texto'] for d in ds}
    if len(ds) == 1 or len(textos) == 1 or (num, _ref) in MERGE_TEXTO:
        ds_sorted = sorted(ds, key=lambda x: x['data'])
        if (num, _ref) in MERGE_TEXTO:
            d0 = next(d for d in ds_sorted if d['data'] == MERGE_TEXTO[(num, _ref)])
        else:
            d0 = ds_sorted[0]
        musicas.append({
            'datas': [d['data'] for d in ds_sorted],
            'referencia': d0['referencia'],
            'refrao': d0['refrao'],
            'texto': d0['texto'],
            'festa': None,
        })
    else:
        for d in sorted(ds, key=lambda x: x['data']):
            musicas.append({
                'datas': [d['data']],
                'referencia': d['referencia'],
                'refrao': d['refrao'],
                'texto': d['texto'],
                'festa': d['liturgia'],
            })

# --- títulos, conteúdos e ids -----------------------------------------------
def titulo_de(m):
    ref = m['referencia']
    n = titulo_numero(ref)
    if ref.startswith('Sl Lc'):
        base = 'Magnificat (Lc 1)'
    elif ref.startswith('Is'):
        base = 'Cântico de Isaías (Is 12)'
    else:
        base = f'Salmo {n}'
    t = f"{base} — {m['refrao']}"
    if m['festa']:
        # só nos 2 Sl 33 com mesmo refrão e versos diferentes
        t += f" ({m['festa']})"
    return t


def conteudo_de(m):
    linhas = ['SEM CIFRA — letra do salmo responsorial, aguardando cifragem.',
              f"Referência: {m['referencia']}",
              '', '[Refrão]', m['refrao']]
    estrofes = [ln for ln in m['texto'].split('\n') if ln.strip()]
    for i, est in enumerate(estrofes, 1):
        if i > 1:
            linhas += ['', '[Refrão]']
        linhas += ['', f'[Estrofe {i}]', est]
    return '\n'.join(linhas)


for m in musicas:
    m['titulo'] = titulo_de(m)
    m['conteudo'] = conteudo_de(m)
    assert 1 <= len(m['titulo']) <= 200, m['titulo']
    assert len(m['conteudo']) <= 40000
    m['id'] = musica_id(m['titulo'])
    m['reutilizada'] = None

# marca a reutilizada (28/11/2027 -> música existente)
for m in musicas:
    if '2027-11-28' in m['datas']:
        assert m['referencia'].startswith('Sl 24'), m['referencia']
        ex = REUTILIZADA['2027-11-28']
        m['titulo_api'] = m['titulo']  # título que a API daria (rastreabilidade)
        m['titulo'] = ex['titulo']     # vale o título que já está no acervo
        m['conteudo'] = None           # a música já existe, cifrada; não se cria letra nova
        m['id'] = ex['id']
        m['reutilizada'] = ex['id']
        m['tom_existente'] = ex['tom']

# colisões de id / título
live_ids = set(json.load(open('/tmp/live_ids.json')))
novos = [m for m in musicas if not m['reutilizada']]
assert len({m['id'] for m in novos}) == len(novos), 'ids duplicados entre as novas'
assert not ({m['id'] for m in novos} & live_ids), 'id novo colide com o acervo'
assert len({norm(m['titulo']) for m in novos}) == len(novos), 'títulos duplicados'

# --- catálogo ----------------------------------------------------------------
import os
os.makedirs(BASE, exist_ok=True)
catalogo = []
for m in musicas:
    entry = {
        'id': m['id'],
        'titulo': m['titulo'],
        'autor': None,
        'tom': m.get('tom_existente'),
        'conteudo': m['conteudo'],
        'youtube_url': None,
        'fonte': 'Acervo (música existente)' if m['reutilizada'] else 'Liturgia Diária (API)',
        'fonte_url': None if m['reutilizada'] else API_URL.format(
            d=int(m['datas'][0][8:10]), m=int(m['datas'][0][5:7]), y=m['datas'][0][:4]),
        'origem': 'web',
        'referencia': m['referencia'],
        'domingos': m['datas'],
        'reutilizada_do_acervo': bool(m['reutilizada']),
    }
    if m['reutilizada']:
        entry['titulo_api'] = m['titulo_api']
        entry['observacao'] = ('Reutiliza a música existente no acervo (já cifrada, '
                               'mesmo salmo e mesmo refrão que o da API).')
    catalogo.append(entry)
with open(f'{BASE}/salmos-catalogo.json', 'w', encoding='utf-8') as f:
    json.dump(catalogo, f, ensure_ascii=False, indent=2)

# --- JSON por domingo + SQL por domingo ---------------------------------------
MESES = {'01': '01', '02': '02', '03': '03', '04': '04', '05': '05', '06': '06',
         '07': '07', '08': '08', '09': '09', '10': '10', '11': '11', '12': '12'}
por_data = {d['data']: d for d in domingos}
por_musica = {}
for m in musicas:
    for dt in m['datas']:
        por_musica[dt] = m

# titulo/cor/horario da missa, dos JSONs de repertório já existentes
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
    item_id = str(uuid.uuid5(DNS, f'item:{mid}|salmo|0'))
    item_tom = 'Am' if m['reutilizada'] else None

    j = {
        'data': iso,
        'titulo': titulo_missa,
        'cor': cor,
        'horario': horario,
        'leituras': leituras,
        'leituras_completas': {
            'salmo': {
                'referencia': d['referencia'],
                'refrao': d['refrao'],
                'texto': d['texto'],
            }
        },
        'musicas': [{
            'momento': 'salmo',
            'titulo': m['titulo'],
            'autor': None,
            'tom': item_tom,
            'conteudo': m['conteudo'],
            'youtube': None,
            'fonte': 'Acervo (música existente)' if m['reutilizada'] else 'Liturgia Diária (API)',
            'fonte_url': None if m['reutilizada'] else API_URL.format(d=int(iso[8:10]), m=int(iso[5:7]), y=iso[:4]),
            'origem': 'web',
            'musica_id': m['id'],
            'reutilizada_do_acervo': bool(m['reutilizada']),
        }],
    }
    mes_dir = f"{BASE}/{iso[:4]}-{iso[5:7]}"
    os.makedirs(mes_dir, exist_ok=True)
    with open(f'{mes_dir}/{iso}.json', 'w', encoding='utf-8') as f:
        json.dump(j, f, ensure_ascii=False, indent=2)

    linhas = [
        f"-- Salmo responsorial {iso} — {titulo_missa} ({cor}) — 1 música",
        f"-- Gerado de repertorio-salmos/{iso[:4]}-{iso[5:7]}/{iso}.json. "
        f"Idempotente: pode rodar de novo.",
        f"-- Fonte: API de liturgia ({API_URL.format(d=int(iso[8:10]), m=int(iso[5:7]), y=iso[:4])}).",
        "-- A missa já existe no banco (não há insert de missa aqui).",
        "-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):",
        "-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial",
        "-- antes de ter cifra.",
        'begin;',
    ]
    if not m['reutilizada']:
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values "
            f"({sql_str(m['id'])}, {sql_str(m['titulo'])}, NULL, NULL, {sql_str(m['conteudo'])}, NULL, "
            f"{sql_str('Liturgia Diária (API)')}, {sql_str(API_URL.format(d=int(iso[8:10]), m=int(iso[5:7]), y=iso[:4]))}, 'web') "
            f"on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, "
            f"conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, "
            f"fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
    else:
        linhas.append(
            f"-- Reutiliza a música que já existe no acervo (mesmo salmo e mesmo refrão): {sql_str(m['titulo'])}"
        )
    linhas.append(
        f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values "
        f"({sql_str(item_id)}, {sql_str(mid)}, 'salmo', 0, {sql_str(m['id'])}, {sql_str(item_tom)}, 0, 'Salmo do dia') "
        f"on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, "
        f"musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
    )
    linhas.append('commit;')
    linhas.append(
        f"-- verificação: select count(*) from public.missa_itens where missa_id = '{mid}' and momento = 'salmo'; -- deve dar 1"
    )
    with open(f'supabase/import-salmos-{iso}.sql', 'w', encoding='utf-8') as f:
        f.write('\n'.join(linhas) + '\n')
    n_sql += 1

print(f'domingos: {len(DOMINGOS)}')
print(f'músicas no catálogo: {len(catalogo)} (novas: {len(novos)}, reutilizadas: {len(catalogo) - len(novos)})')
print(f'itens de missa: {len(DOMINGOS)} (1 por domingo)')
print(f'arquivos SQL: {n_sql}')
print('títulos mais longos:')
for m in sorted(catalogo, key=lambda x: -len(x['titulo']))[:3]:
    print(' ', len(m['titulo']), m['titulo'])
