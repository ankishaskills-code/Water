# Water Reminder – Smart Water Tracker

Developed by **Ankisha Computers**.

(Formerly HydraTrack; the code, package ID `com.hydratrack.hydratrack` and repository keep the old name so updates install over earlier versions.)

*Drink Water. Build Habits. Stay Consistent.*

HydraTrack is an offline-first water tracker for Android and iOS, built with Flutter. Its core feature is **Reminder Until Done**: a reminder stays open until you answer it with **Done** (or put it off with **Snooze**). There is no Skip. On Android it behaves like an alarm clock: alarm tone repeating until answered, full screen over the lock screen, and it cannot be swiped away.

- Works fully offline and without an account (guest mode).
- Optional Supabase cloud backup and multi-device sync.
- English and Hindi. Light, dark and system themes.
- No paid APIs, no ads, no tracking SDKs.

> HydraTrack is not a medical device and does not give medical advice. If a doctor has prescribed a daily intake, enter it as a *doctor-prescribed* target: the app never overrides it.

---

## 1. Features

| Area | What it does |
|---|---|
| Onboarding | Optional name, age, weight, country, time zone, daily target (manual or doctor-prescribed), wake/sleep times, reminder interval, snooze, quiet hours. Every field can be skipped. |
| Guest mode | Everything works locally. Signing in later uploads guest data without creating duplicates. |
| Dashboard | Progress ring, remaining amount, open-reminder card (Done / Snooze), next reminder, quick add (100/150/200/250/300/500/custom), your glasses and bottles, undo last, and today's history (swipe to delete). |
| Water log | Add, edit and delete entries; past-day entries; notes. Amounts are stored in ml. A double tap within 5 s is caught as a duplicate. |
| Reminders | Alarm sound (Android: pick any alarm, ringtone or notification tone), active window, interval, repeat-until-done (repeat interval and max repeats), snooze length, quiet hours, weekend mode (same / custom hours / off), plus history with statuses. |
| Analytics | Daily, weekly, monthly and yearly reports: totals, average, completion rate, best day, goal days, streak. A hydration calendar. All built from your real records only. |
| Containers | Manage your own glasses, bottles and cups. |
| Data | CSV export (water logs, daily summaries, reminder history), privacy policy, terms, and account and data deletion. |
| Usage stats | Optional anonymous daily ping (random ID, version, language, country) so you can see how many people use the app. Users can switch it off; switching off deletes their record. |
| Updates (Android) | The app checks this repo's GitHub Releases about twice a day and shows an "Update available" banner with a Download button. Settings also has "Check for updates". |

## 2. How "Reminder Until Done" works

```
slot 08:00 ─► notification ─(no answer)─► repeat +10 min ─► repeat +20 ─► … (max N, never past the next slot)
                 │
                 ├─ Done   → logs your reminder amount (once, even if tapped twice) → slot closed
                 ├─ Snooze → new alert after the snooze time → slot stays open
                 └─ (no Skip; on Android the alarm cannot be swiped away)
```

| Rule | How it is enforced |
|---|---|
| **No duplicates** | Each reminder slot has a deterministic event ID (UUIDv5 of profile, day and slot) and a unique `(profile, day, slot)` constraint locally and in Postgres. Notification IDs are deterministic too. Scheduling diffs the desired plan against the OS's pending list, so re-running it changes nothing. A reminder can produce at most one water entry (unique `reminder_event_id`). |
| **Quiet hours / window** | Slots and repeats never land in quiet hours or outside the active window. |
| **Goal reached** | Once today's total reaches the target, open reminders close as `goal_reached` and today's remaining alerts are cancelled. |
| **Missed** | When the next slot starts, or the day ends, an unanswered reminder becomes `missed`. The next slot replaces it, and you are never asked to "catch up" missed amounts. |
| **Midnight** | The day key is the local date. A new day starts at local midnight, and history and past targets are kept. Changing the target never rewrites past days. |
| **Time zone change** | Reminders are re-planned in the new zone when the app resumes. |
| **iOS 64-notification limit** | A rolling plan of at most 60 notifications over 2 days, refreshed whenever the app opens or an action runs. |
| **Android** | A ringer service loops the alarm tone until the reminder is answered (`packages/hydra_ringer`); the notification carries Done / Snooze. Exact alarms when permitted, inexact otherwise (then the notification sound alerts instead). Restored after reboot or app update. Superseded repeats auto-expire (`timeoutAfter`). |

The logic lives in `lib/services/reminder/`: `reminder_planner.dart` is pure, and `reminder_engine.dart` holds the state and OS sync. Both are covered by unit tests.

### Permission setup (shown in-app under *Reminders → Set up reminders*)

| Platform | What the user needs to do |
|---|---|
| Android 13+ | Allow notifications. |
| Android 12+ | Allow *Alarms & reminders* (exact alarms), or reminders may arrive a few minutes late. |
| Android battery | Set battery usage to *Unrestricted*. On Xiaomi, Oppo, Vivo, Huawei, Samsung and similar brands, also allow auto-start and keep the app out of "sleeping apps". The guide points to dontkillmyapp.com for model-specific steps. |
| iOS | Allow notifications. Turn on *Time Sensitive* to break through Focus (see §6). |

## 3. Project structure

```
lib/
  core/          config (env), theme, clock, date/time utils
  database/      Drift tables, database, outbox (sync queue)
  features/      one folder per feature: data / application / presentation
    onboarding, home, water_log, reminders, analytics, containers,
    profile, settings, auth, splash
  services/
    reminder/    planner, engine, models, notification texts
    sync/        Supabase remote store, sync service (push/pull, LWW)
    export/      CSV export
    app_coordinator.dart   lifecycle, connectivity, auth → sync
  notifications/ flutter_local_notifications gateway, action dispatcher, router
  routing/       GoRouter
  shared/        Riverpod providers, common widgets
  l10n/          ARB files (generated from tool/gen_arb.py)
supabase/
  migrations/    SQL schema + RLS
  tests/         SQL checks for schema / RLS (run on plain Postgres)
test/            unit + widget tests
tool/            gen_arb.py (translations), gen_branding.py (icons)
```

## 4. Requirements

- Flutter **3.50+** (Dart 3.14+).
- Android: Android Studio or the command-line SDK with **platform 37** and build-tools; JDK 17. Min SDK 23.
- iOS: Xcode 26+ on macOS, CocoaPods. Deployment target iOS 15.
- Optional: a Supabase project (free tier is enough).

## 5. Install and run

```bash
git clone https://github.com/ankishaskills-code/Water.git
```

```bash
cd Water
```

```bash
flutter pub get
```

```bash
dart run build_runner build --delete-conflicting-outputs
```

```bash
flutter run
```

Without any configuration the app runs in **local-only mode**: no account screen, and everything is stored on the device.

### Enable cloud sync (optional)

1. Copy the template and fill in your project's values (Supabase Dashboard → Project Settings → API):

   ```bash
   cp env.example.json env.json
   ```

   | Key | Value |
   |---|---|
   | `SUPABASE_URL` | `https://<ref>.supabase.co` |
   | `SUPABASE_PUBLISHABLE_KEY` | the **publishable / anon** key. **Never** the service-role key. |
   | `PRIVACY_POLICY_URL` | optional: your hosted privacy policy |
   | `SUPPORT_EMAIL` | optional: shown in the legal and delete screens |

   `env.json` is git-ignored.

2. Apply the database schema, using either the Supabase CLI or the SQL editor:

   ```bash
   supabase link --project-ref <ref>
   ```

   ```bash
   supabase db push
   ```

   Or paste each file in `supabase/migrations/` into **SQL Editor → Run**, in name order: `20261203000000_init_hydratrack.sql`, then `20261205000000_usage_stats.sql`, then `20261206000000_api_grants.sql`.

3. Auth: enable **Email** provider (Authentication → Providers). If you keep "Confirm email" on, users must verify before first sign-in.

4. Run with the config:

   ```bash
   flutter run --dart-define-from-file=env.json
   ```

### Tests

```bash
flutter test
```

```bash
flutter analyze
```

Database and RLS checks on a local PostgreSQL 15+ (no Supabase needed; run with a role that can create databases):

```bash
supabase/tests/run_local.sh
```

### Regenerating code and assets

| What | Command |
|---|---|
| Drift | `dart run build_runner build --delete-conflicting-outputs` |
| Translations | edit `tool/gen_arb.py`, then `python3 tool/gen_arb.py`. This writes the ARB files and runs `flutter gen-l10n`. |
| Icons and splash | `python3 tool/gen_branding.py`, then `dart run flutter_launcher_icons`, then `dart run flutter_native_splash:create` |

## 6. Building for release

### Android

1. Create an upload keystore (keep it safe and out of git):

   ```bash
   keytool -genkey -v -keystore ~/hydratrack-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```

2. Create `android/key.properties` (git-ignored):

   ```properties
   storePassword=...
   keyPassword=...
   keyAlias=upload
   storeFile=/absolute/path/hydratrack-upload.jks
   ```

3. Build:

   ```bash
   flutter build appbundle --release --dart-define-from-file=env.json
   ```

   ```bash
   flutter build apk --release --dart-define-from-file=env.json
   ```

Without `key.properties` the release build is signed with the debug key. That is fine for local testing only.

The application ID is `com.hydratrack.hydratrack`. Change it in `android/app/build.gradle.kts` before the first Play upload if you want your own.

**Play Console declarations:**
- *Exact alarm*: the app's core function is user-set reminders, which qualifies for `SCHEDULE_EXACT_ALARM`.
- *Data safety*: see `DEVELOPMENT_STATUS.md` → Store checklist.

### iOS

1. Open `ios/Runner.xcworkspace` in Xcode and set your Team and Bundle Identifier.
2. Optional: add the **Time Sensitive Notifications** capability. Without it, reminders are delivered as normal notifications and Focus modes may hold them back.
3. Build:

   ```bash
   flutter build ipa --release --dart-define-from-file=env.json
   ```

## 7. Privacy and security

- Only data you enter is stored. Profile fields are optional.
- Local data is stored in SQLite on the device. Cloud data is protected by Postgres **Row Level Security**: each user can read and write only their own rows. RLS is forced, and the anon role has no table access.
- The app ships only the publishable key. Account deletion uses a `SECURITY DEFINER` function, `delete_my_account()`, which can delete only the caller, so no service-role key is ever needed on the device.
- Auth session tokens are stored in the platform keystore (flutter_secure_storage).
- No ads, no analytics SDKs, no third-party tracking. Hydration data is never sold.
- Optional anonymous usage stats (see §8). No name, email, hydration data or IP address is stored. Users can opt out in onboarding or in Settings → Privacy & data.

## 8. How many people use the app (usage stats)

This needs cloud sync to be configured (§5). In Supabase, open **SQL Editor** and run:

```sql
select * from analytics.overview;
```

It returns total installs, active today, active in the last 7 and 30 days, new installs in the last 7 days, and signed-up users.

| View | Shows |
|---|---|
| `analytics.daily_active` | Active installs per day |
| `analytics.daily_new` | New installs per day |
| `analytics.by_version` | Installs per app version, including how many are still active |
| `analytics.by_country` | Installs per country (from the phone's language settings) |

Signed-up accounts are also listed under **Authentication → Users**. These views are not reachable through the app's API key; only you can see them from the dashboard.

## 9. Publishing an update (APK via GitHub Releases)

1. Bump `version:` in `pubspec.yaml`, e.g. `1.1.0+2` → `1.2.0+3`. The number after `+` must always increase.
2. Build the APK:

   ```bash
   flutter build apk --release --dart-define-from-file=env.json
   ```

3. Create a GitHub Release with the tag `v1.2.0` (matching the version) and attach `build/app/outputs/flutter-apk/app-release.apk`. Write the changes in the release notes.
4. Within about 12 hours, apps on older versions show "Update available" and the Download button fetches the APK. Users install it over the old version, and their data is kept.

Notes:
- Drafts and pre-releases are ignored, so you can prepare a release without notifying anyone.
- Every update must be signed with the **same key** as the installed app, or Android refuses to install it over the old version. Keep `android/key.properties` and the keystore safe.

## 10. Status

See [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) for phase status, the test report, known limitations and the store release checklist.
