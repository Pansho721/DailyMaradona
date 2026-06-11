-- Answers table
-- One row per user per question. is_correct is computed server-side via trigger to prevent cheating.

create table public.answers (
  id              uuid primary key default gen_random_uuid(),
  user_id         uuid not null references auth.users (id) on delete cascade,
  question_id     uuid not null references public.questions (id) on delete cascade,
  selected_option text not null,
  is_correct      boolean not null default false,
  answered_at     timestamptz not null default now(),
  unique (user_id, question_id)
);

-- Trigger function: fills is_correct on insert, ignoring any client-supplied value
create or replace function public.set_answer_is_correct()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  new.is_correct := new.selected_option = (
    select correct_option from public.questions where id = new.question_id
  );
  return new;
end;
$$;

create trigger trg_set_answer_is_correct
  before insert on public.answers
  for each row execute function public.set_answer_is_correct();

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

grant select, insert on public.answers to authenticated;
