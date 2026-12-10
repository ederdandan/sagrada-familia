-- Aclamação ao Evangelho 2027-06-20 — 12º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-06/2027-06-20.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/20-06-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('155e832f-c42d-5283-8172-c5d0ab560923', 'Aclamação — Um grande profeta surgiu, surgiu e entre nós', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 7,16

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Um grande profeta surgiu, surgiu e entre nós se mostrou, é Deus que seu povo visita, seu povo, meu Deus visitou.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/20-06-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('174b4a65-0c62-5271-ae26-1cb5da247c9e', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'aclamacao', 0, '155e832f-c42d-5283-8172-c5d0ab560923', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '454f6252-9261-5e48-b7dc-e30fc76f514b' and momento = 'aclamacao'; -- deve dar 1
