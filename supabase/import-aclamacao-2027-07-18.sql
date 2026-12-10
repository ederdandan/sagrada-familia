-- Aclamação ao Evangelho 2027-07-18 — 16º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-07/2027-07-18.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/18-07-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e50a3681-d55d-5f0f-badb-7ef57536d489', 'Aclamação — Minhas ovelhas escutam minha voz, minha voz estão elas', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 10,27

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Minhas ovelhas escutam minha voz, minha voz estão elas a escutar. Eu conheço, então, minhas ovelhas, que me seguem comigo a caminhar.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/18-07-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('530249f7-bec5-5c99-b843-ea7c6a7cded1', '207555ed-8b2a-5cfd-ab61-629c17fa694c', 'aclamacao', 0, 'e50a3681-d55d-5f0f-badb-7ef57536d489', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '207555ed-8b2a-5cfd-ab61-629c17fa694c' and momento = 'aclamacao'; -- deve dar 1
