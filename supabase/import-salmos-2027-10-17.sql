-- Salmo responsorial 2027-10-17 — 29º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-10/2027-10-17.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=17&mes=10&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d1e3fb21-ff9f-5ad5-95fd-041d84bfe294', 'Salmo 32 — Sobre nós venha, Senhor, a vossa graça, pois, em vós, nós esperamos!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 32

[Refrão]
Sobre nós venha, Senhor, a vossa graça, pois, em vós, nós esperamos!

[Estrofe 1]
— Pois reta é a palavra do Senhor, e tudo o que ele faz merece fé. Deus ama o direito e a justiça, transborda em toda a terra a sua graça.

[Refrão]

[Estrofe 2]
— Mas o Senhor pousa o olhar sobre os que o temem, e que confiam esperando em seu amor, para da morte libertar as suas vidas e alimentá-los quando é tempo de penúria.

[Refrão]

[Estrofe 3]
— No Senhor nós esperamos confiantes, porque ele é nosso auxílio e proteção! Sobre nós venha, Senhor, a vossa graça, da mesma forma que em vós nós esperamos', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=17&mes=10&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b949faa4-1c02-5701-8bbe-18e9c1e14955', '8f0d4971-c0e5-59a8-a58e-24cc64977753', 'salmo', 0, 'd1e3fb21-ff9f-5ad5-95fd-041d84bfe294', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '8f0d4971-c0e5-59a8-a58e-24cc64977753' and momento = 'salmo'; -- deve dar 1
