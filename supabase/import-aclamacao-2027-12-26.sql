-- Aclamação ao Evangelho 2027-12-26 — Sagrada Família de Jesus, Maria e José (branca) — 1 música
-- Gerado de repertorio-aclamacao/2027-12/2027-12-26.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/26-12-2027/).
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
Que a paz de Cristo reine em vossos corações e ricamente habite em vós sua palavra!', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/26-12-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('8d231535-40c1-51eb-b6f9-738002d326d1', '7a2bce56-4ecf-57ea-8bdf-39410216d988', 'aclamacao', 0, 'e07f8356-c431-5066-81fb-2845a644da45', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7a2bce56-4ecf-57ea-8bdf-39410216d988' and momento = 'aclamacao'; -- deve dar 1
