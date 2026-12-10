-- Salmo responsorial 2027-05-30 — 9º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-05/2027-05-30.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=30&mes=5&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('17dddc3e-a0ff-577f-b178-0ecd81637ff9', 'Salmo 80(81) — Exultai no Senhor, nossa força.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 80(81),3-4.5-6ab.6c-8a.10-11b (R. 2a)

[Refrão]
Exultai no Senhor, nossa força.

[Estrofe 1]
— Cantai salmos, tocai tamborim, harpa e lira suaves tocai! Na lua nova tocai a trombeta, na lua cheia, na festa solene!

[Refrão]

[Estrofe 2]
— Porque isto é costume em Jacó, um preceito do Deus de Israel; uma lei que foi dada a José, quando o povo saiu do Egito.

[Refrão]

[Estrofe 3]
— Eis que ouço uma voz que não conheço: "Aliviei as tuas costas de seu fardo, cestos pesados eu tirei de tuas mãos. Na angústia a mim clamaste, e te salvei.

[Refrão]

[Estrofe 4]
— Em teu meio não exista um deus estranho nem adores a um deus desconhecido! Porque eu sou o teu Deus e teu Senhor, que da terra do Egito te arranquei', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=30&mes=5&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('ac8e3220-687d-5914-af5c-6f9b593fc525', '930b629b-a633-5ba1-9ae8-2d24fc3bb999', 'salmo', 0, '17dddc3e-a0ff-577f-b178-0ecd81637ff9', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '930b629b-a633-5ba1-9ae8-2d24fc3bb999' and momento = 'salmo'; -- deve dar 1
