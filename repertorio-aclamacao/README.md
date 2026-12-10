# Versículos da Aclamação ao Evangelho dos domingos — sem cifra, aguardando cifragem

Versículos da aclamação ao Evangelho tirados da Escola de Liturgia
(`https://escoladeliturgia.com.br/liturgia/DD-MM-AAAA/`, textos da CNBB),
sem acordes, para a banda cifrar depois. **Nada foi importado no Supabase**
— estes arquivos aguardam validação do Eder.

## Formato da fonte (confirmado com as páginas reais)

Cada dia tem uma página `https://escoladeliturgia.com.br/liturgia/DD-MM-AAAA/`
com a aclamação numa seção própria:

```html
<section class="parte parte--aclamacao">
  <p class="parte__rotulo">Aclamação Ao Evangelho</p>
  <p class="parte__titulo"><span class="parte__ref">Is 61,1 (Lc 4,18)</span></p>
  <div class="parte__texto"><p><span class="rubrica">R.</span> Aleluia, Aleluia, Aleluia.<br>
  <span class="rubrica">V.</span> O Espírito do Senhor</p>
  <p>sobre mim fez a sua unção, ...</p></div>
</section>
```

A aclamação vem com a **referência** (ex.: `Is 61,1`, `Lc 1,38`), o **refrão**
(`R.`, quase sempre "Aleluia, Aleluia, Aleluia." — na Quaresma muda, ver
abaixo) e o **versículo** (`V.`). Páginas brutas salvas em
`repertorio-aclamacao/_fonte/<AAAA-MM-DD>.html`.

**A API de liturgia que o site já usa NÃO traz a aclamação** — por isso a
fonte aqui é outra. A Escola de Liturgia cobre 2026 e 2027 (páginas
conferidas até 26/12/2027). Para 2028/2029, conferir se o site continua
publicando as páginas (o padrão de URL é o mesmo).

## Conferência com a segunda fonte

- **liturgia.mexy.dev** (`?data=AAAA-MM-DD`): conferidos os 55 domingos —
  **versículo e refrão batem 55/55** com a Escola de Liturgia.
- **minhabibliacatolica.com** (`/liturgia-diaria/AAAA-MM-DD`): só tem
  páginas até dezembro/2026 (2027 dá 404); conferida 27/12/2026, bate
  com a 1ª seção (Cl 3,15a.16a).

## Escopo e números

- **55 domingos**: 13, 20 e 27/12/2026 + os 52 domingos de 2027.
  Todos os 55 têm aclamação na fonte — **0 pendentes**.
- **49 músicas no catálogo** (`aclamacao-catalogo.json`): **49 novas** +
  **0 reutilizadas** do acervo.
- **55 itens de missa** (1 por domingo, momento `aclamacao`, OPCIONAL).

Como 55 domingos viraram 49 músicas — 6 versículos se repetem em 2 domingos
(1 música só, reutilizada nos dois):

| Versículo | Domingos |
|---|---|
| O Espírito do Senhor sobre mim fez a sua unção... | 13/12/2026 e 12/12/2027 |
| Eis a serva do Senhor; cumpra-se em mim a tua palavra! | 20/12/2026 e 19/12/2027 |
| Que a paz de Cristo reine em vossos corações... | 27/12/2026 e 26/12/2027 |
| Quem me ama realmente guardará minha palavra... | 02/05 e 31/10/2027 |
| Um grande profeta surgiu, surgiu e entre nós se mostrou... | 20/06 e 25/07/2027 |
| Jesus Cristo, Salvador, destruiu o mal e a morte... | 27/06 e 24/10/2027 |

## Quaresma — o refrão NÃO é Aleluia

Na Quaresma o refrão do dia foi mantido exatamente como na fonte
(nunca trocado por "Aleluia"):

| Domingo | Refrão |
|---|---|
| 14/02/2027 (1º Dom.) | Louvor e glória a ti, Senhor, Cristo, palavra de Deus. |
| 21/02/2027 (2º Dom.) | Louvor a vós, ó Cristo, rei da eterna glória. |
| 28/02/2027 (3º Dom.) | Glória e louvor a vós, ó Cristo. |
| 07/03/2027 (4º Dom.) | Louvor e honra a vós, Senhor Jesus. |
| 14/03/2027 (5º Dom.) | Glória a vós, ó Cristo, verbo de Deus. |
| 21/03/2027 (Dom. de Ramos) | Glória e louvor a vós, ó Cristo. |

Os outros 43 versículos têm o refrão "Aleluia, Aleluia, Aleluia.".

## Páginas com 2 aclamações — qual foi usada

7 páginas trazem 2 seções (a 2ª é de outra missa/opção — vigília ou
evangelho alternativo). A escolha foi feita pelo evangelho da missa
local (repertorio-2027/*/ e repertorio-dezembro/):

| Domingo | Usada | Ignorada |
|---|---|---|
| 27/12/2026 (Sagrada Família, Ev Lc 2,22-40) | 1ª — Cl 3,15a.16a | Hb 1,1-2 (opção alternativa de 2ª leitura) |
| 10/01/2027 (Batismo, Ev Mc 1,7-11) | 1ª — Mc 9,6 | Jo 1,29 (evangelho alternativo, ciclo A) |
| 07/03/2027 (4º Dom. Quaresma, Ev Jo 3,14-21) | 1ª — Jo 3,16 | Jo 8,12 (evangelho alternativo, escrutínios) |
| 04/07/2027 (S. Pedro e Paulo, Ev Mt 16,13-19) | 2ª — Mt 16,18 | Jo 21,17d (Missa da Vigília) |
| 15/08/2027 (Assunção, Ev Lc 1,39-56) | 2ª — "Maria é elevada ao céu" | Lc 11,28 (Missa da Vigília) |
| 26/12/2027 (Sagrada Família, Ev Lc 2,41-52) | 1ª — Cl 3,15a.16a | At 16,14b (opção alternativa) |
| 16/05/2027 (Pentecostes) | 1ª (as 2 são idênticas) | — |

## Detalhes da fonte que apareceram

- **"Tanto Deus amou o mundo..." (Jo 3,16)**: o versículo é o mesmo em
  28/02 e 07/03/2027, mas o **refrão é diferente** ("Glória e louvor a
  vós, ó Cristo." vs. "Louvor e honra a vós, Senhor Jesus.") — por isso
  são **2 músicas**, com a festa no título para distinguir
  (`... (3º Domingo da Quaresma)` e `... (4º Domingo da Quaresma)`).
- **Sem referência bíblica na fonte** (2 músicas): Pentecostes
  16/05/2027 ("Vinde, Espírito Divino..." — versículo da Sequência de
  Pentecostes) e Assunção 15/08/2027 ("Maria é elevada ao céu..."). O
  conteúdo traz "Referência: não informada na fonte". A segunda fonte
  também não traz referência para esses dois.
- **Sem ponto final na fonte** (3 versículos, mantidos como vieram):
  14/02/2027 ("...da boca de Deus"), 28/03/2027 ("...sinceridade e
  verdade") e 05/12/2027 ("...salvação do nosso Deus").
- **Caracteres decompostos**: algumas páginas trazem acentos separados
  da letra (ex.: "João", "nós") — normalizados para a forma composta
  (NFC) ao guardar; o texto é o mesmo.
- **"O homem não vive somente de pão..." (Mt 4,4b)**: o versículo é
  parecido em 14/02 e 01/08/2027, mas o texto é diferente ("mas de toda
  a palavra da boca de Deus" vs. "mas vive de toda palavra que sai da
  boca de Deus e não só de pão, Amém, Aleluia, Aleluia!") — 2 músicas.
- **Nenhum versículo exato já existe cifrado no acervo**: conferido o
  texto de cada versículo dentro das 455 músicas ao vivo — nenhum bate.
  A música "Aleluia" (Gm) traz uma **paráfrase** de Is 61,1 ("O Espírito
  consagrou-me..."), com texto diferente do versículo de 13/12/2026
  ("O Espírito do Senhor sobre mim fez a sua unção...") — por isso foi
  criada a música nova; se a banda preferir cantar a versão que já tem,
  é só não importar a nova de 13/12 e apontar o item para a existente.

## Padrão dos arquivos

- **Música nova**: título `Aclamação — <primeiras palavras do versículo>`
  (até 55 caracteres, sem terminar em palavrinha solta); autor NULL; tom
  NULL; `conteudo` com `SEM CIFRA — versículo da aclamação ao Evangelho,
  aguardando cifragem.`, `Referência: ...`, `[Refrão]` + refrão,
  `[Versículo]` + versículo (texto fiel à fonte); `youtube_url` NULL;
  fonte `Escola de Liturgia (CNBB)`; `fonte_url` da página do dia;
  origem `web`. Id = `uuid5('musica:<titulo>|')` (mesmo esquema do
  `canonizar_ids.py`; autor vazio). Id conferido: não colide com nenhum
  dos 455 ids do acervo ao vivo.
- **Item**: id = `uuid5('item:<missa_id>|aclamacao|0')`; missa id =
  `uuid5('missa:<data>')`, conferido contra os SQLs já importados;
  momento `aclamacao`, posicao 0, tom NULL, capo 0, observacao
  `Aclamação do dia`. A coluna `oficial` não entra no insert (default
  false) → **sempre OPCIONAL, nunca oficial**.
- **SQL** (`supabase/import-aclamacao-<AAAA-MM-DD>.sql`): idempotente
  (`on conflict do update`), 1 `begin`/`commit`, sem insert de missa
  (a missa já existe). Cada arquivo tem a verificação no rodapé.
- **JSON por domingo** (`repertorio-aclamacao/<AAAA-MM>/<AAAA-MM-DD>.json`):
  mesmo formato dos JSONs de repertório (data, titulo, cor, horario,
  leituras, leituras_completas.aclamacao, musicas:[{momento:'aclamacao', ...}]).
- **Gerador**: `repertorio-aclamacao/gerar_aclamacao.py` — refaz catálogo,
  JSONs e SQLs a partir de `_fonte/`; valida ids de missa contra os SQLs
  importados e ids novos contra o acervo ao vivo.

## Para importar (depois da validação do Eder)

Via pg_net, como os lotes anteriores, um arquivo por vez, na ordem
cronológica (2026-12-13 → 2027-12-26). Depois de cada lote, conferir:

```sql
select count(*) from public.musicas where origem = 'web'
  and fonte = 'Escola de Liturgia (CNBB)';  -- deve dar 49 no fim
select count(*) from public.missa_itens where momento = 'aclamacao';  -- deve dar 55 no fim
select data from public.missas m where not exists
  (select 1 from public.missa_itens i where i.missa_id = m.id and i.momento = 'aclamacao')
  and extract(dow from m.data) = 0 and m.data between '2026-12-13' and '2027-12-26';
-- deve dar 0 linhas (nenhum domingo sem aclamação)
```

**Atenção**: a importação depende das missas já existirem (FK
`missa_itens.missa_id`). Se alguma missa não estiver no banco, o
arquivo daquele domingo falha — importar a missa antes e rodar de novo.
