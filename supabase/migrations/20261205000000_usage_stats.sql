-- Anonymous usage statistics (opt-out in the app: Settings → Privacy).
--
-- The app sends, at most once per day: a random install id (not linked to
-- any profile or account), platform, app version, language and the
-- device's country code. No name, email, hydration data or IP address is
-- stored.
--
-- Clients can only call the two functions below. Nobody can read these
-- tables through the API; the owner reads the `analytics` views from the
-- Supabase dashboard (SQL editor / Table editor).

create table public.app_installs (
  install_id     uuid primary key,
  platform       text not null check (platform in ('android', 'ios', 'other')),
  app_version    text not null check (char_length(app_version) between 1 and 32),
  locale         text check (char_length(locale) <= 16),
  country        text check (country ~ '^[A-Z]{2}$'),
  first_seen_at  timestamptz not null default now(),
  last_seen_at   timestamptz not null default now()
);
create index app_installs_last_seen_idx on public.app_installs (last_seen_at);

-- One row per install per active (UTC) day → daily / monthly active users.
create table public.app_install_days (
  install_id  uuid not null references public.app_installs (install_id) on delete cascade,
  day         date not null,
  primary key (install_id, day)
);
create index app_install_days_day_idx on public.app_install_days (day);

alter table public.app_installs enable row level security;
alter table public.app_installs force row level security;
alter table public.app_install_days enable row level security;
alter table public.app_install_days force row level security;
-- No policies: API roles get no direct access at all.
revoke all on public.app_installs, public.app_install_days from anon, authenticated;

-- Records today's ping. Idempotent: calling it twice a day changes nothing
-- except last_seen_at.
create or replace function public.record_install_ping(
  p_install_id   uuid,
  p_platform     text,
  p_app_version  text,
  p_locale       text default null,
  p_country      text default null
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.app_installs (install_id, platform, app_version, locale, country)
  values (p_install_id, p_platform, p_app_version, p_locale, upper(p_country))
  on conflict (install_id) do update
    set platform     = excluded.platform,
        app_version  = excluded.app_version,
        locale       = excluded.locale,
        country      = excluded.country,
        last_seen_at = now();

  insert into public.app_install_days (install_id, day)
  values (p_install_id, (now() at time zone 'utc')::date)
  on conflict do nothing;
end;
$$;

-- Called when the user turns usage stats off: removes everything for that
-- install id.
create or replace function public.forget_install(p_install_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.app_installs where install_id = p_install_id;
$$;

revoke all on function public.record_install_ping(uuid, text, text, text, text) from public;
revoke all on function public.forget_install(uuid) from public;
grant execute on function public.record_install_ping(uuid, text, text, text, text) to anon, authenticated;
grant execute on function public.forget_install(uuid) to anon, authenticated;

-- ------------------------------------------------- owner dashboards
-- The `analytics` schema is not exposed by the Supabase API; open these in
-- the dashboard's SQL editor, e.g.  select * from analytics.overview;

create schema if not exists analytics;
revoke all on schema analytics from anon, authenticated;

create or replace view analytics.overview as
select
  (select count(*) from public.app_installs)                                   as total_installs,
  (select count(*) from public.app_install_days
     where day = (now() at time zone 'utc')::date)                             as active_today,
  (select count(distinct install_id) from public.app_install_days
     where day > (now() at time zone 'utc')::date - 7)                         as active_7_days,
  (select count(distinct install_id) from public.app_install_days
     where day > (now() at time zone 'utc')::date - 30)                        as active_30_days,
  (select count(*) from public.app_installs
     where first_seen_at > now() - interval '7 days')                          as new_7_days,
  (select count(*) from public.profiles)                                       as signed_up_users;

create or replace view analytics.daily_active as
select day, count(*) as active_installs
from public.app_install_days
group by day
order by day desc;

create or replace view analytics.daily_new as
select (first_seen_at at time zone 'utc')::date as day, count(*) as new_installs
from public.app_installs
group by 1
order by 1 desc;

create or replace view analytics.by_version as
select app_version, platform, count(*) as installs,
       count(*) filter (where last_seen_at > now() - interval '30 days') as active_30_days
from public.app_installs
group by app_version, platform
order by installs desc;

create or replace view analytics.by_country as
select coalesce(country, '??') as country, count(*) as installs
from public.app_installs
group by 1
order by installs desc;
