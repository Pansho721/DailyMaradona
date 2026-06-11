-- Profiles table (display name per user)
create table public.profiles (
  user_id      uuid primary key references auth.users (id) on delete cascade,
  display_name text,
  updated_at   timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "Profiles are publicly readable"
  on public.profiles for select using (true);

create policy "Users update their own profile"
  on public.profiles for update using (auth.uid() = user_id);

grant select on public.profiles to anon, authenticated;

-- Auto-create a profile row on new user signup
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (user_id, display_name)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1))
  );
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Leaderboard view (publicly readable — no sensitive data exposed)
-- No security_invoker: runs as view owner, bypasses RLS to aggregate all answers
create view public.leaderboard as
select
  a.user_id,
  coalesce(p.display_name, 'Anónimo')                               as display_name,
  count(*) filter (where a.is_correct)                              as correct_answers,
  count(*)                                                          as total_answers,
  round(
    count(*) filter (where a.is_correct)::numeric
    / nullif(count(*), 0) * 100
  )                                                                 as accuracy_pct
from public.answers a
left join public.profiles p on p.user_id = a.user_id
group by a.user_id, p.display_name;

grant select on public.leaderboard to anon, authenticated;
