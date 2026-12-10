-- Salmo responsorial 2027-05-16 — Domingo de Pentecostes (vermelha) — 1 música
-- Gerado de repertorio-salmos/2027-05/2027-05-16.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=16&mes=5&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('9aba4531-4ffe-5a5e-9df3-8745b3eb31ed', 'Salmo 103 — Enviai o vosso Espírito, Senhor, e da terra toda a face renovai.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 103

[Refrão]
Enviai o vosso Espírito, Senhor, e da terra toda a face renovai.

[Estrofe 1]
— Bendize, ó minha alma, ao Senhor! Ó meu Deus e meu Senhor, como sois grande! Quão numerosas, ó Senhor, são vossas obras! Encheu-se a terra com as vossas criaturas!

[Refrão]

[Estrofe 2]
— Se tirais o seu respiro, elas perecem e voltam para o pó de onde vieram. Enviais o vosso espírito e renascem e da terra toda a face renovais.

[Refrão]

[Estrofe 3]
— Que a glória do Senhor perdure sempre, e alegre-se o Senhor em suas obras! Hoje seja-lhe agradável o meu canto, pois o Senhor é a minha grande alegria', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=16&mes=5&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('437c6d45-8690-595b-ada4-749136c20f0b', '91e2a58b-fd14-5f74-b967-f42a133b3c70', 'salmo', 0, '9aba4531-4ffe-5a5e-9df3-8745b3eb31ed', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '91e2a58b-fd14-5f74-b967-f42a133b3c70' and momento = 'salmo'; -- deve dar 1
