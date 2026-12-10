-- Aclamação ao Evangelho 2027-09-26 — 26º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-09/2027-09-26.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/26-09-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3d71d8e0-3b03-57fa-8152-2564096e1368', 'Aclamação — Vossa palavra é verdade, orienta e dá vigor', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 17,17b.a

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Vossa palavra é verdade, orienta e dá vigor; na verdade santifica vosso povo, ó Senhor!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/26-09-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('43b614d0-3b65-56f2-8322-bf52c8b4e3a1', '96ac507b-3df5-5697-aeb2-95322396dd00', 'aclamacao', 0, '3d71d8e0-3b03-57fa-8152-2564096e1368', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '96ac507b-3df5-5697-aeb2-95322396dd00' and momento = 'aclamacao'; -- deve dar 1
