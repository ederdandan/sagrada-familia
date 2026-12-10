-- Aclamação ao Evangelho 2027-11-14 — 33º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-11/2027-11-14.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/14-11-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('01a8ef07-4a35-54ae-89ae-a55f7b32cd2e', 'Aclamação — É preciso vigiar e ficar de prontidão; em que dia', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 21,36

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
É preciso vigiar e ficar de prontidão; em que dia o Senhor há de vir, não sabeis não!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/14-11-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d295a301-3751-52d8-a64c-daa2f20c4a6b', '6e429ce6-01c6-5f9b-bf35-025631a29962', 'aclamacao', 0, '01a8ef07-4a35-54ae-89ae-a55f7b32cd2e', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6e429ce6-01c6-5f9b-bf35-025631a29962' and momento = 'aclamacao'; -- deve dar 1
