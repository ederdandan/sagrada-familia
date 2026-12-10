-- Salmo responsorial 2027-07-04 — Santos Pedro e Paulo Apóstolos (vermelha) — 1 música
-- Gerado de repertorio-salmos/2027-07/2027-07-04.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=4&mes=7&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c5dd8656-b152-5ba3-b992-ad71dbcd19fa', 'Salmo 33 — De todos os temores me livrou o Senhor Deus.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 33

[Refrão]
De todos os temores me livrou o Senhor Deus.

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
— O anjo do Senhor vem acampar ao redor dos que o temem, e os salva. Provai e vede quão suave é o Senhor! Feliz o homem que tem nele o seu refúgio', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=4&mes=7&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('9a85b6fe-cf0b-5085-9ae1-26528f57064f', 'c9d05f4a-96c2-502c-87af-8d5d9a3e35dd', 'salmo', 0, 'c5dd8656-b152-5ba3-b992-ad71dbcd19fa', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'c9d05f4a-96c2-502c-87af-8d5d9a3e35dd' and momento = 'salmo'; -- deve dar 1
