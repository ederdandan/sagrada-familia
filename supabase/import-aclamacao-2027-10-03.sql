-- Aclamação ao Evangelho 2027-10-03 — 27º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-10/2027-10-03.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/03-10-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('89df9705-dab1-5afe-9f19-5b243c5e4f30', 'Aclamação — Se amarmos uns aos outros, Deus em nós há de estar', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: 1Jo 4,12

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Se amarmos uns aos outros, Deus em nós há de estar; e o seu amor em nós se aperfeiçoará.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/03-10-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ee18e1b3-38fc-5bf5-853b-19ac64fea8a4', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'aclamacao', 0, '89df9705-dab1-5afe-9f19-5b243c5e4f30', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82' and momento = 'aclamacao'; -- deve dar 1
