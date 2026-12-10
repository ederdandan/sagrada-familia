-- Salmo responsorial 2027-09-12 — 24º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-09/2027-09-12.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=12&mes=9&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a56d9b10-dfa8-599f-b330-1f596f2f791d', 'Salmo 114 — Andarei na presença de Deus, junto a ele, na terra dos vivos.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 114

[Refrão]
Andarei na presença de Deus, junto a ele, na terra dos vivos.

[Estrofe 1]
— Eu amo o Senhor, porque ouve o grito da minha oração. Inclinou para mim seu ouvido, no dia em que eu o invoquei.

[Refrão]

[Estrofe 2]
— Prendiam-me as cordas da morte, apertavam-me os laços do abismo; invadiam-me angústia e tristeza: eu então invoquei o Senhor: “Salvai, ó Senhor, minha vida!”

[Refrão]

[Estrofe 3]
— O Senhor é justiça e bondade, nosso Deus é amor-compaixão. É o Senhor quem defende os humildes; eu estava oprimido, e salvou-me.

[Refrão]

[Estrofe 4]
— Libertou minha vida da morte, enxugou de meus olhos o pranto e livrou os meus pés do tropeço. Andarei na presença de Deus, junto a ele na terra dos vivos', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=12&mes=9&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('f1bd0f4e-62fb-51eb-bd07-f31a6acfba24', '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d', 'salmo', 0, 'a56d9b10-dfa8-599f-b330-1f596f2f791d', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '9b95f7a6-18bf-5784-81a6-8a6a17f1f85d' and momento = 'salmo'; -- deve dar 1
