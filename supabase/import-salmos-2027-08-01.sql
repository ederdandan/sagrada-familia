-- Salmo responsorial 2027-08-01 — 18º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-08/2027-08-01.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=1&mes=8&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c800178b-a8f5-5604-ab43-8a97fe09957a', 'Salmo 77 — O Senhor deu a comer o pão do céu.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 77

[Refrão]
O Senhor deu a comer o pão do céu.

[Estrofe 1]
— Tudo aquilo que ouvimos e aprendemos, e transmitiram para nós os nossos pais, não haveremos de ocultar a nossos filhos, mas à nova geração nós contaremos: as grandezas do Senhor e seu poder.

[Refrão]

[Estrofe 2]
— Ordenou, então, às nuvens lá dos céus, e as comportas das alturas fez abrir; fez chover-lhes o maná e alimentou-os, e lhes deu para comer o pão do céu.

[Refrão]

[Estrofe 3]
— O homem se nutriu do pão dos anjos, e mandou-lhes alimento em abundância; conduziu-os para a Terra Prometida, para o Monte que seu braço conquistou', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=1&mes=8&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('315a7ad4-ebd5-5b9f-98d0-ea1cfc436449', 'ddd8dca8-32ac-5c3b-87f3-19e668041a6c', 'salmo', 0, 'c800178b-a8f5-5604-ab43-8a97fe09957a', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ddd8dca8-32ac-5c3b-87f3-19e668041a6c' and momento = 'salmo'; -- deve dar 1
