-- Salmo responsorial 2027-09-26 — 26º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-09/2027-09-26.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=26&mes=9&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6718e339-3481-58aa-8378-c6540037858f', 'Salmo 18 — A lei do Senhor Deus é perfeita, alegria ao coração.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 18

[Refrão]
A lei do Senhor Deus é perfeita, alegria ao coração.

[Estrofe 1]
— A lei do Senhor Deus é perfeita, conforto para a alma! O testemunho do Senhor é fiel, sabedoria dos humildes.

[Refrão]

[Estrofe 2]
— É puro o temor do Senhor, imutável para sempre. Os julgamentos do Senhor são corretos e justos igualmente.

[Refrão]

[Estrofe 3]
— E vosso servo, instruído por elas, se empenha em guardá-las. Mas quem pode perceber suas faltas? Perdoai as que não vejo!

[Refrão]

[Estrofe 4]
— E preservai o vosso servo do orgulho: não domine sobre mim! E assim puro, eu serei preservado dos delitos mais perversos', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=26&mes=9&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4d8d36b2-9ff8-578b-a1ec-0f32861d6ec3', '96ac507b-3df5-5697-aeb2-95322396dd00', 'salmo', 0, '6718e339-3481-58aa-8378-c6540037858f', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '96ac507b-3df5-5697-aeb2-95322396dd00' and momento = 'salmo'; -- deve dar 1
