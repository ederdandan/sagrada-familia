-- Aclamação ao Evangelho 2027-12-05 — 2º Domingo do Advento (roxa) — 1 música
-- Gerado de repertorio-aclamacao/2027-12/2027-12-05.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/05-12-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('10d96745-7739-5e3d-beaf-f33d851b94bf', 'Aclamação — Preparai o caminho do Senhor, endireitai suas veredas', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Lc 3,4.6

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Preparai o caminho do Senhor, endireitai suas veredas. Toda a carne há de ver a salvação do nosso Deus', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/05-12-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d9be5330-510a-5aa7-ad64-270f8a833b3a', '2614623e-c447-52b9-a3cc-37b44819a644', 'aclamacao', 0, '10d96745-7739-5e3d-beaf-f33d851b94bf', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '2614623e-c447-52b9-a3cc-37b44819a644' and momento = 'aclamacao'; -- deve dar 1
