-- Aclamação ao Evangelho 2026-12-13 — 3º Domingo do Advento (rosa) — 1 música
-- Gerado de repertorio-aclamacao/2026-12/2026-12-13.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/13-12-2026/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('65fe088f-f76d-5829-aaf1-251800ab71be', 'Aclamação — O Espírito do Senhor sobre mim fez a sua unção', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Is 61,1 (Lc 4,18)

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
O Espírito do Senhor sobre mim fez a sua unção, enviou-me aos empobrecidos a fazer feliz proclamação.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/13-12-2026/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('683bae39-c758-5b3b-9ba5-5b17bc69a468', 'c1184220-fae4-4b1a-b8d4-dd2782c8fcdc', 'aclamacao', 0, '65fe088f-f76d-5829-aaf1-251800ab71be', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c1184220-fae4-4b1a-b8d4-dd2782c8fcdc' and momento = 'aclamacao'; -- deve dar 1
