-- Explicit Data API privileges.
--
-- Newer Supabase projects no longer grant table privileges to the API roles
-- automatically, so signed-in users must be granted access explicitly.
-- Row Level Security (see the init migration) still limits every row to its
-- owner; these grants only let the policies apply. The anon (signed-out)
-- role gets nothing.

grant usage on schema public to authenticated;

grant select, insert, update, delete on table
  public.profiles,
  public.hydration_settings,
  public.reminder_schedules,
  public.user_preferences,
  public.containers,
  public.water_logs,
  public.reminder_events,
  public.daily_summaries,
  public.user_devices
to authenticated;

-- Usage-stat tables stay closed to both API roles (RPC access only).
revoke all on public.app_installs, public.app_install_days from anon, authenticated;
