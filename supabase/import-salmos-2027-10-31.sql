-- Salmo responsorial 2027-10-31 — 31º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-10/2027-10-31.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=31&mes=10&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('23a76f57-f274-5c83-9b7c-cb0364d942fe', 'Salmo 17(18) — Eu vos amo, ó Senhor, porque sois minha força!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 17(18),2-.3a.3bc-4.47.51ab (R. 2)

[Refrão]
Eu vos amo, ó Senhor, porque sois minha força!

[Estrofe 1]
— Eu vos amo, ó Senhor! Sois minha força, minha rocha, meu refúgio e salvador! Ó meu Deus, sois o rochedo que me abriga, minha força e poderosa salvação.

[Refrão]

[Estrofe 2]
— Ó meu Deus, sois o rochedo que me abriga, sois meu escudo e proteção: em vós espero! Invocarei o meu Senhor: a ele a glória! E dos meus perseguidores serei salvo!

[Refrão]

[Estrofe 3]
— Viva o Senhor! Bendito seja o meu rochedo! E louvado seja Deus, meu salvador! Concedeis ao vosso rei grandes vitórias e mostrais misericórdia ao vosso ungido.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=31&mes=10&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('09c9c8c8-036f-5e31-8c24-bfc6fc435cbe', 'ca9b96dd-ec6f-5ce9-9685-7ab729d72195', 'salmo', 0, '23a76f57-f274-5c83-9b7c-cb0364d942fe', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ca9b96dd-ec6f-5ce9-9685-7ab729d72195' and momento = 'salmo'; -- deve dar 1
