-- Salmo responsorial 2027-11-21 — Nosso Senhor Jesus Cristo, Rei do Universo (branca) — 1 música
-- Gerado de repertorio-salmos/2027-11/2027-11-21.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=21&mes=11&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('19b59d90-6a4a-59d2-b164-6c8360602642', 'Salmo 92 — Deus é Rei e se vestiu de majestade, glória ao Senhor!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 92

[Refrão]
Deus é Rei e se vestiu de majestade, glória ao Senhor!

[Estrofe 1]
— Deus é Rei e se vestiu de majestade, revestiu-se de poder e de esplendor!

[Refrão]

[Estrofe 2]
— Vós firmastes o universo inabalável, vós firmastes vosso trono desde a origem, desde sempre, ó Senhor, vós existis!

[Refrão]

[Estrofe 3]
— Verdadeiros são os vossos testemunhos, refulge a santidade em vossa casa, pelos séculos dos séculos, Senhor', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=21&mes=11&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('20768967-71cc-59f6-a27d-42fb69afd5ba', '7af1508f-ac22-5914-b5be-c72cdf0b8933', 'salmo', 0, '19b59d90-6a4a-59d2-b164-6c8360602642', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '7af1508f-ac22-5914-b5be-c72cdf0b8933' and momento = 'salmo'; -- deve dar 1
