-- Aclamação ao Evangelho 2027-05-23 — Santíssima Trindade (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-05/2027-05-23.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/23-05-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('8da0c20d-df6d-514f-a318-8e921337d3ca', 'Aclamação — Glória ao Pai e ao Filho e ao Espírito Divino, ao Deus', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Ap 1,8

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Glória ao Pai e ao Filho e ao Espírito Divino, ao Deus que é, que era e que vem, pelos séculos. Amém.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/23-05-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('679342d9-cf67-5735-8b92-28f9d5243f94', '47e108d7-8ccd-5601-b09b-db06476e7fc3', 'aclamacao', 0, '8da0c20d-df6d-514f-a318-8e921337d3ca', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '47e108d7-8ccd-5601-b09b-db06476e7fc3' and momento = 'aclamacao'; -- deve dar 1
