-- Aclamação ao Evangelho 2027-01-31 — 4º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-aclamacao/2027-01/2027-01-31.json. Idempotente: pode rodar de novo.
-- Fonte: Escola de Liturgia (CNBB) (https://escoladeliturgia.com.br/liturgia/31-01-2027/).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o versículo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fa3ec01d-c8b5-56fa-819d-316cf50c1d91', 'Aclamação — O povo que jazia nas trevas viu brilhar uma luz', NULL, NULL, 'SEM CIFRA — versículo da aclamação ao Evangelho, aguardando cifragem.
Referência: Mc 4,16

[Refrão]
Aleluia, Aleluia, Aleluia.

[Versículo]
O povo que jazia nas trevas viu brilhar uma luz grandiosa; a luz despontou para aqueles que jaziam nas sobras da morte.', NULL, 'Escola de Liturgia (CNBB)', 'https://escoladeliturgia.com.br/liturgia/31-01-2027/', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('81db8d4a-6533-5284-97d6-c6f1ee8e2b56', '6dddc9d4-43c5-5612-8a86-7a9537a91353', 'aclamacao', 0, 'fa3ec01d-c8b5-56fa-819d-316cf50c1d91', NULL, 0, 'Aclamação do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6dddc9d4-43c5-5612-8a86-7a9537a91353' and momento = 'aclamacao'; -- deve dar 1
