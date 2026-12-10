-- Salmo responsorial 2027-12-05 — 2º Domingo do Advento (roxa) — 1 música
-- Gerado de repertorio-salmos/2027-12/2027-12-05.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=5&mes=12&ano=2027).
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
— Chorando de tristeza sairão, espalhando suas sementes; cantando de alegria voltarão, carregando os seus feixes', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=5&mes=12&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('4b9c8bb1-c3da-57e8-9954-b9af43de99f4', '2614623e-c447-52b9-a3cc-37b44819a644', 'salmo', 0, '2f688c78-198d-517e-9d6f-380c459d5658', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '2614623e-c447-52b9-a3cc-37b44819a644' and momento = 'salmo'; -- deve dar 1
