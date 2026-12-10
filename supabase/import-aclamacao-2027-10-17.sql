-- Aclamação ao Evangelho 2027-10-17 — 29º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-10/2027-10-17.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/17-10-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9e8982e0-c600-5c6e-97b6-ba7032111e56', 'Aclamação — Jesus Cristo veio servir, Cristo veio dar sua vida', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mc 10,45

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Jesus Cristo veio servir, Cristo veio dar sua vida. Jesus Cristo veio salvar, viva Cristo, Cristo viva!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/17-10-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c704ba0b-7688-5d38-b443-356cbf5cb89f', '8f0d4971-c0e5-59a8-a58e-24cc64977753', 'aclamacao', 0, '9e8982e0-c600-5c6e-97b6-ba7032111e56', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '8f0d4971-c0e5-59a8-a58e-24cc64977753' and momento = 'aclamacao'; -- deve dar 1
