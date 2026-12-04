-- HydraTrack initial schema.
-- Every table is owned by an auth user and protected by Row Level Security:
-- a user can only read and write their own rows. The mobile app uses only
-- the publishable (anon) key; the service-role key is never shipped.

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------- helpers

-- Keeps updated_at monotonic and rejects stale writes (last-write-wins):
-- an update carrying an older updated_at than the stored row is ignored.
create or replace function public.reject_stale_update()
returns trigger
language plpgsql
as $$
begin
  if new.updated_at is null then
    new.updated_at := now();
  end if;
  if old.updated_at is not null and new.updated_at < old.updated_at then
    return old;
  end if;
  return new;
end;
$$;

-- ---------------------------------------------------------------- profiles

create table public.profiles (
  id                    uuid primary key references auth.users (id) on delete cascade,
  display_name          text check (char_length(display_name) <= 100),
  age                   smallint check (age between 1 and 120),
  weight_kg             numeric(5, 1) check (weight_kg between 1 and 500),
  country               text check (char_length(country) <= 80),
  time_zone             text check (char_length(time_zone) <= 64),
  onboarding_completed  boolean not null default false,
  created_at            timestamptz not null default now(),
  updated_at            timestamptz not null default now()
);

-- -------------------------------------------------------- hydration_settings

create table public.hydration_settings (
  id                  uuid primary key default gen_random_uuid(),
  user_id             uuid not null references public.profiles (id) on delete cascade,
  daily_target_ml     integer not null check (daily_target_ml between 250 and 10000),
  target_source       text not null default 'manual'
                      check (target_source in ('manual', 'doctor', 'default')),
  doctor_note         text check (char_length(doctor_note) <= 200),
  reminder_amount_ml  integer not null default 250 check (reminder_amount_ml between 10 and 3000),
  created_at          timestamptz not null default now(),
  updated_at          timestamptz not null default now(),
  constraint hydration_settings_user_unique unique (user_id)
);

-- -------------------------------------------------------- reminder_schedules

create table public.reminder_schedules (
  id                       uuid primary key default gen_random_uuid(),
  user_id                  uuid not null references public.profiles (id) on delete cascade,
  enabled                  boolean not null default true,
  start_minute             smallint not null default 480  check (start_minute between 0 and 1439),
  end_minute               smallint not null default 1320 check (end_minute between 0 and 1439),
  interval_minutes         smallint not null default 60   check (interval_minutes between 5 and 720),
  repeat_until_done        boolean not null default true,
  repeat_interval_minutes  smallint not null default 10   check (repeat_interval_minutes between 1 and 240),
  max_repeat_count         smallint not null default 3    check (max_repeat_count between 0 and 10),
  snooze_minutes           smallint not null default 10   check (snooze_minutes between 1 and 240),
  quiet_enabled            boolean not null default false,
  quiet_start_minute       smallint not null default 780  check (quiet_start_minute between 0 and 1439),
  quiet_end_minute         smallint not null default 840  check (quiet_end_minute between 0 and 1439),
  weekend_mode             text not null default 'same' check (weekend_mode in ('same', 'custom', 'off')),
  weekend_start_minute     smallint not null default 540  check (weekend_start_minute between 0 and 1439),
  weekend_end_minute       smallint not null default 1320 check (weekend_end_minute between 0 and 1439),
  weekend_days             text not null default '6,7' check (weekend_days ~ '^([1-7](,[1-7])*)?$'),
  created_at               timestamptz not null default now(),
  updated_at               timestamptz not null default now(),
  constraint reminder_schedules_user_unique unique (user_id)
);

-- --------------------------------------------------------- user_preferences

create table public.user_preferences (
  id           uuid primary key default gen_random_uuid(),
  user_id      uuid not null references public.profiles (id) on delete cascade,
  theme_mode   text not null default 'system' check (theme_mode in ('system', 'light', 'dark')),
  locale_code  text not null default 'system' check (char_length(locale_code) <= 10),
  use_24h      boolean not null default false,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  constraint user_preferences_user_unique unique (user_id)
);

-- --------------------------------------------------------------- containers

create table public.containers (
  id          uuid primary key,               -- client generated
  user_id     uuid not null references public.profiles (id) on delete cascade,
  name        text not null check (char_length(name) between 1 and 60),
  kind        text not null default 'glass' check (kind in ('glass', 'bottle', 'cup')),
  volume_ml   integer not null check (volume_ml between 10 and 5000),
  sort_order  integer not null default 0,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  deleted_at  timestamptz
);
create index containers_user_idx on public.containers (user_id, updated_at);

-- --------------------------------------------------------------- water_logs

create table public.water_logs (
  id                 uuid primary key,        -- client generated → idempotent upserts
  user_id            uuid not null references public.profiles (id) on delete cascade,
  amount_ml          integer not null check (amount_ml between 1 and 5000),
  logged_at          timestamptz not null,
  local_date         date not null,
  source             text not null default 'quick'
                     check (source in ('quick', 'custom', 'container', 'reminder', 'historical')),
  container_id       uuid,
  reminder_event_id  uuid,
  note               text check (char_length(note) <= 200),
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now(),
  deleted_at         timestamptz
);
create index water_logs_user_day_idx on public.water_logs (user_id, local_date);
create index water_logs_user_updated_idx on public.water_logs (user_id, updated_at);
-- One reminder can never produce two water entries.
create unique index water_logs_reminder_unique
  on public.water_logs (user_id, reminder_event_id) where reminder_event_id is not null;

-- ---------------------------------------------------------- reminder_events

create table public.reminder_events (
  id             uuid primary key default gen_random_uuid(),
  user_id        uuid not null references public.profiles (id) on delete cascade,
  local_date     date not null,
  slot_minute    smallint not null check (slot_minute between 0 and 1439),
  scheduled_at   timestamptz not null,
  status         text not null default 'pending'
                 check (status in ('pending', 'snoozed', 'done', 'skipped', 'missed', 'goal_reached')),
  acted_at       timestamptz,
  snooze_count   smallint not null default 0 check (snooze_count >= 0),
  snoozed_until  timestamptz,
  water_log_id   uuid,
  amount_ml      integer check (amount_ml between 1 and 5000),
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now(),
  -- One event per reminder slot: prevents duplicate reminder events.
  constraint reminder_events_slot_unique unique (user_id, local_date, slot_minute)
);
create index reminder_events_user_updated_idx on public.reminder_events (user_id, updated_at);

-- ---------------------------------------------------------- daily_summaries

create table public.daily_summaries (
  id                 uuid primary key default gen_random_uuid(),
  user_id            uuid not null references public.profiles (id) on delete cascade,
  local_date         date not null,
  total_ml           integer not null default 0 check (total_ml >= 0),
  target_ml          integer not null check (target_ml between 250 and 10000),
  entry_count        integer not null default 0,
  reminders_done     integer not null default 0,
  reminders_skipped  integer not null default 0,
  reminders_missed   integer not null default 0,
  goal_met           boolean not null default false,
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now(),
  constraint daily_summaries_day_unique unique (user_id, local_date)
);
create index daily_summaries_user_updated_idx on public.daily_summaries (user_id, updated_at);

-- ------------------------------------------------------------- user_devices

create table public.user_devices (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid not null references public.profiles (id) on delete cascade,
  device_id     uuid not null,             -- per-installation id
  platform      text not null check (char_length(platform) <= 20),
  time_zone     text check (char_length(time_zone) <= 64),
  last_seen_at  timestamptz not null default now(),
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now(),
  constraint user_devices_unique unique (user_id, device_id)
);

-- ------------------------------------------------------- triggers + policies

do $$
declare
  t text;
begin
  foreach t in array array[
    'profiles', 'hydration_settings', 'reminder_schedules', 'user_preferences',
    'containers', 'water_logs', 'reminder_events', 'daily_summaries', 'user_devices'
  ] loop
    execute format(
      'create trigger %1$s_stale_guard before update on public.%1$I
         for each row execute function public.reject_stale_update()', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('alter table public.%I force row level security', t);
  end loop;
end $$;

-- profiles: the row id IS the auth user id.
create policy "own profile: select" on public.profiles
  for select to authenticated using (id = (select auth.uid()));
create policy "own profile: insert" on public.profiles
  for insert to authenticated with check (id = (select auth.uid()));
create policy "own profile: update" on public.profiles
  for update to authenticated using (id = (select auth.uid()))
  with check (id = (select auth.uid()));
create policy "own profile: delete" on public.profiles
  for delete to authenticated using (id = (select auth.uid()));

do $$
declare
  t text;
begin
  foreach t in array array[
    'hydration_settings', 'reminder_schedules', 'user_preferences', 'containers',
    'water_logs', 'reminder_events', 'daily_summaries', 'user_devices'
  ] loop
    execute format(
      'create policy "own rows: select" on public.%I for select to authenticated
         using (user_id = (select auth.uid()))', t);
    execute format(
      'create policy "own rows: insert" on public.%I for insert to authenticated
         with check (user_id = (select auth.uid()))', t);
    execute format(
      'create policy "own rows: update" on public.%I for update to authenticated
         using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()))', t);
    execute format(
      'create policy "own rows: delete" on public.%I for delete to authenticated
         using (user_id = (select auth.uid()))', t);
  end loop;
end $$;

-- Anonymous (signed-out) clients get nothing.
revoke all on all tables in schema public from anon;

-- --------------------------------------------------------- account deletion

-- Lets a signed-in user delete their own auth account. All their data is
-- removed through ON DELETE CASCADE. Runs with definer rights so no
-- service-role key is needed on the device; it can only ever delete the
-- caller (auth.uid()).
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'not authenticated' using errcode = '28000';
  end if;
  delete from auth.users where id = uid;
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
