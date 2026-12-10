-- Aclamação ao Evangelho 2027-04-25 — 5º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-04/2027-04-25.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/25-04-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('3b4347a4-f112-5287-9fcd-ca5fac8b8ebb', 'Aclamação — Ficai em mim, e eu em vós hei de ficar, diz o Senhor', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 15,4a.5b

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Ficai em mim, e eu em vós hei de ficar, diz o Senhor; quem em mim permanece, esse dá muito fruto.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/25-04-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('a29093b9-b891-5e4f-867a-b3b58795cab7', '66266d8a-8b4f-5af3-99e2-a9cf520ad20b', 'aclamacao', 0, '3b4347a4-f112-5287-9fcd-ca5fac8b8ebb', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '66266d8a-8b4f-5af3-99e2-a9cf520ad20b' and momento = 'aclamacao'; -- deve dar 1
