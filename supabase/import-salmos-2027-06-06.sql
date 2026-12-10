-- Salmo responsorial 2027-06-06 — 10º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-06/2027-06-06.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=6&mes=6&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('c0e44848-bae5-58e3-aa6c-9fe4c96f73e6', 'Salmo 129(130) — No Senhor toda graça e redenção!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 129(130),1-2.3-4ab.4c-6.7-8 (R. 7)

[Refrão]
No Senhor toda graça e redenção!

[Estrofe 1]
— Das profundezas eu clamo a vós, Senhor, escutai a minha voz! Vossos ouvidos estejam bem atentos ao clamor da minha prece!

[Refrão]

[Estrofe 2]
— Se levardes em conta nossas faltas, quem haverá de subsistir? Mas em vós se encontra o perdão, eu vos temo e em vós espero.

[Refrão]

[Estrofe 3]
— No Senhor ponho a minha esperança, espero em sua palavra. A minh’alma espera no Senhor mais que o vigia pela aurora.

[Refrão]

[Estrofe 4]
— Espere Israel pelo Senhor, mais que o vigia pela aurora! Pois no Senhor se encontra toda graça e copiosa redenção. Ele vem libertar a Israel de toda a sua culpa', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=6&mes=6&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e9e8f7b4-f425-59b6-8aac-785461412b80', 'ddfb7b0e-dad8-538d-88c4-bae1939f1847', 'salmo', 0, 'c0e44848-bae5-58e3-aa6c-9fe4c96f73e6', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'ddfb7b0e-dad8-538d-88c4-bae1939f1847' and momento = 'salmo'; -- deve dar 1
