-- Migração 09/12/2026: YouTube + fonte da cifra em musicas (idempotente).
alter table public.musicas add column if not exists youtube_url text;
alter table public.musicas add column if not exists fonte text;
alter table public.musicas add column if not exists fonte_url text;
