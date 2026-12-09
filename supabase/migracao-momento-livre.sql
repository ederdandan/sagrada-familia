-- Migração 09/12/2026: momentos personalizados em missa_itens (idempotente).
-- O CHECK antigo só aceitava os 12 momentos fixos e REJEITAVA os slugs
-- cadastrados pelo ministério (entrada-da-biblia, entrada-da-vela), então
-- adicionar música nesses momentos falhava no banco. Troca o CHECK por um
-- trigger que aceita os 12 fixos OU qualquer slug de momentos_personalizados.
alter table public.missa_itens drop constraint if exists missa_itens_momento_check;
create or replace function public.validar_momento() returns trigger
language plpgsql as $$
begin
  if new.momento in ('ambientacao', 'entrada', 'ato-penitencial', 'gloria', 'salmo',
    'aclamacao', 'oferendas', 'santo', 'cordeiro', 'comunhao', 'pos-comunhao', 'final') then
    return new;
  end if;
  if exists (select 1 from public.momentos_personalizados where slug = new.momento) then
    return new;
  end if;
  raise exception 'Momento desconhecido: %', new.momento;
end $$;
drop trigger if exists t_validar_momento on public.missa_itens;
create trigger t_validar_momento before insert or update on public.missa_itens
  for each row execute function public.validar_momento();
