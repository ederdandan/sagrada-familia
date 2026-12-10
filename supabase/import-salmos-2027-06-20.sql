-- Salmo responsorial 2027-06-20 — 12º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-06/2027-06-20.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=20&mes=6&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('df419798-bc97-5b4e-a5b8-30a98a3ade70', 'Salmo 106 — Dai graças ao Senhor, porque ele é bom, porque eterna é a sua misericórdia!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 106

[Refrão]
Dai graças ao Senhor, porque ele é bom, porque eterna é a sua misericórdia!

[Estrofe 1]
— Os que sulcam o alto-mar com seus navios, para ir comerciar nas grandes águas, testemunharam os prodígios do Senhor e as suas maravilhas no alto-mar.

[Refrão]

[Estrofe 2]
— Ele ordenou, e levantou-se o furacão, arremessando grandes ondas para o alto; aos céus subiam e desciam aos abismos, seus corações desfaleciam de pavor.

[Refrão]

[Estrofe 3]
— Mas gritaram ao Senhor na aflição, e ele os libertou daquela angústia. Transformou a tempestade em bonança, e as ondas do oceano se calaram.

[Refrão]

[Estrofe 4]
— Alegraram-se ao ver o mar tranquilo, e ao porto desejado os conduziu. Agradeçam ao Senhor por seu amor e por suas maravilhas entre os homens', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=20&mes=6&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('552c76cd-291e-5b94-8141-d60a84dffdf0', '454f6252-9261-5e48-b7dc-e30fc76f514b', 'salmo', 0, 'df419798-bc97-5b4e-a5b8-30a98a3ade70', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '454f6252-9261-5e48-b7dc-e30fc76f514b' and momento = 'salmo'; -- deve dar 1
