-- Salmo responsorial 2027-07-25 — 17º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-07/2027-07-25.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=25&mes=7&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('e33ce6e7-a8d9-5fb6-8848-8aa58ac7814a', 'Salmo 144 — Saciai os vossos filhos, ó Senhor!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 144

[Refrão]
Saciai os vossos filhos, ó Senhor!

[Estrofe 1]
— Que vossas obras, ó Senhor, vos glorifiquem, e os vossos santos com louvores vos bendigam! Narrem a glória e o esplendor do vosso reino e saibam proclamar vosso poder!

[Refrão]

[Estrofe 2]
— Todos os olhos, ó Senhor, em vós esperam e vós lhes dais no tempo certo o alimento; vós abris a vossa mão prodigamente e saciais todo ser vivo com fartura.

[Refrão]

[Estrofe 3]
— É justo o Senhor em seus caminhos, é santo em toda obra que ele faz. Ele está perto da pessoa que o invoca, de todo aquele que o invoca lealmente', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=25&mes=7&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('cb06c735-68b0-5c00-bdc8-c4cd8eaf92ce', '49087ed4-653a-576e-9aef-93bec6bc5f14', 'salmo', 0, 'e33ce6e7-a8d9-5fb6-8848-8aa58ac7814a', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '49087ed4-653a-576e-9aef-93bec6bc5f14' and momento = 'salmo'; -- deve dar 1
