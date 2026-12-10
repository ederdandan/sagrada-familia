-- Salmo responsorial 2027-05-02 — 6º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-salmos/2027-05/2027-05-02.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=2&mes=5&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('6ca80bbe-d78a-58f9-8f5c-6dc18a682de8', 'Salmo 97 — O Senhor fez conhecer a salvação e revelou sua justiça às nações.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 97

[Refrão]
O Senhor fez conhecer a salvação e revelou sua justiça às nações.

[Estrofe 1]
— Cantai ao Senhor Deus um canto novo, porque ele fez prodígios! Sua mão e o seu braço forte e santo alcançaram-lhe a vitória.

[Refrão]

[Estrofe 2]
— O Senhor fez conhecer a salvação, e às nações, sua justiça; recordou o seu amor sempre fiel pela casa de Israel.

[Refrão]

[Estrofe 3]
— Os confins do universo contemplaram a salvação do nosso Deus. Aclamai o Senhor Deus, ó terra inteira, alegrai-vos e exultai', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=2&mes=5&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('40cb9338-b562-5331-9c60-766cf1f14157', 'd969c20a-4e2e-50ed-8886-c29d082636ab', 'salmo', 0, '6ca80bbe-d78a-58f9-8f5c-6dc18a682de8', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'd969c20a-4e2e-50ed-8886-c29d082636ab' and momento = 'salmo'; -- deve dar 1
