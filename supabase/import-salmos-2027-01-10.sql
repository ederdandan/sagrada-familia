-- Salmo responsorial 2027-01-10 — Batismo do Senhor (Branco) — 1 música
-- Gerado de repertorio-salmos/2027-01/2027-01-10.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=10&mes=1&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('09049742-c149-5483-91f8-a5a2c2a0078b', 'Salmo 28(29) — Que o Senhor abençoe, com a paz, o seu povo!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 28(29),1a.2.3ac-4.3b.9b-10 (R. 11b)

[Refrão]
Que o Senhor abençoe, com a paz, o seu povo!

[Estrofe 1]
— Filhos de Deus, tributai ao Senhor, tributai-lhe a glória e o poder! Dai-lhe a glória devida ao seu nome; adorai-o com santo ornamento!

[Refrão]

[Estrofe 2]
— Eis a voz do Senhor sobre as águas, sua voz sobre as águas imensas! Eis a voz do Senhor com poder! Eis a voz do Senhor majestosa.

[Refrão]

[Estrofe 3]
— Sua voz no trovão reboando! No seu templo os fiéis bradam: “Glória!” É o Senhor que domina os dilúvios, o Senhor reinará para sempre!', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=10&mes=1&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('46834ddd-1082-5ee5-b50b-18ee40129d44', '15b5b03b-94ff-5534-af6c-0acb62202d4e', 'salmo', 0, '09049742-c149-5483-91f8-a5a2c2a0078b', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '15b5b03b-94ff-5534-af6c-0acb62202d4e' and momento = 'salmo'; -- deve dar 1
