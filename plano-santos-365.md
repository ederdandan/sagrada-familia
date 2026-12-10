# Plano — Santos do dia em mosaico (365 dias)

## Objetivo

A tela de carregamento do app já mostra a imagem da solenidade em
mosaico nos dias de solenidade. A ideia é estender isso para o santo
do dia, todos os dias do ano, no mesmo estilo visual.

## Como funciona hoje

- 19 imagens em `assets/solenidades/web/` (2,7 MB no total, ~140 KB cada).
- `js/liturgy.js` tem `diaLiturgico(iso)` (resolve a celebração do dia:
  título, cor, tempo, grau) e `solenidadeDoDia(iso)` (casa o título do
  dia com a lista de 19 solenidades e devolve o slug).
- A tela de carregamento mostra `assets/solenidades/web/<slug>.jpg`
  quando o dia é uma solenidade.
- O service worker **pré-carrega as 19 imagens** (lista em `sw.js`).
  Isso só funciona porque são 19 arquivos pequenos.

## O que muda com 365 santos

- 365 imagens não cabem no pré-carregamento: seriam ~50 MB. A imagem
  do dia tem que ser carregada **sob demanda** (só a do dia) e guardada
  em cache depois do primeiro acesso. O resto nunca é baixado.
- A lista de santos precisa ser um dado: um mapa `MM-DD → santo`
  (nome, slug, grau). O calendário local do app (`FIXAS` em
  `js/liturgy.js`) é simplificado e não cobre os 365 dias.
- O estilo mosaico precisa ser fixado por escrito: o prompt usado nas
  19 solenidades não ficou registrado. A referência passa a ser as
  próprias imagens existentes (descrição do estilo + uma imagem de
  referência na geração).

## Fase 0 — Estilo e amostra (antes de qualquer lote)

1. Descrever o estilo das 19 imagens existentes (paleta, traço,
   fundo, enquadramento) e fixar o prompt padrão.
2. Gerar 3 amostras: um santo homem, uma santa mulher e um apóstolo
   ou mártir (ex.: São João da Cruz, Santa Teresinha, São Pedro).
3. Eder valida o estilo. Só depois disso começa a produção em série.
4. Decisão de Eder nesta fase: nos dias sem santo, o que aparece —
   uma imagem genérica (ex.: mosaico de cruz/pomba) ou nenhuma imagem.

## Fase 1 — A lista dos 365 dias

1. Varrer a API de liturgia para todos os dias de um ano de referência
   (2026, que a API cobre) e extrair a celebração de cada dia.
2. Normalizar para um mapa `MM-DD → { nome, slug, grau }`:
   - Santos de data fixa: a grande maioria; não muda nos próximos anos.
   - Festas móveis (dependem da Páscoa): poucas; o app já calcula a
     Páscoa, então essas continuam sendo resolvidas pelo calendário,
     não pelo mapa fixo.
   - Dias sem santo (muitas segundas a sábados do Tempo Comum): ficam
     sem entrada no mapa e caem no genérico (decisão da Fase 0).
   - Memoriais facultativos: vale o santo principal do dia.
   - Um santo por dia; se o mesmo santo cair em dois dias, reutiliza
     a mesma imagem.
3. Entregar `assets/santos.json` (ou `js/santos.js`) e a **contagem
   exata de quantos dias precisam de imagem**. Estimativa antes de
   medir: entre 150 e 250 dias — bem menos que 365, porque muitos dias
   não têm santo.
4. Revisão humana da lista: nomes, grafia e precedências conferidas
   contra o calendário brasileiro.

## Fase 2 — Geração das imagens, em lotes mensais

1. 12 lotes (um por mês), rodando em paralelo em segundo plano, cada
   um com o mesmo prompt fixo da Fase 0.
2. Cada imagem: mesmo enquadramento e proporção das solenidades,
   recompactada para ~140 KB, em `assets/santos/web/<slug>.jpg`.
3. Originais guardados fora do repo (como foi feito com os originais
   das solenidades, em `~/workspace/bkp-solenidades-originais/`).
4. Conferência por lote: a imagem é o santo certo, o estilo bate com
   a amostra, o arquivo abre e pesa o esperado. Lote com erro volta
   para refazer só as imagens erradas.
5. Eder valida o primeiro mês cheio (janeiro) antes de os demais
   lotes começarem.

## Fase 3 — Ligação no app

1. Nova função `santoDoDia(iso)` em `js/liturgy.js`, no mesmo molde
   de `solenidadeDoDia`, lendo o mapa da Fase 1.
2. Ordem da tela de carregamento: imagem da solenidade (quando for
   solenidade) → imagem do santo do dia → imagem genérica (se Eder
   escolheu) → nenhuma imagem.
3. O nome do santo aparece junto com o nome do tempo na tela de
   carregamento.
4. Service worker: **não** pré-carregar as imagens dos santos;
   guardar em cache em tempo de execução só a imagem do dia, na
   primeira vez que ela for vista.
5. Versão do app (`VERSAO` em `sw.js`) sobe junto.

## Fase 4 — Validação e publicação

1. Conferir no site uma amostra de dias (um por mês + um dia sem
   santo + uma solenidade, para garantir que a precedência continua
   certa).
2. Conferir o tamanho total e o comportamento offline (a imagem do
   dia aparece depois do primeiro acesso, mesmo sem internet).
3. Commit e publicação no GitHub Pages.

## Manutenção anual

- A lista é estável: santos de data fixa não mudam de ano para ano.
- Quando surgir um santo novo (canonização que entra no calendário),
  o trabalho é: 1 linha no mapa + 1 imagem. O processo da Fase 2
  serve para gerar só ela.
- Revisão anual rápida: comparar o mapa com a API do ano seguinte e
  ver se algo mudou.

## Esforço — a resposta honesta

Dá trabalho, mas é trabalho mecânico, não difícil. O grosso é o
volume de imagens: entre 150 e 250 gerações, cada uma levando seu
tempo, por isso a produção é em lotes em segundo plano e em paralelo,
e não numa conversa só. As partes que exigem atenção humana são a
lista (Fase 1) e a validação do estilo (Fase 0) — o resto é repetição
do mesmo passo. Estimativa realista: alguns dias de trabalho em
segundo plano, com Eder validando só a amostra e o primeiro mês.

## Riscos

- Estilo inconsistente entre lotes: mitigado pelo prompt fixo, pela
  imagem de referência e pela validação do primeiro mês.
- Santo errado ou nome trocado: mitigado pela lista revisada da
  Fase 1 e pela conferência por lote.
- Repo pesado (~50 MB de imagens): aceitável para o GitHub Pages
  (limite de 1 GB por site); os originais ficam fora do repo.
- Imagem do dia não aparecer offline na primeira vez: esperado —
  ela só entra em cache depois do primeiro acesso com internet.

## Decisões que preciso de Eder

1. Aprovar o plano e a amostra de estilo (Fase 0).
2. Dias sem santo: imagem genérica ou nenhuma imagem?
3. Começar por janeiro, ou prefere outro mês primeiro?
