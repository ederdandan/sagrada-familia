-- Salmo responsorial 2027-08-29 — 22º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-08/2027-08-29.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=29&mes=8&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('4d83a58f-be6d-53b8-a9fc-5438af6131c1', 'Salmo 14 — Senhor, quem morará em vossa casa e no vosso monte santo habitará?', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 14

[Refrão]
Senhor, quem morará em vossa casa e no vosso monte santo habitará?

[Estrofe 1]
— É aquele que caminha sem pecado e pratica a justiça fielmente; que pensa a verdade no seu íntimo e não solta em calúnias sua língua.

[Refrão]

[Estrofe 2]
— Que em nada prejudica o seu irmão, nem cobre de insultos seu vizinho; que não dá valor algum ao homem ímpio, mas honra os que respeitam o Senhor.

[Refrão]

[Estrofe 3]
— Não empresta o seu dinheiro com usura, nem se deixa subornar contra o inocente. Jamais vacilará quem vive assim', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=29&mes=8&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('1d8c6797-bb52-5fbc-a2c8-dda7ddf8375e', 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c', 'salmo', 0, '4d83a58f-be6d-53b8-a9fc-5438af6131c1', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bb125cbd-1ad1-5b80-a006-73a9cac6d89c' and momento = 'salmo'; -- deve dar 1
