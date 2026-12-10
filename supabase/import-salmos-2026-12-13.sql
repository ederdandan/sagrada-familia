-- Salmo responsorial 2026-12-13 — 3º Domingo do Advento (rosa) — 1 música
-- Gerado de repertorio-salmos/2026-12/2026-12-13.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=13&mes=12&ano=2026).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('83774664-bebc-5794-aea7-ddc3ab5313bd', 'Magnificat (Lc 1) — A minha alma se alegra no meu Deus.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl Lc 1

[Refrão]
A minha alma se alegra no meu Deus.

[Estrofe 1]
– A minha alma engrandece ao Senhor, e se alegrou o meu espírito em Deus, meu salvador, pois ele viu a pequenez de sua serva, desde agora as gerações hão de chamar-me de bendita.

[Refrão]

[Estrofe 2]
– O Poderoso fez por mim maravilhas, e santo é o seu nome! Seu amor, de geração em geração, chega a todos os que o respeitam.

[Refrão]

[Estrofe 3]
– De bens saciou os famintos e despediu, sem nada, os ricos. Acolheu Israel, seu servidor, fiel ao seu amor.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=13&mes=12&ano=2026', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('c1940c1b-1d83-539d-a0ef-eb874c61f549', 'c1184220-fae4-4b1a-b8d4-dd2782c8fcdc', 'salmo', 0, '83774664-bebc-5794-aea7-ddc3ab5313bd', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c1184220-fae4-4b1a-b8d4-dd2782c8fcdc' and momento = 'salmo'; -- deve dar 1
