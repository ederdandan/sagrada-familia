-- Aclamação ao Evangelho 2027-08-08 — 19º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-08/2027-08-08.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/08-08-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2553f097-218c-5463-ae20-0633f9f0db4b', 'Aclamação — Eu sou o pão vivo, descido do céu; quem deste pão', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 6,51

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Eu sou o pão vivo, descido do céu; quem deste pão come, sempre há de viver. Eu sou o pão vivo, descido do céu, Amém, Aleluia, Aleluia!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/08-08-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9eacd08d-b168-57c6-be01-25d63f881035', 'd3a26001-d185-5532-80ca-9340873867fb', 'aclamacao', 0, '2553f097-218c-5463-ae20-0633f9f0db4b', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd3a26001-d185-5532-80ca-9340873867fb' and momento = 'aclamacao'; -- deve dar 1
