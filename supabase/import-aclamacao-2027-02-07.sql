-- Aclamação ao Evangelho 2027-02-07 — 5º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-02/2027-02-07.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/07-02-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1cd78d9b-c529-55d1-801d-a0c154b20fb4', 'Aclamação — Cristo tomou sobre si nossas dores, carregou', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 8,17

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Cristo tomou sobre si nossas dores, carregou em seu corpo as nossas fraquezas.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/07-02-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('646958f2-d32f-5799-9ce6-b656691792cd', '63e70e1b-65e5-5d2d-b489-b9b660ee6d1d', 'aclamacao', 0, '1cd78d9b-c529-55d1-801d-a0c154b20fb4', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '63e70e1b-65e5-5d2d-b489-b9b660ee6d1d' and momento = 'aclamacao'; -- deve dar 1
