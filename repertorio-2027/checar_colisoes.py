import json, glob
from collections import defaultdict

def missas_de(p):
    j = json.load(open(p))
    if isinstance(j, list):
        return j
    return [j]

oc = defaultdict(list)
for p in sorted(['repertorio-dezembro/2026-12-13.json', 'repertorio-dezembro/2026-12-20.json',
                'repertorio-dezembro/2026-12-25.json', 'repertorio-dezembro/2026-12-27.json']
                + glob.glob('repertorio-2027/janeiro/2027-*.json')
                + glob.glob('repertorio-2027/fevereiro/2027-*.json')
                + glob.glob('repertorio-2027/marco/2027-*.json')
                + glob.glob('repertorio-2027/abril/2027-*.json')):
    for missa in missas_de(p):
        for m in missa['musicas']:
            oc[(m['titulo'], m['autor'])].append(
                (p.split('/')[-1], m['tom'], m['conteudo'], m.get('youtube', ''), m.get('fonte_url', '')))

prob = 0
for k, v in sorted(oc.items()):
    sigs = {(t, c, y, f) for _, t, c, y, f in v}
    if len(sigs) > 1:
        prob += 1
        print('DIVERGENTE:', k)
        for f, t, c, y, fu in v:
            print('   ', f, '| tom:', t, '| yt:', (y or '-')[:60])
print('pares divergentes:', prob, '| total pares titulo|autor:', len(oc))
print('--- pares em 2+ domingos de abril ---')
for k, v in sorted(oc.items()):
    ab = [f for f, _, _, _, _ in v if f.startswith('2027-04')]
    if len(ab) > 1:
        print(k, '->', ab)
