-- Aclamação ao Evangelho 2027-04-11 — 3º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-04/2027-04-11.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/11-04-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1ae529e5-580a-5e34-aade-586052b6b749', 'Aclamação — Senhor Jesus, revelai-nos o sentido da Escritura', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 24,32

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Senhor Jesus, revelai-nos o sentido da Escritura, fazei o nosso coração arder, quando nos falardes.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/11-04-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4ac7488e-d7af-5286-8d54-4695f15b7e81', 'c8740fc0-825b-5a53-b4db-290ee82f63f5', 'aclamacao', 0, '1ae529e5-580a-5e34-aade-586052b6b749', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c8740fc0-825b-5a53-b4db-290ee82f63f5' and momento = 'aclamacao'; -- deve dar 1
