-- Salmo responsorial 2027-02-21 — 2º Domingo da Quaresma (roxo) — 1 música
-- Gerado de repertorio-salmos/2027-02/2027-02-21.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=21&mes=2&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('b0b0dd3f-0fdd-5473-b2eb-36cbd15608f5', 'Salmo 115 — Andarei na presença de Deus, junto a ele na terra dos vivos.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 115(116B),10.15.16-17.18-19 (R. Sl 114,9)

[Refrão]
Andarei na presença de Deus, junto a ele na terra dos vivos.

[Estrofe 1]
— Guardei a minha fé, mesmo dizendo: “É demais o sofrimento em minha vida!” É sentida por demais pelo Senhor a morte de seus santos, seus amigos.

[Refrão]

[Estrofe 2]
— Eis que sou o vosso servo, ó Senhor, † vosso servo que nasceu de vossa serva; mas me quebrastes os grilhões da escravidão! Por isso oferto um sacrifício de louvor, invocando o nome santo do Senhor.

[Refrão]

[Estrofe 3]
— Vou cumprir minhas promessas ao Senhor na presença de seu povo reunido; nos átrios da casa do Senhor, em teu meio, ó cidade de Sião!.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=21&mes=2&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('bb02e5d9-b651-5580-8119-2d41afcd4be5', 'dd073090-e508-5474-942c-2d1eb21b093c', 'salmo', 0, 'b0b0dd3f-0fdd-5473-b2eb-36cbd15608f5', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'dd073090-e508-5474-942c-2d1eb21b093c' and momento = 'salmo'; -- deve dar 1
