-- Falha encontrada na auditoria de segurança (09/12/2026): a tabela
-- push_subscriptions tinha políticas de insert/select/delete, mas NÃO de
-- update. O app grava a inscrição com upsert por endpoint (js/push.js):
-- ao ativar os lembretes pela segunda vez no mesmo aparelho, o upsert
-- caía no caminho de update e o banco negava (RLS 42501). Sem esta
-- política, reativar os lembretes no mesmo aparelho falhava.
-- Idempotente: pode rodar de novo sem erro.

drop policy if exists "push_subscriptions_update_proprio" on public.push_subscriptions;
create policy "push_subscriptions_update_proprio" on public.push_subscriptions
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
