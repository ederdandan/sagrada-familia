-- Salmo responsorial 2027-05-09 — Ascensão do Senhor (branca) — 1 música
-- Gerado de repertorio-salmos/2027-05/2027-05-09.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=9&mes=5&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('bde9014e-7745-50ce-be2b-0421d59f03dc', 'Salmo 46 — Por entre aclamações Deus se elevou, o Senhor subiu ao toque da trombeta.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 46

[Refrão]
Por entre aclamações Deus se elevou, o Senhor subiu ao toque da trombeta.

[Estrofe 1]
— Povos todos do universo, batei palmas, gritai a Deus aclamações de alegria! Porque sublime é o Senhor, o Deus Altíssimo, o soberano que domina toda a terra.

[Refrão]

[Estrofe 2]
— Por entre aclamações Deus se elevou, o Senhor subiu ao toque da trombeta. Salmodiai ao nosso Deus ao som da harpa, salmodiai ao som da harpa ao nosso Rei!

[Refrão]

[Estrofe 3]
— Porque Deus é o grande Rei de toda a terra, ao som da harpa acompanhai os seus louvores! Deus reina sobre todas as nações, está sentado no seu trono glorioso', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=9&mes=5&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('5e90e4d8-1add-574f-9e1b-dcfcba1cf6c7', 'fe1c335f-345a-51c1-8e8c-cee47b9df0ec', 'salmo', 0, 'bde9014e-7745-50ce-be2b-0421d59f03dc', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'fe1c335f-345a-51c1-8e8c-cee47b9df0ec' and momento = 'salmo'; -- deve dar 1
