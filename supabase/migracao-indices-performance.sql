-- Índices para o acervo crescer sem travar.
-- 2027 já tem ~1000 músicas; com 2028/2029 serão ~3000. Sem índice, a
-- ordenação por título e a checagem de momento varrem a tabela inteira.
-- Idempotente: pode rodar de novo sem erro.

-- Acervo: a lista ordena por título (store.musicas).
create index if not exists musicas_titulo_idx
  on public.musicas (titulo);

-- Checagem de "momento em uso" ao excluir categoria (store, 1 linha).
create index if not exists missa_itens_momento_idx
  on public.missa_itens (momento);

-- Calendário: missas(de, ate) filtra por data e ordena por data, horário.
create index if not exists missas_data_horario_idx
  on public.missas (data, horario);
