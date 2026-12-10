-- Salmo responsorial 2027-04-25 — 5º Domingo da Páscoa (branca) — 1 música
-- Gerado de repertorio-salmos/2027-04/2027-04-25.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=25&mes=4&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('a521c478-081c-5ee6-8ee4-b445b82528d7', 'Salmo 21 — Senhor, sois meu louvor em meio à grande assembleia!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 21

[Refrão]
Senhor, sois meu louvor em meio à grande assembleia!

[Estrofe 1]
— Sois meu louvor em meio à grande assembleia; cumpro meus votos ante aqueles que vos temem! Vossos pobres vão comer e saciar-se, e os que procuram o Senhor o louvarão: “Seus corações tenham a vida para sempre!”

[Refrão]

[Estrofe 2]
— Lembrem-se disso os confins de toda a terra, para que voltem ao Senhor e se convertam, e se prostrem, adorando, diante dele todos os povos e as famílias das nações. Somente a ele adorarão os poderosos, e os que voltam para o pó o louvarão.

[Refrão]

[Estrofe 3]
— Para ele há de viver a minha alma, toda a minha descendência há de servi-lo; às futuras gerações anunciará o poder e a justiça do Senhor; ao povo novo que há de vir, ela dirá: “Eis a obra que o Senhor realizou!”', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=25&mes=4&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('84669fe6-d703-5cda-9c56-aa26b460314b', '66266d8a-8b4f-5af3-99e2-a9cf520ad20b', 'salmo', 0, 'a521c478-081c-5ee6-8ee4-b445b82528d7', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '66266d8a-8b4f-5af3-99e2-a9cf520ad20b' and momento = 'salmo'; -- deve dar 1
