-- Aclamação ao Evangelho 2027-04-18 — 4º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-04/2027-04-18.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/18-04-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d3403b12-5aa8-5e23-a61a-ecd4aeb86f70', 'Aclamação — Eu sou o bom pastor, diz o Senhor; eu conheço minhas', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 10,14

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Eu sou o bom pastor, diz o Senhor; eu conheço minhas ovelhas e elas me conhecem a mim.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/18-04-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('79e61abe-0b6c-53be-8057-6d72fe4bede9', '054f458c-fcc3-53fb-9708-ae8d53a6b7c8', 'aclamacao', 0, 'd3403b12-5aa8-5e23-a61a-ecd4aeb86f70', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '054f458c-fcc3-53fb-9708-ae8d53a6b7c8' and momento = 'aclamacao'; -- deve dar 1
