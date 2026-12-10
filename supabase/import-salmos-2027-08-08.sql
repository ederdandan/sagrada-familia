-- Salmo responsorial 2027-08-08 — 19º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-08/2027-08-08.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=8&mes=8&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('ce112f1c-785f-5c79-870d-9059d4b6e99c', 'Salmo 33 — Provai e vede quão suave é o Senhor! (19º Domingo do Tempo Comum)', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 33

[Refrão]
Provai e vede quão suave é o Senhor!

[Estrofe 1]
— Bendirei o Senhor Deus em todo o tempo, seu louvor estará sempre em minha boca. Minha alma se gloria no Senhor; que ouçam os humildes e se alegrem!

[Refrão]

[Estrofe 2]
— Comigo engrandecei ao Senhor Deus, exaltemos todos juntos o seu nome! Todas as vezes que o busquei, ele me ouviu, e de todos os temores me livrou.

[Refrão]

[Estrofe 3]
— Contemplai a sua face e alegrai-vos, e vosso rosto não se cubra de vergonha! Este infeliz gritou a Deus, e foi ouvido, e o Senhor o libertou de toda angústia.

[Refrão]

[Estrofe 4]
— O anjo do Senhor vem acampar ao redor dos que o temem, e os salva. Provai e vede quão suave é o Senhor! Feliz o homem que tem nele o seu refúgio', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=8&mes=8&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ae2f2901-5bad-5d4c-980b-9aa738c504c2', 'd3a26001-d185-5532-80ca-9340873867fb', 'salmo', 0, 'ce112f1c-785f-5c79-870d-9059d4b6e99c', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd3a26001-d185-5532-80ca-9340873867fb' and momento = 'salmo'; -- deve dar 1
