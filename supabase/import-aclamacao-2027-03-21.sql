-- Aclamação ao Evangelho 2027-03-21 — Domingo de Ramos da Paixão do Senhor (vermelha) — 1 música
-- Gerado de repertorio-aclamacao/2027-03/2027-03-21.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/21-03-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ecad97ae-c3d4-5a33-a5b0-34627a1595b9', 'Aclamação — Jesus Cristo se tornou obediente, obediente até', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Fl 2,8-9

[Refrão]
Glória e louvor a vós, ó Cristo.

[Versículo]
Jesus Cristo se tornou obediente, obediente até a morte numa cruz; pelo que o Senhor Deus o exaltou e deu-lhe um nome muito acima de outro nome.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/21-03-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4e0290c7-4e20-5b9b-9b24-f8e1f4abc0f4', '9f38da32-bcfa-5382-bdf2-3d516c09669d', 'aclamacao', 0, 'ecad97ae-c3d4-5a33-a5b0-34627a1595b9', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '9f38da32-bcfa-5382-bdf2-3d516c09669d' and momento = 'aclamacao'; -- deve dar 1
