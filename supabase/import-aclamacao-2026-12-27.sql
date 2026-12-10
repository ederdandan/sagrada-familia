-- Aclamação ao Evangelho 2026-12-27 — Sagrada Família de Jesus, Maria e José (branco) — 1 música
-- Gerado de repertorio-aclamacao/2026-12/2026-12-27.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/27-12-2026/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e07f8356-c431-5066-81fb-2845a644da45', 'Aclamação — Que a paz de Cristo reine em vossos corações', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Cl 3,15a.16a

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
Que a paz de Cristo reine em vossos corações e ricamente habite em vós sua palavra!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/27-12-2026/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('d8334b82-6de2-5b28-b181-4da427b26a87', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'aclamacao', 0, 'e07f8356-c431-5066-81fb-2845a644da45', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550' and momento = 'aclamacao'; -- deve dar 1
