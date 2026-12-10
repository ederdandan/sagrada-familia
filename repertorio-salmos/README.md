# Salmos responsoriais dos domingos — sem cifra, aguardando cifragem

Letras dos salmos responsoriais tiradas da API de liturgia que o site já
usa (`https://liturgia.up.railway.app/v2/?dia=D&mes=M&ano=A`), sem acordes,
para a banda cifrar depois. **Nada foi importado no Supabase** — estes
arquivos aguardam validação do Eder.

## Formato da API (confirmado com chamadas reais)

`GET https://liturgia.up.railway.app/v2/?dia=13&mes=12&ano=2026` devolve JSON:

```json
{
  "data": "13/12/2026",
  "liturgia": "3º Domingo do Advento",
  "cor": "Rosa",
  "leituras": {
    "primeiraLeitura": [{"referencia": "Is 61,1-2.10-11", "titulo": "...", "texto": "..."}],
    "salmo": [{"referencia": "Sl Lc 1", "refrao": "A minha alma se alegra no meu Deus.", "texto": "– ...\n– ..."}],
    "segundaLeitura": [...],
    "evangelho": [...]
  }
}
```

O salmo vem em `leituras.salmo` (array): `referencia` (ex.: `Sl 71`,
`Sl 28(29),1a.2.3ac-4.3b.9b-10 (R. 11b)`), `refrao` e `texto` (estrofes
separadas por `\n`, cada uma começando com `– `). Respostas brutas salvas
em `repertorio-salmos/_api/<AAAA-MM-DD>.json`.

**Cobertura da API: 2024–2027.** Confirmado na prática: 01/01/2023 e
02/01/2028 devolvem `{"erro": "Não encontramos nenhuma liturgia para
esta data"}`. Por isso este lote cobre só dezembro/2026 + 2027. Para
2028/2029 a API não serve — os salmos teriam de vir de outra fonte
(ou do ciclo A/B/C equivalente, como foi feito com as leituras).

**Detalhes da API que apareceram:**
- 10/10/2027 traz 2 salmos e 17/10/2027 traz 3 — usado sempre o 1º, que
  é o do JSON local de repertório (Sl 89 e Sl 32); os outros (Sl 22(23),
  Sl 120(121), Sl 95(96)) são alternativas e foram ignorados.
- 31/10/2027: a referência vem com erro de digitação na API
  (`Sl 17(18),2-.3a...`) — mantida como veio, sem corrigir.
- 26/12/2027 (Sl 127(128)): a API quebrou a palavra
  ("teme o Senh\n O Senhor..."). Usado o texto limpo de 27/12/2026,
  mesma festa e mesmo salmo, que bate com o JSON local.

## Escopo e números

- **55 domingos**: 13, 20 e 27/12/2026 + os 52 domingos de 2027.
  Fora do lote (não são domingos): 25/12/2026, 25/12/2027 e os dias
  14–19/12/2026. Todos os 55 têm salmo na API — **0 pendentes**.
- **53 músicas no catálogo** (`salmos-catalogo.json`): **52 novas** +
  **1 reutilizada** do acervo.
- **55 itens de missa** (1 por domingo, momento `salmo`, OPCIONAL).

Como 55 domingos viraram 53 músicas:
- Sl 127(128) — 27/12/2026 e 26/12/2027: mesmo salmo e mesmo refrão,
  1 música só (texto limpo, ver acima).
- Sl 125 — 24/10 e 05/12/2027: mesmos versos, só muda pontuação,
  1 música só (texto de 24/10, completo).
- Sl 33 "Provai e vede quão suave é o Senhor!" — 08/08 e 22/08/2027:
  mesmo refrão, **versos diferentes** → 2 músicas; o título ganha a
  festa para distinguir (`... (19º Domingo do Tempo Comum)` e
  `... (21º Domingo do Tempo Comum)`).
- Sl 24, Sl 117, Sl 32, Sl 18, Sl 21: mesmo número, refrões diferentes
  → músicas diferentes (cada refrão é uma música).
- Dois "cânticos" no lugar de salmo: 13/12/2026 é o Magnificat
  (`Sl Lc 1` → título `Magnificat (Lc 1) — ...`) e 12/12/2027 é
  Is 12 (`Cântico de Isaías (Is 12) — ...`).

## Música reutilizada (não criada)

- **28/11/2027 (Sl 24(25)) → "Salmo 24 — Senhor Meu Deus, a Vós Elevo
  a Minha Alma"** (Esther Bimbato, tom Am, id
  `6c638243-b688-5f01-afa3-23392056ec27`), já cifrada no acervo — o
  refrão da API é idêntico ao da música. O item da missa aponta para
  ela (tom Am). O SQL desse domingo não tem insert de música.

## Quase-duplicados — Eder decidir se adapta a existente em vez de cifrar a nova

Estas têm o mesmo salmo e versos parecidos no acervo, mas o refrão é
diferente do da API, por isso foi criada a música nova (letra exata do
dia). Se a banda preferir cantar a versão que já tem, é só não importar
a nova e apontar o item para a existente:

- **27/06/2027, Sl 29(30)**: existe "Salmo 29 – Eu Vos Exalto,
  Ó Senhor" (Léo Mantovani, tom G) — refrão "Eu vos exalto, ó Senhor,
  porque vós me livrastes!" vs. API "Eu vos exalto, ó Senhor, pois me
  livrastes e preservastes minha vida!".
- **18/07/2027, Sl 22**: existe "Salmo 22 — O Senhor é o Pastor que
  me Conduz" (Shalom, tom D) — refrão "O Senhor é o pastor que me
  conduz / Não me falta coisa alguma" vs. API "O Senhor é o pastor que
  me conduz: felicidade e todo bem hão de seguir-me!".
- **24/01/2027, Sl 24**: a música "Salmo 24" (Esther Bimbato) traz o
  refrão desse dia ("Mostrai-me, ó Senhor, vossos caminhos...") como
  1ª estrofe, mas o refrão dela é o de 28/11.

Os outros 6 salmos do acervo (Sl 25, Sl 30, Sl 31, Sl 102(103),
"Salmo 22/23" de Pe. Jocy e "Salmo 23" de Chamados a Viver) não
correspondem a nenhum domingo deste lote e não foram tocados.

## Padrão dos arquivos

- **Música nova**: título `Salmo N — <refrão>`; autor NULL; tom NULL;
  `conteudo` com `SEM CIFRA — letra do salmo responsorial, aguardando
  cifragem.`, `Referência: ...`, `[Refrão]` + refrão, `[Estrofe N]` +
  estrofe (texto fiel à API, com o `– `); `youtube_url` NULL;
  fonte `Liturgia Diária (API)`; `fonte_url` da chamada da API;
  origem `web`. Id = `uuid5('musica:<titulo>|')` (mesmo esquema do
  `canonizar_ids.py`; autor vazio). Id conferido: não colide com
  nenhum dos 455 ids do acervo ao vivo.
- **Item**: id = `uuid5('item:<missa_id>|salmo|0')`; missa id =
  `uuid5('missa:<data>')`, conferido contra os SQLs já importados;
  momento `salmo`, posicao 0, tom NULL (ou o tom da música reutilizada),
  capo 0, observacao `Salmo do dia`. A coluna `oficial` não entra no
  insert (default false) → **sempre OPCIONAL, nunca oficial**.
- **SQL** (`supabase/import-salmos-<AAAA-MM-DD>.sql`): idempotente
  (`on conflict do update`), 1 `begin`/`commit`, sem insert de missa
  (a missa já existe). Cada arquivo tem a verificação no rodapé.
- **JSON por domingo** (`repertorio-salmos/<AAAA-MM>/<AAAA-MM-DD>.json`):
  mesmo formato dos JSONs de repertório (data, titulo, cor, horario,
  leituras, leituras_completas.salmo, musicas:[{momento:'salmo', ...}]).
- **Gerador**: `repertorio-salmos/gerar_salmos.py` — refaz catálogo,
  JSONs e SQLs a partir de `_api/`; valida ids de missa contra os SQLs
  importados e ids novos contra o acervo ao vivo.

## Para importar (depois da validação do Eder)

Via pg_net, como os lotes anteriores, um arquivo por vez, na ordem
cronológica (2026-12-13 → 2027-12-26). Depois de cada lote, conferir:

```sql
select count(*) from public.musicas where origem = 'web'
  and fonte = 'Liturgia Diária (API)';  -- deve dar 52 no fim
select count(*) from public.missa_itens where momento = 'salmo';  -- deve dar 55 no fim
select data from public.missas m where not exists
  (select 1 from public.missa_itens i where i.missa_id = m.id and i.momento = 'salmo')
  and extract(dow from m.data) = 0 and m.data between '2026-12-13' and '2027-12-26';
-- deve dar 0 linhas (nenhum domingo sem salmo)
```

**Atenção**: a importação depende das missas já existirem (FK
`missa_itens.missa_id`). Se alguma missa não estiver no banco, o
arquivo daquele domingo falha — importar a missa antes e rodar de novo.
