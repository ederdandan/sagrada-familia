-- Salmo responsorial 2027-01-24 — 3º Domingo do Tempo Comum (verde) — 1 música
-- Gerado de repertorio-salmos/2027-01/2027-01-24.json. Idempotente: pode rodar de novo.
-- Fonte: API de liturgia (https://liturgia.up.railway.app/v2/?dia=24&mes=1&ano=2027).
-- A missa já existe no banco (não há insert de missa aqui).
-- O item entra como OPCIONAL (coluna 'oficial' fora do insert, default false):
-- o salmo está SEM CIFRA, aguardando cifragem. Nunca marcar como oficial
-- antes de ter cifra.
begin;
insert into public.musicas (id, titulo, autor, tom, conteudo, youtube_url, fonte, fonte_url, origem) values ('14984c2c-8c2f-5390-855b-e6e3664076c7', 'Salmo 24 — Mostrai-me, ó Senhor, vossos caminhos, vossa verdade me oriente e me conduza!', NULL, NULL, 'SEM CIFRA — letra do salmo responsorial, aguardando cifragem.
Referência: Sl 24

[Refrão]
Mostrai-me, ó Senhor, vossos caminhos, vossa verdade me oriente e me conduza!

[Estrofe 1]
— Mostrai-me, ó Senhor, vossos caminhos, e fazei-me conhecer a vossa estrada! Vossa verdade me oriente e me conduza, porque sois o Deus da minha salvação.

[Refrão]

[Estrofe 2]
— Recordai, Senhor meu Deus, vossa ternura e a vossa compaixão que são eternas! De mim lembrai-vos, porque sois misericórdia e sois bondade sem limites, ó Senhor!

[Refrão]

[Estrofe 3]
— O Senhor é piedade e retidão, e reconduz ao bom caminho os pecadores. Ele dirige os humildes na justiça, e aos pobres ele ensina o seu caminho', NULL, 'Liturgia Diária (API)', 'https://liturgia.up.railway.app/v2/?dia=24&mes=1&ano=2027', 'web') on conflict (id) do update set titulo = excluded.titulo, autor = excluded.autor, tom = excluded.tom, conteudo = excluded.conteudo, youtube_url = excluded.youtube_url, fonte = excluded.fonte, fonte_url = excluded.fonte_url, origem = excluded.origem;
insert into public.missa_itens (id, missa_id, momento, posicao, musica_id, tom, capo, observacao) values ('aef4169e-d536-5359-a16e-72505e584e89', '20a0ca9f-63c3-5e48-8082-8e59c2e14c38', 'salmo', 0, '14984c2c-8c2f-5390-855b-e6e3664076c7', NULL, 0, 'Salmo do dia') on conflict (id) do update set momento = excluded.momento, posicao = excluded.posicao, musica_id = excluded.musica_id, tom = excluded.tom, observacao = excluded.observacao;
commit;
-- verificação: select count(*) from public.missa_itens where missa_id = '20a0ca9f-63c3-5e48-8082-8e59c2e14c38' and momento = 'salmo'; -- deve dar 1
