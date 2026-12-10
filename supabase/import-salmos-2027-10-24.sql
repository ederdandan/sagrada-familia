-- Salmo responsorial 2027-10-24 — 30º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-10/2027-10-24.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=24&mes=10&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('2f688c78-198d-517e-9d6f-380c459d5658', 'Salmo 125 — Maravilhas fez conosco o Senhor, exultemos de alegria!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 125

[Refrão]
Maravilhas fez conosco o Senhor, exultemos de alegria!

[Estrofe 1]
— Quando o Senhor reconduziu nossos cativos, parecíamos sonhar; encheu-se de sorriso nossa boca, nossos lábios, de canções.

[Refrão]

[Estrofe 2]
— Entre os gentios se dizia: “Maravilhas fez com eles o Senhor!” Sim, maravilhas fez conosco o Senhor, exultemos de alegria!

[Refrão]

[Estrofe 3]
— Mudai a nossa sorte, ó Senhor, como torrentes no deserto. Os que lançam as sementes entre lágrimas, ceifarão com alegria.

[Refrão]

[Estrofe 4]
— Chorando de tristeza sairão, espalhando suas sementes; cantando de alegria voltarão, carregando os seus feixes', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=24&mes=10&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('b494fd5f-cad0-507d-abd6-8cbb78aec913', '1d84ec40-2318-51f4-92db-2c6155306c19', 'salmo', 0, '2f688c78-198d-517e-9d6f-380c459d5658', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '1d84ec40-2318-51f4-92db-2c6155306c19' and momento = 'salmo'; -- deve dar 1
