-- Salmo responsorial 2027-05-23 — Santíssima Trindade (branca) — 1 música
-- Gerado de repertorio-salmos/2027-05/2027-05-23.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=23&mes=5&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0e42afc6-d46f-5bcd-851f-e9bc8fb8b1ab', 'Salmo 32 — Feliz o povo que o Senhor escolheu por sua herança.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 32

[Refrão]
Feliz o povo que o Senhor escolheu por sua herança.

[Estrofe 1]
— Reta é a palavra do Senhor, e tudo o que ele faz merece fé. Deus ama o direito e a justiça, transborda em toda a terra a sua graça.

[Refrão]

[Estrofe 2]
— A palavra do Senhor criou os céus, e o sopro de seus lábios, as estrelas. Ele falou e toda a terra foi criada, ele ordenou e as coisas todas existiram.

[Refrão]

[Estrofe 3]
— Mas o Senhor pousa o olhar sobre os que o temem, e que confiam esperando em seu amor, para da morte libertar as suas vidas e alimentá-los quando é tempo de penúria.

[Refrão]

[Estrofe 4]
— No Senhor nós esperamos confiantes, porque ele é nosso auxílio e proteção! Sobre nós venha, Senhor, a vossa graça, da mesma forma que em vós nós esperamos', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=23&mes=5&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('65ce750d-6233-5536-86e8-c9b3167276df', '47e108d7-8ccd-5601-b09b-db06476e7fc3', 'salmo', 0, '0e42afc6-d46f-5bcd-851f-e9bc8fb8b1ab', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '47e108d7-8ccd-5601-b09b-db06476e7fc3' and momento = 'salmo'; -- deve dar 1
