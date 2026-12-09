# -*- coding: utf-8 -*-
"""Gera os SQLs idempotentes de janeiro/2027 a partir dos JSONs em
repertorio-2027/janeiro/. Mesmo padrão dos SQLs de dezembro:
- missa id = uuid5(DNS, 'missa:AAAA-MM-DD')
- musica id: reutiliza o id de dezembro quando titulo+autor já existem no
  catálogo (_catalogo-dezembro.json); senão uuid5(DNS, 'musica-2027:<titulo>|<autor>')
- item id = uuid5(DNS, 'item:<missa_id>|<momento>|<posicao>')
- posicao sequencial 0..N na ordem do JSON; observacao 'Opção N' nos momentos
  variáveis e NULL nos fixos (ato-penitencial, gloria, santo, cordeiro)
- origem='web' em todas as músicas
Uso: python3 gen_sql_janeiro.py  (gera os 5 SQLs em ../supabase/)
"""
import json
import os
import uuid

BASE = os.path.dirname(os.path.abspath(__file__))
JAN = os.path.join(BASE, 'janeiro')
OUT = os.path.join(BASE, '..', 'supabase')
DNS = uuid.NAMESPACE_DNS
FIXOS = {'ato-penitencial', 'gloria', 'santo', 'cordeiro'}


def esc(s):
    return (s or '').replace("'", "''")


def norm(s):
    return (s or '').strip().lower()


catalogo = {}
for c in json.load(open(os.path.join(BASE, '_catalogo-dezembro.json'), encoding='utf-8')):
    catalogo[(norm(c['titulo']), norm(c['autor']))] = c['id']
# registro das músicas novas de janeiro (mesma música em 2 missas = mesmo id)
novas = {}


def musica_id(titulo, autor):
    key = (norm(titulo), norm(autor))
    if key in catalogo:
        return catalogo[key], True
    if key in novas:
        return novas[key], False
    mid = str(uuid.uuid5(DNS, 'musica-2027:' + titulo.strip() + '|' + autor.strip()))
    novas[key] = mid
    return mid, False


for data in ['2027-01-03', '2027-01-10', '2027-01-17', '2027-01-24', '2027-01-31']:
    d = json.load(open(os.path.join(JAN, data + '.json'), encoding='utf-8'))
    missa_id = str(uuid.uuid5(DNS, 'missa:' + data))
    linhas = []
    linhas.append(f"-- Repertório {data} — {d['titulo']} ({d['cor']}) — {len(d['musicas'])} músicas")
    linhas.append(f"-- Gerado de repertorio-2027/janeiro/{data}.json. Idempotente: pode rodar de novo.")
    linhas.append('begin;')
    linhas.append(
        f"insert into public.missas (id, data, horario, titulo, cor, observacoes) values "
        f"('{missa_id}', '{data}', '{esc(d['horario'])}', '{esc(d['titulo'])}', '{esc(d['cor'])}', "
        f"'{esc(d['leituras'])}') on conflict (id) do update set horario = excluded.horario, "
        f"titulo = excluded.titulo, cor = excluded.cor, observacoes = excluded.observacoes;"
    )
    cont = {}
    for pos, m in enumerate(d['musicas']):
        mid, _reuso = musica_id(m['titulo'], m['autor'])
        linhas.append(
            f"insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values "
            f"('{mid}', '{esc(m['titulo'])}', '{esc(m['autor'])}', '{esc(m['tom'])}', '{esc(m['conteudo'])}', "
            f"'{esc(m.get('youtube') or '')}', '{esc(m['fonte'])}', '{esc(m['fonte_url'])}', 'web') "
            f"on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, "
            f"conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, "
            f"fonte_url = excluded.fonte_url, origem = excluded.origem;"
        )
        if m['momento'] in FIXOS:
            obs = 'NULL'
        else:
            cont[m['momento']] = cont.get(m['momento'], 0) + 1
            obs = f"'Opção {cont[m['momento']]}'"
        item_id = str(uuid.uuid5(DNS, f"item:{missa_id}|{m['momento']}|{pos}"))
        linhas.append(
            f"insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values "
            f"('{item_id}', '{missa_id}', '{m['momento']}', {pos}, '{mid}', '{esc(m['tom'])}', 0, {obs}) "
            f"on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, "
            f"musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;"
        )
    linhas.append('commit;')
    linhas.append(f"-- verificação: select count(*) from public.missa_itens where missa_id = '{missa_id}'; -- deve dar {len(d['musicas'])}")
    out = os.path.join(OUT, f'import-2027-{data[5:7]}-{data[8:10]}.sql')
    with open(out, 'w', encoding='utf-8') as f:
        f.write('\n'.join(linhas) + '\n')
    print(f"OK {out} — {len(d['musicas'])} músicas, missa {missa_id}")

print(f"músicas novas de janeiro: {len(novas)}")
