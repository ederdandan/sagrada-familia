-- Aclamação ao Evangelho 2027-11-07 — Todos os Santos (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-11/2027-11-07.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/07-11-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d100d2f3-5981-54fc-9286-3de8bcc6bfc4', 'Aclamação — Vinde a mim, todos vós que estais cansados e penais', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 11,28

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Vinde a mim, todos vós que estais cansados e penais a carregar pesado fardo, e descanso eu vos darei, diz o Senhor.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/07-11-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('40b9a61f-fec6-515d-a4d4-52931625efcf', '6594f353-b3eb-53f3-86d7-708bde26e05f', 'aclamacao', 0, 'd100d2f3-5981-54fc-9286-3de8bcc6bfc4', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6594f353-b3eb-53f3-86d7-708bde26e05f' and momento = 'aclamacao'; -- deve dar 1
