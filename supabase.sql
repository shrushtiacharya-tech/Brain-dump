-- brain dump. — run this once in Supabase SQL Editor
create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  alias text not null check (char_length(alias) between 1 and 40),
  mood text not null check (mood in ('overthinking','advice pls','random lore','rant','confession','small win')),
  body text not null check (char_length(body) between 1 and 500),
  feels int not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  alias text not null check (char_length(alias) between 1 and 40),
  body text not null check (char_length(body) between 1 and 300),
  created_at timestamptz not null default now()
);
alter table public.posts enable row level security;
alter table public.comments enable row level security;

-- anyone can read posts that are less than 12 hours old
create policy "read fresh posts" on public.posts for select
  using (created_at > now() - interval '12 hours');
-- anyone can post (no login)
create policy "anyone can post" on public.posts for insert with check (true);
create policy "read comments" on public.comments for select using (true);
create policy "anyone can comment" on public.comments for insert with check (true);
-- "i feel you" counter updates
create policy "feel counter" on public.posts for update using (true) with check (true);

-- optional: physically delete expired posts every hour (needs pg_cron extension enabled)
-- select cron.schedule('purge-old-posts','0 * * * *',
--   $$delete from public.posts where created_at < now() - interval '12 hours'$$);
