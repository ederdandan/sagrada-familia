-- Salmo responsorial 2027-11-14 — 33º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-11/2027-11-14.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=14&mes=11&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('5cb097f5-8912-5ee9-ae2f-74c835d4ba2a', 'Salmo 15 — Guardai-me, ó Deus, porque em vós me refugio!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 15

[Refrão]
Guardai-me, ó Deus, porque em vós me refugio!

[Estrofe 1]
— Ó Senhor, sois minha herança e minha taça, meu destino está seguro em vossas mãos! Tenho sempre o Senhor ante meus olhos, pois se o tenho a meu lado não vacilo.

[Refrão]

[Estrofe 2]
— Eis porque meu coração está em festa, minha alma rejubila de alegria, e até meu corpo no repouso está tranquilo; pois não haveis de me deixar entregue à morte, nem vosso amigo conhecer a corrupção.

[Refrão]

[Estrofe 3]
— Vós me ensinais vosso caminho para a vida; junto a vós, felicidade sem limites, delícia eterna e alegria ao vosso lado', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=14&mes=11&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('41e673ff-b6c2-5661-9206-2615d27c8b58', '6e429ce6-01c6-5f9b-bf35-025631a29962', 'salmo', 0, '5cb097f5-8912-5ee9-ae2f-74c835d4ba2a', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6e429ce6-01c6-5f9b-bf35-025631a29962' and momento = 'salmo'; -- deve dar 1
