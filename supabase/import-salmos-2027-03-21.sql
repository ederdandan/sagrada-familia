-- Salmo responsorial 2027-03-21 — Domingo de Ramos da Paixão do Senhor (vermelha) — 1 música
-- Gerado de repertorio-salmos/2027-03/2027-03-21.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=21&mes=3&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('1d7eb141-0d85-5595-a4c4-2a5f9da34216', 'Salmo 21 — Meu Deus, meu Deus, por que me abandonastes?', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 21

[Refrão]
Meu Deus, meu Deus, por que me abandonastes?

[Estrofe 1]
— Riem de mim todos aqueles que me veem, torcem os lábios e sacodem a cabeça: “Ao Senhor se confiou, ele o liberte e agora o salve, se é verdade que ele o ama!”

[Refrão]

[Estrofe 2]
— Cães numerosos me rodeiam furiosos, e por um bando de malvados fui cercado. Transpassaram minhas mãos e os meus pés e eu posso contar todos os meus ossos.

[Refrão]

[Estrofe 3]
— Eles repartem entre si as minhas vestes e sorteiam entre si a minha túnica. Vós, porém, ó meu Senhor, não fiqueis longe, ó minha força, vinde logo em meu socorro!

[Refrão]

[Estrofe 4]
— Anunciarei o vosso nome a meus irmãos e no meio da assembleia hei de louvar-vos! Vós que temeis ao Senhor Deus, dai-lhe louvores, glorificai-o, descendentes de Jacó, e respeitai-o, toda a raça de Israel!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=21&mes=3&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e3881396-531a-58c8-80bc-01d2b8bd9e6f', '9f38da32-bcfa-5382-bdf2-3d516c09669d', 'salmo', 0, '1d7eb141-0d85-5595-a4c4-2a5f9da34216', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '9f38da32-bcfa-5382-bdf2-3d516c09669d' and momento = 'salmo'; -- deve dar 1
