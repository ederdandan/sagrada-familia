-- Salmo responsorial 2027-01-03 — Epifania do Senhor (Branco) — 1 música
-- Gerado de repertorio-salmos/2027-01/2027-01-03.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=3&mes=1&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('502ba406-9163-5e74-a222-4b757ba1b03c', 'Salmo 71 — As nações de toda a terra hão de adorar-vos, ó Senhor!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 71

[Refrão]
As nações de toda a terra hão de adorar-vos, ó Senhor!

[Estrofe 1]
— Dai ao Rei vossos poderes, Senhor Deus, vossa justiça ao descendente da realeza! Com justiça ele governe o vosso povo, com equidade ele julgue os vossos pobres.

[Refrão]

[Estrofe 2]
— Nos seus dias a justiça florirá e grande paz, até que a lua perca o brilho! De mar a mar estenderá o seu domínio, e desde o rio até os confins de toda a terra!

[Refrão]

[Estrofe 3]
— Os reis de Társis e das ilhas hão de vir e oferecer-lhe seus presentes e seus dons; e também os reis de Seba e de Sabá hão de trazer-lhe oferendas e tributos. Os reis de toda a terra hão de adorá-lo, e todas as nações hão de servi-lo.

[Refrão]

[Estrofe 4]
— Libertará o indigente que suplica, e o pobre ao qual ninguém quer ajudar. Terá pena do indigente e do infeliz, e a vida dos humildes salvará', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=3&mes=1&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4667e6a5-e3e3-5d53-9436-4c0511aaa691', 'db0e9c5b-f94b-5147-9be4-7bb672c45900', 'salmo', 0, '502ba406-9163-5e74-a222-4b757ba1b03c', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'db0e9c5b-f94b-5147-9be4-7bb672c45900' and momento = 'salmo'; -- deve dar 1
