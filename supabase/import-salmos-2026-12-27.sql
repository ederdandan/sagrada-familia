-- Salmo responsorial 2026-12-27 — Sagrada Família de Jesus, Maria e José (branco) — 1 música
-- Gerado de repertorio-salmos/2026-12/2026-12-27.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=27&mes=12&ano=2026).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('04f3d699-7ea1-5d70-b44f-0b0a4fabec0c', 'Salmo 127(128) — Felizes os que temem o Senhor e trilham seus caminhos!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 127(128)

[Refrão]
Felizes os que temem o Senhor e trilham seus caminhos!

[Estrofe 1]
— Feliz és tu se temes o Senhor e trilhas seus caminhos! Do trabalho de tuas mãos hás de viver, serás feliz, tudo irá bem!

[Refrão]

[Estrofe 2]
— A tua esposa é uma videira bem fecunda no coração da tua casa; os teus filhos são rebentos de oliveira ao redor de tua mesa.

[Refrão]

[Estrofe 3]
— Será assim abençoado todo homem que teme o Senhor. O Senhor te abençoe de Sião, cada dia de tua vida.', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=27&mes=12&ano=2026', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('e8d16a84-629e-5ca2-b21c-8294760e7147', 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550', 'salmo', 0, '04f3d699-7ea1-5d70-b44f-0b0a4fabec0c', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = 'bf15bb9f-9b24-5720-b8fc-9d66c54fc550' and momento = 'salmo'; -- deve dar 1
