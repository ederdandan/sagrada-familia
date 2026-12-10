-- Salmo responsorial 2027-01-31 — 4º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-01/2027-01-31.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=31&mes=1&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2dc2c8c7-2bb1-5a98-9197-44c6deaab01e', 'Salmo 94 — Não fecheis o coração, ouvi hoje a voz de Deus!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 94

[Refrão]
Não fecheis o coração, ouvi hoje a voz de Deus!

[Estrofe 1]
— Vinde, exultemos de alegria no Senhor, aclamemos o Rochedo que nos salva! Ao seu encontro caminhemos com louvores, e com cantos de alegria o celebremos!

[Refrão]

[Estrofe 2]
— Vinde adoremos e prostremo-nos por terra, e ajoelhemos ante o Deus que nos criou! Porque ele é o nosso Deus, nosso Pastor, e nós somos o seu povo e seu rebanho, as ovelhas que conduz com sua mão.

[Refrão]

[Estrofe 3]
— Oxalá ouvísseis hoje a sua voz: “Não fecheis os corações como em Meriba, como em Massa, no deserto, aquele dia, em que outrora vossos pais me provocaram, apesar de terem visto as minhas obras”', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=31&mes=1&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b531ec81-b0bd-5eb2-915f-fefd5c5b6109', '6dddc9d4-43c5-5612-8a86-7a9537a91353', 'salmo', 0, '2dc2c8c7-2bb1-5a98-9197-44c6deaab01e', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6dddc9d4-43c5-5612-8a86-7a9537a91353' and momento = 'salmo'; -- deve dar 1
