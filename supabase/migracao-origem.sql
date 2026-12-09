-- Migração 09/12/2026: TAG de origem em musicas (idempotente).
--   manual = digitada na mão no editor
--   pdf    = importada por PDF (com ou sem OCR)
--   web    = trazida da web (repertório de dezembro/2026)
alter table public.musicas add column if not exists origem text;
-- classifica o que já existe: o repertório de dezembro veio da web...
update public.musicas set origem = 'web' where origem is null;
-- ...exceto as 3 músicas dos PDFs enviados por Eder, que vieram de PDF.
update public.musicas set origem = 'pdf' where id in (
  '5c3ee2cb-b8be-5e1d-b7fc-1195340e1533', -- Senhor que vieste salvar
  '001191a5-ebb0-5675-a619-478bf1485163', -- Aleluia
  '09e14549-fe8e-5077-a5b9-9110ac290303'  -- Vem, Senhor, Nossa Esperança
);
