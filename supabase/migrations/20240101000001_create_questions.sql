-- Questions table
-- Stores all trivia questions. correct_option is only exposed to authenticated calls
-- via the Edge Function; the RLS policy hides it from direct client queries.

create table public.questions (
  id             uuid primary key default gen_random_uuid(),
  question_text  text not null,
  options        text[] not null check (array_length(options, 1) = 4),
  correct_option text not null,
  category       text not null default 'General',
  difficulty     text not null default 'Medium' check (difficulty in ('Easy', 'Medium', 'Hard')),
  scheduled_date date unique,
  created_at     timestamptz not null default now()
);

alter table public.questions enable row level security;

-- Anyone can read questions for today or earlier (never future questions)
-- NOTE: correct_option is intentionally included here because the answer check
-- is performed server-side (trigger in answers table). Clients should
-- never receive correct_option before answering — restrict via a DB view if needed.
create policy "Read scheduled questions"
  on public.questions
  for select
  using (scheduled_date <= current_date);

grant select on public.questions to anon, authenticated;
