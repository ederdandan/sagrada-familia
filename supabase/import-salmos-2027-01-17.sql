-- Salmo responsorial 2027-01-17 — 2º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-01/2027-01-17.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=17&mes=1&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('fd68af09-746f-5661-917f-1c71699d52dd', 'Salmo 39 — Eu disse: “Eis que venho, Senhor!” Com prazer faço a vossa vontade.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 39

[Refrão]
Eu disse: “Eis que venho, Senhor!” Com prazer faço a vossa vontade.

[Estrofe 1]
— Esperando, esperei no Senhor, e inclinando-se, ouviu meu clamor. Canto novo ele pôs em meus lábios, um poema em louvor ao Senhor.

[Refrão]

[Estrofe 2]
— Sacrifício e oblação não quisestes, mas abristes, Senhor, meus ouvidos; não pedistes ofertas nem vítimas, holocaustos por nossos pecados.

[Refrão]

[Estrofe 3]
— E então eu vos disse: “Eis que venho!” Sobre mim está escrito no livro: “Com prazer faço a vossa vontade, guardo em meu coração vossa lei!”

[Refrão]

[Estrofe 4]
— Boas-novas de vossa justiça anunciei numa grande assembleia; vós sabeis: não fechei os meus lábios', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=17&mes=1&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('12fa5b8b-c9e9-5d6e-b5e1-80c370aa6709', 'afaad74c-f837-55b6-b6b8-1338ee063290', 'salmo', 0, 'fd68af09-746f-5661-917f-1c71699d52dd', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'afaad74c-f837-55b6-b6b8-1338ee063290' and momento = 'salmo'; -- deve dar 1
