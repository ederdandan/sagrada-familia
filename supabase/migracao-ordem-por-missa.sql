-- Migração 10/12/2026: ordem por missa para músicas de momentos personalizados (idempotente).
--   apos_momento = depois de qual momento este canto aparece NESTA missa
--   (ex.: a Entrada da Vela depois das Oferendas numa festa, depois da
--   Entrada no padrão). NULL = segue o padrão da categoria
--   (momentos_personalizados.apos_momento). Só vale para momentos
--   personalizados; os 12 momentos fixos seguem a ordem litúrgica.
alter table public.missa_itens add column if not exists apos_momento text;
comment on column public.missa_itens.apos_momento is 'Depois de qual momento este canto aparece nesta missa (só para momentos personalizados); NULL = segue o padrão da categoria.';
