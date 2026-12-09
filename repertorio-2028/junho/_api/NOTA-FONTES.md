# Junho/2028 — nota de fontes das leituras

## A API não tem 2028

A API https://liturgia.up.railway.app/v2/ (v1 também) responde
`{"erro":"Não encontramos nenhuma liturgia para esta data"}` para TODAS
as datas de 2028 testadas em 09/12/2026: 01/01, 16/04 (Páscoa), 04/06,
11/06, 18/06, 25/06 e 25/12/2028. A cobertura verificada é 2024–2027
(01/01/2024 e 31/12/2027 respondem; 2023 e anteriores não). Evidência:
`api-2028-06-18-erro.json` neste diretório.

## Como as leituras foram obtidas (ciclo C, confirmado por js/liturgy.js)

- **04/06 Pentecostes**: leituras idênticas todos os anos; copiadas de
  `repertorio-2027/maio/2027-05-16.json` (que veio da API 2027) e
  conferidas contra a API em 08/06/2025
  (`api-2025-06-08-pentecostes.json`): 1ª e 2ª leituras byte-idênticas;
  salmo e evangelho com 2 correções de digitação já feitas em 2027
  (um "!" final e um espaço após "20").
- **11/06 Trindade** e **25/06 12º TC**: texto integral da API nas datas
  equivalentes do ciclo C em 2025 — 15/06/2025 (Trindade) e 22/06/2025
  (12º TC). Arquivos `api-2025-06-15-trindade.json` e
  `api-2025-06-22-12o-tc.json`. Mesmas leituras do ciclo C em 2028
  (Pr 8,22-31; Sl 8; Rm 5,1-5; Jo 16,12-15 e Zc 12,10-11; 13,1;
  Sl 62(63); Gl 3,26-29; Lc 9,18-24). Título do evangelho sem o ✠,
  como em 2027; salmo do 12º TC mantém o † da API.
- **18/06 11º TC**: a API não tem NENHUM ano C com o 11º TC celebrado
  (2025 pula do 10º para o 12º; 2024/2026/2027 são outros ciclos).
  Textos da página da Diocese de Ponta Grossa para 12/06/2016
  (11º TC, ano C):
  https://www.diocesepontagrossa.org.br/liturgia-diaria/2016-06-12
  — mesmo conjunto de dados da API: o evangelho Lc 7,36-50 confere
  com a API em 17/09/2026 (`api-2026-09-17-lc7-36-50.json`), salvo
  ortografia ("cinquenta") e "Por essa razão" (API) vs "Por esta razão"
  (página). Usou-se o texto da API para Lc 7,36-50 e o da página para
  Lc 8,1-3 (forma longa Lc 7,36-8,3, conforme o Lecionário).
  Adaptações: aspas retas → curvas, "cinquenta", "Naqueles dias:" →
  "Naqueles dias,", remoção dos marcadores `*` do salmo e correção de
  um ";" por ":" em "Davi disse a Natã".

## Ressalvas do 11º TC (a confirmar com o Lecionário)

1. A referência é 2Sm 12,7-10.13, mas o texto da fonte traz também a
   frase de 12,14 ("Entretanto, por teres ultrajado o Senhor com teu
   procedimento, o filho que te nasceu morrerá").
2. O salmo Sl 31(32) usa o refrão "Eu confessei, afinal, meu pecado e
   perdoastes, Senhor, minha falta." (R. cf. 5ad), conforme a fonte.
3. O evangelho foi registrado na forma longa (Lc 7,36-8,3); a forma
   breve (Lc 7,36-50) é a alternativa do Lecionário.

## Calendário (js/liturgy.js, Node, 09/12/2026)

- Páscoa 2028 = 16/04; Pentecostes 04/06 (vermelho, Glória, Sequência);
  Trindade 11/06 (branco, Glória); 11º TC 18/06 (verde, Glória);
  12º TC 25/06 (verde, Glória); ciclo dominical C.
- Corpus Christi 15/06 (quinta-feira, branco) — NÃO há missa de domingo
  para ela. Atenção: fontes internacionais (EUA) transferem Corpus
  Christi para o domingo 18/06/2028 — no Brasil é 15/06 e 18/06 é o
  11º Domingo do Tempo Comum.
- Sagrado Coração 23/06 (sexta) e Natividade de São João Batista 24/06
  (sábado) não caem no domingo.
