-- Link end-of-workout feedback to its day and save completion atomically.
alter table public.trainee_feedbacks
  add column if not exists day_id uuid references public.days(id) on delete set null,
  add column if not exists feeling smallint,
  add column if not exists feedback_type text not null default 'manual';

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'trainee_feedbacks_feeling_valid'
      and conrelid = 'public.trainee_feedbacks'::regclass
  ) then
    alter table public.trainee_feedbacks
      add constraint trainee_feedbacks_feeling_valid
      check (feeling is null or feeling between 1 and 5);
  end if;
  if not exists (
    select 1 from pg_constraint
    where conname = 'trainee_feedbacks_type_valid'
      and conrelid = 'public.trainee_feedbacks'::regclass
  ) then
    alter table public.trainee_feedbacks
      add constraint trainee_feedbacks_type_valid
      check (feedback_type in ('manual', 'workout_completion'));
  end if;
end $$;

create unique index if not exists trainee_feedbacks_day_unique
  on public.trainee_feedbacks(day_id)
  where day_id is not null;

create index if not exists trainee_feedbacks_day_lookup
  on public.trainee_feedbacks(day_id, created_at desc);

create or replace function public.save_workout_day_completion(
  p_day_id uuid,
  p_completed boolean,
  p_feeling smallint default null,
  p_feedback_message text default null,
  p_mark_all_exercises boolean default false
) returns uuid
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  v_user_id uuid := auth.uid();
  v_trainee_id uuid;
  v_feedback_id uuid;
begin
  if v_user_id is null then
    raise exception 'Authentication required' using errcode = '42501';
  end if;

  select wp.trainee_id
    into v_trainee_id
  from public.workout_plan_days wpd
  join public.workout_plans wp on wp.id = wpd.plan_id
  where wpd.day_id = p_day_id
    and wp.trainee_id = v_user_id
  limit 1
  for update of wp;

  if v_trainee_id is null then
    raise exception 'Workout day not found or access denied' using errcode = '42501';
  end if;

  if p_completed and (
    p_feeling is null or p_feeling not between 1 and 5
    or nullif(btrim(coalesce(p_feedback_message, '')), '') is null
    or length(p_feedback_message) > 2000
  ) then
    raise exception 'A valid workout feeling and feedback message are required'
      using errcode = '22023';
  end if;

  if p_completed and p_mark_all_exercises then
    update public.day_exercises
      set completed = true
      where day_id = p_day_id and completed is distinct from true;
  end if;

  update public.days
    set completed = p_completed,
        completed_at = case when p_completed then now() else null end
    where id = p_day_id;

  if not found then
    raise exception 'Workout day not found' using errcode = 'P0002';
  end if;

  if not p_completed then
    return null;
  end if;

  insert into public.trainee_feedbacks (
    trainee_id,
    day_id,
    feeling,
    feedback_type,
    message
  ) values (
    v_user_id,
    p_day_id,
    p_feeling,
    'workout_completion',
    btrim(p_feedback_message)
  )
  on conflict (day_id) where day_id is not null
  do update set
    feeling = excluded.feeling,
    message = excluded.message,
    feedback_type = 'workout_completion',
    read_at = case
      when public.trainee_feedbacks.feeling is distinct from excluded.feeling
        or public.trainee_feedbacks.message is distinct from excluded.message
      then null
      else public.trainee_feedbacks.read_at
    end
  returning id into v_feedback_id;

  return v_feedback_id;
end $$;

revoke all on function public.save_workout_day_completion(
  uuid, boolean, smallint, text, boolean
) from public, anon;
grant execute on function public.save_workout_day_completion(
  uuid, boolean, smallint, text, boolean
) to authenticated;

-- Realtime lets trainer and trainee feedback lists refresh immediately.
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'trainee_feedbacks'
  ) then
    alter publication supabase_realtime add table public.trainee_feedbacks;
  end if;
end $$;
