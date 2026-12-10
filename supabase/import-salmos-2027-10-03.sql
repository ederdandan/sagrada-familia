-- Salmo responsorial 2027-10-03 — 27º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-10/2027-10-03.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=3&mes=10&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('d5e9b7a5-9636-5a1e-9695-8c36e422c2b1', 'Salmo 127 — O Senhor te abençoe de Sião, cada dia de tua vida.', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 127

[Refrão]
O Senhor te abençoe de Sião, cada dia de tua vida.

[Estrofe 1]
— Feliz és tu se temes o Senhor e trilhas seus caminhos! Do trabalho de tuas mãos hás de viver, serás feliz, tudo irá bem!

[Refrão]

[Estrofe 2]
— A tua esposa é uma videira bem fecunda no coração da tua casa; os teus filhos são rebentos de oliveira ao redor de tua mesa.

[Refrão]

[Estrofe 3]
— Será assim abençoado todo homem que teme o Senhor. O Senhor te abençoe de Sião, cada dia de tua vida,

[Refrão]

[Estrofe 4]
— para que vejas prosperar Jerusalém, e os filhos dos teus filhos. Ó Senhor, que venha a paz a Israel, que venha a paz ao vosso povo', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=3&mes=10&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('6c90c204-8859-5b75-838f-9bacd0693299', '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82', 'salmo', 0, 'd5e9b7a5-9636-5a1e-9695-8c36e422c2b1', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '18e9e4a4-c5ab-5a6d-9f9b-0aa6aefc5e82' and momento = 'salmo'; -- deve dar 1
