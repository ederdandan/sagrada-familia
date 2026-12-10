-- Aclamação ao Evangelho 2027-08-01 — 18º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-08/2027-08-01.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/01-08-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d803b740-7f88-5b56-acc8-836660a006ee', 'Aclamação — O homem não vive somente de pão, mas vive de toda', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mt 4,4b

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
O homem não vive somente de pão, mas vive de toda palavra que sai da boca de Deus e não só de pão, Amém, Aleluia, Aleluia!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/01-08-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('afc2eaa2-0b72-58aa-b945-2c70d1418940', 'ddd8dca8-32ac-5c3b-87f3-19e668041a6c', 'aclamacao', 0, 'd803b740-7f88-5b56-acc8-836660a006ee', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ddd8dca8-32ac-5c3b-87f3-19e668041a6c' and momento = 'aclamacao'; -- deve dar 1
