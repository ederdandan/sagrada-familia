-- Salmo responsorial 2027-03-14 — 5º Domingo da Quaresma (roxa) — 1 música
-- Gerado de repertorio-salmos/2027-03/2027-03-14.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=14&mes=3&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('0530728c-f906-5050-9968-24573a295109', 'Salmo 50 — Criai em mim um coração que seja puro!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 50

[Refrão]
Criai em mim um coração que seja puro!

[Estrofe 1]
— Tende piedade, ó meu Deus, misericórdia! Na imensidão de vosso amor, purificai-me! Lavai-me todo inteiro do pecado, e apagai completamente a minha culpa!

[Refrão]

[Estrofe 2]
— Criai em mim um coração que seja puro, dai-me de novo um espírito decidido. Ó Senhor, não me afasteis de vossa face, nem retireis de mim o vosso Santo Espírito!

[Refrão]

[Estrofe 3]
— Dai-me de novo a alegria de ser salvo e confirmai-me com espírito generoso! Ensinarei vosso caminho aos pecadores, e para vós se voltarão os transviados.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=14&mes=3&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('2002d157-273f-53f6-b507-4542a6047a84', '6bef3327-3a88-5745-9fa8-4a0d09ade655', 'salmo', 0, '0530728c-f906-5050-9968-24573a295109', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '6bef3327-3a88-5745-9fa8-4a0d09ade655' and momento = 'salmo'; -- deve dar 1
