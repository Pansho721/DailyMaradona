-- Answers table
-- One row per user per question. is_correct is computed server-side to prevent cheating.

create table public.answers (
  id              uuid primary key default gen_random_uuid(),
  user_id         uuid not null references auth.users (id) on delete cascade,
  question_id     uuid not null references public.questions (id) on delete cascade,
  selected_option text not null,
  is_correct      boolean generated always as (
    selected_option = (
      select correct_option from public.questions where id = question_id
    )
  ) stored,
  answered_at     timestamptz not null default now(),
  unique (user_id, question_id)
);

alter table public.answers enable row level security;

-- Users can only insert their own answer (one per question enforced by unique constraint)
create policy "Insert own answer"
  on public.answers
  for insert
  with check (auth.uid() = user_id);

-- Users can only read their own answers
create policy "Read own answers"
  on public.answers
  for select
  using (auth.uid() = user_id);
