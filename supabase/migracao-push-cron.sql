-- Agendamentos dos lembretes push (Edge Function `lembrete-missa`).
-- Rodar no SQL Editor DEPOIS de publicar a função e de criar o segredo
-- `CRON_SECRET` nos segredos da função. Troque __CRON_SECRET__ abaixo
-- pelo MESMO valor do segredo (não mostre esse valor no chat).
-- Horários: o pg_cron roda em UTC; 18h em São Paulo (-03) = 21h UTC.
-- Se `create extension` falhar, ative pg_cron e pg_net em
-- Database → Extensions no painel do Supabase e rode só os schedules.

create extension if not exists pg_cron;
create extension if not exists pg_net;

select cron.schedule(
  'lembrete-missa-vespera',
  '0 21 * * *',
  $$
  select net.http_post(
    url := 'https://dserlvoczufaiiapixst.supabase.co/functions/v1/lembrete-missa?tipo=vespera',
    headers := '{"Content-Type": "application/json", "x-cron-secret": "__CRON_SECRET__"}'::jsonb,
    body := '{}'::jsonb
  );
  $$
);

select cron.schedule(
  'lembrete-missa-antes',
  '0 * * * *',
  $$
  select net.http_post(
    url := 'https://dserlvoczufaiiapixst.supabase.co/functions/v1/lembrete-missa?tipo=antes',
    headers := '{"Content-Type": "application/json", "x-cron-secret": "__CRON_SECRET__"}'::jsonb,
    body := '{}'::jsonb
  );
  $$
);
