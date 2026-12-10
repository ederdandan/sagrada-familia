-- Aclamação ao Evangelho 2027-05-02 — 6º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-05/2027-05-02.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/02-05-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('153f6290-34e7-5671-9078-eace0236e5f8', 'Aclamação — Quem me ama realmente guardará minha palavra', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Jo 14,23

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Quem me ama realmente guardará minha palavra, e meu Pai o amará, e a ele nós viremos.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/02-05-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b40154aa-fa75-578d-96f0-c9715ef118e1', 'd969c20a-4e2e-50ed-8886-c29d082636ab', 'aclamacao', 0, '153f6290-34e7-5671-9078-eace0236e5f8', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd969c20a-4e2e-50ed-8886-c29d082636ab' and momento = 'aclamacao'; -- deve dar 1
