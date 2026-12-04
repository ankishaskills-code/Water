-- Verifies the HydraTrack migration on plain PostgreSQL by emulating the
-- parts of Supabase it relies on (auth schema, auth.uid(), roles).
-- Run:  supabase/tests/run_local.sh   (needs a local postgres)
\set ON_ERROR_STOP on

-- ---- Supabase emulation (setup, not part of the app schema) ----
create role anon nologin;
create role authenticated nologin;
create schema auth;
create table auth.users (id uuid primary key, email text);
create function auth.uid() returns uuid language sql stable as
  $$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $$;
grant usage on schema auth to anon, authenticated;
grant execute on function auth.uid() to anon, authenticated;

-- Run twice: once like older Supabase projects (API roles get privileges
-- on new tables by default) and once like newer ones (no automatic grants).
-- The migrations must be correct either way; :default_grants picks the mode.
\if :default_grants
grant usage on schema public to anon, authenticated;
alter default privileges in schema public
  grant select, insert, update, delete on tables to anon, authenticated;
\endif

\i supabase/migrations/20261203000000_init_hydratrack.sql
\i supabase/migrations/20261205000000_usage_stats.sql
\i supabase/migrations/20261206000000_api_grants.sql

insert into auth.users values
  ('11111111-1111-1111-1111-111111111111', 'a@example.com'),
  ('22222222-2222-2222-2222-222222222222', 'b@example.com');

-- ---- as user A ----
set role authenticated;
set request.jwt.claim.sub = '11111111-1111-1111-1111-111111111111';

insert into public.profiles (id, display_name) values (auth.uid(), 'A');
insert into public.hydration_settings (user_id, daily_target_ml) values (auth.uid(), 2000);
insert into public.water_logs (id, user_id, amount_ml, logged_at, local_date, updated_at)
  values ('aaaaaaaa-0000-0000-0000-000000000001', auth.uid(), 250, now(), current_date,
          '2026-12-03 10:00:00+00');
insert into public.reminder_events (user_id, local_date, slot_minute, scheduled_at, status)
  values (auth.uid(), current_date, 480, now(), 'pending');

-- upsert on natural key: same slot → still one row
insert into public.reminder_events (user_id, local_date, slot_minute, scheduled_at, status)
  values (auth.uid(), current_date, 480, now(), 'done')
  on conflict (user_id, local_date, slot_minute) do update set status = excluded.status;
do $$ begin
  assert (select count(*) from public.reminder_events) = 1, 'duplicate reminder event';
  assert (select status from public.reminder_events) = 'done', 'upsert did not update';
end $$;

-- stale write is ignored (last-write-wins)
update public.water_logs set amount_ml = 999, updated_at = '2026-12-03 09:00:00+00'
  where id = 'aaaaaaaa-0000-0000-0000-000000000001';
do $$ begin
  assert (select amount_ml from public.water_logs) = 250, 'stale write applied';
end $$;
update public.water_logs set amount_ml = 300, updated_at = '2026-12-03 11:00:00+00'
  where id = 'aaaaaaaa-0000-0000-0000-000000000001';
do $$ begin
  assert (select amount_ml from public.water_logs) = 300, 'newer write rejected';
end $$;

-- constraint checks
do $$ begin
  begin
    insert into public.water_logs (id, user_id, amount_ml, logged_at, local_date)
      values (gen_random_uuid(), auth.uid(), 0, now(), current_date);
    raise exception 'amount check missing';
  exception when check_violation then null;
  end;
end $$;

-- ---- as user B: cannot see or touch A's rows ----
set request.jwt.claim.sub = '22222222-2222-2222-2222-222222222222';
do $$ begin
  assert (select count(*) from public.water_logs) = 0, 'B can read A logs';
  assert (select count(*) from public.profiles) = 0, 'B can read A profile';
end $$;
update public.water_logs set amount_ml = 1 where true;   -- affects 0 rows under RLS
do $$ begin
  begin
    insert into public.water_logs (id, user_id, amount_ml, logged_at, local_date)
      values (gen_random_uuid(), '11111111-1111-1111-1111-111111111111', 100, now(), current_date);
    raise exception 'B wrote a row owned by A';
  exception when insufficient_privilege then null;
  end;
end $$;

-- ---- anonymous: nothing ----
reset role;
set role anon;
do $$ begin
  begin
    perform count(*) from public.water_logs;
    raise exception 'anon can read';
  exception when insufficient_privilege then null;
  end;
end $$;

-- ---- account deletion: only the caller, cascades all data ----
reset role;
set role authenticated;
set request.jwt.claim.sub = '11111111-1111-1111-1111-111111111111';
select public.delete_my_account();
reset role;
do $$ begin
  assert (select count(*) from auth.users) = 1, 'wrong number of users deleted';
  assert (select count(*) from public.water_logs) = 0, 'cascade failed (logs)';
  assert (select count(*) from public.reminder_events) = 0, 'cascade failed (events)';
  assert (select count(*) from public.profiles) = 0, 'cascade failed (profile)';
end $$;

-- ---- anonymous usage stats ----
reset role;
set role anon;
select public.record_install_ping('33333333-3333-3333-3333-333333333333', 'android', '1.0.0', 'hi', 'in');
select public.record_install_ping('33333333-3333-3333-3333-333333333333', 'android', '1.0.1', 'hi', 'IN');
select public.record_install_ping('44444444-4444-4444-4444-444444444444', 'ios', '1.0.1', 'en', null);
do $$ begin
  begin
    perform count(*) from public.app_installs;
    raise exception 'anon can read installs';
  exception when insufficient_privilege then null;
  end;
  begin
    perform * from analytics.overview;
    raise exception 'anon can read analytics';
  exception when insufficient_privilege then null;
  end;
  begin
    perform public.record_install_ping(gen_random_uuid(), 'windows', '1', null, null);
    raise exception 'bad platform accepted';
  exception when check_violation then null;
  end;
end $$;
reset role;
set role authenticated;
do $$ begin
  begin
    perform count(*) from public.app_installs;
    raise exception 'authenticated can read installs';
  exception when insufficient_privilege then null;
  end;
end $$;
reset role;
do $$ begin
  assert (select total_installs from analytics.overview) = 2, 'install count';
  assert (select active_today from analytics.overview) = 2, 'active today';
  assert (select app_version from public.app_installs
          where install_id = '33333333-3333-3333-3333-333333333333') = '1.0.1', 'version update';
  assert (select country from public.app_installs
          where install_id = '33333333-3333-3333-3333-333333333333') = 'IN', 'country';
  assert (select count(*) from public.app_install_days) = 2, 'one day row per install';
end $$;
set role anon;
select public.forget_install('33333333-3333-3333-3333-333333333333');
reset role;
do $$ begin
  assert (select count(*) from public.app_installs) = 1, 'forget failed';
  assert (select count(*) from public.app_install_days) = 1, 'forget cascade failed';
end $$;

\echo 'ALL RLS / SCHEMA CHECKS PASSED'
