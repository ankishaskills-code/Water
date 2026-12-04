# Water Reminder (formerly HydraTrack) – Development Status

Last updated: 2026-12-04

Legend: ✅ implemented and verified by automated tests · 🟡 implemented, needs on-device verification · ⛔ blocked / not done

## Phase status

| Phase | Scope | Status |
|---|---|---|
| 1 | Project setup, feature structure, theme (light/dark/system), GoRouter, Drift schema | ✅ |
| 2 | Onboarding (all fields optional, doctor-prescribed target), guest mode | ✅ (widget smoke test) |
| 3 | Water logging: quick add, custom, containers, edit/delete, historical entries, notes, undo, duplicate protection | ✅ |
| 4 | Reminder engine: Reminder Until Done, repeats, snooze, quiet hours, weekend mode, goal stop, midnight, missed, time zone, iOS budget | ✅ logic · 🟡 real OS delivery |
| 5 | Notification actions (Done/Snooze, foreground and background), tap → reminder screen, permission guide | ✅ logic · 🟡 on device |
| 6 | Analytics (daily/weekly/monthly/yearly), hydration calendar, reminder history | ✅ |
| 7 | Supabase schema + RLS, offline sync queue, push/pull, last-write-wins conflicts, auth, account deletion | ✅ (fake remote + real Postgres) · 🟡 live Supabase project |
| 8 | Settings, profile, containers, CSV export, privacy/terms, English + Hindi | ✅ |
| 9 | Branding (icon, adaptive icon, splash, notification icon), native Android/iOS configuration | ✅ Android compiled · 🟡 iOS not compiled |
| 10 | Android release build | ✅ `app-release.apk` built (debug-signed, see below) |
| 11 | Anonymous usage stats (opt-out, forget on opt-out), owner analytics views, Android update notice from GitHub Releases, local DB schema v2 migration | ✅ logic, UI and SQL · 🟡 needs the owner's Supabase project and a first GitHub Release |
| 12 | Alarm-style reminders (Android): opening the alarm (full screen or tap) shows an alarm screen that loops the phone's alarm tone and vibrates until Done/Snooze (auto-stop after 10 min, like alarm clocks); a test alarm screen with Stop; scheduled as exact alarms that fire in Doze (`USE_EXACT_ALARM`; since 1.5.1 not as "alarm clocks", see 17); a "Test alarm" button and a count of alarms set on the phone in the setup guide; alarm tone on the alarm stream repeating until answered (FLAG_INSISTENT), vibration, full screen over the lock screen only while ringing, cannot be swiped away; Skip removed everywhere (old Skip buttons are ignored); old alerts re-created | ✅ logic and tests · 🟡 must be tried on a real phone |
| 17 | The owner found that opening the phone's "next alarm" opened Water Reminder: reminders were scheduled as alarm clocks, which take over the system's next-alarm display and hide the user's own alarm. Reminders and rings now use exact allow-while-idle alarms (still exact, still fire in Doze); every alert is re-created once on update. Version 1.5.1+10 | ✅ tests · 🟡 confirm on the owner's phone |
| 16 | **Animated alarm screen**: a dark full-screen alarm with a live clock, a pulsing glowing water drop with ripples, rising bubbles, a moving water wave and large glowing Done / Snooze buttons ("Drank a different amount?" opens the full form). The test alarm uses the same screen with Stop. Animations stop when the phone asks for reduced motion, and the layout fits small and landscape screens. The ringing notification is now high-importance and carries the reminder's full-screen intent, a second path to open the alarm over the lock screen. Version 1.5.0+9 | ✅ tests and screenshot (in the widget test renderer) · 🟡 lock-screen launch must be tried on the owner's phone |
| 15 | **Ringer service (Android)**: the owner reported (8:00 and 8:10 reminders) that the alarm rang briefly and then stopped by itself, with no Done / Snooze on the lock screen. Notification sounds can be cut short by the phone, so ringing now runs in a local plugin (`packages/hydra_ringer`): an alarm-clock alarm per reminder starts a foreground service (type `systemExempted`, falling back to `shortService`) that loops the chosen tone at alarm volume and vibrates for as long as that reminder's notification is showing, i.e. until Done / Snooze (in the notification, the ringing notification, which copies its buttons, or the app), goal reached, the next repeat, or a 30-minute safety limit. The reminder notification itself becomes silent so there is no double sound. Rings survive reboots and app updates. The alarm screen in the app uses the same service, so it keeps ringing if the screen goes off or the app goes to the background. The setup guide now also tells Xiaomi/Oppo/Vivo users to allow "Show on lock screen" and "pop-up windows", which those phones need before a full-screen alarm can open. Version 1.4.0+8 | ✅ compiles, unit tests · 🟡 **must be tried on the owner's phone** (no emulator here) |
| 14 | App renamed to **Water Reminder**, with "Developed by Ankisha Computers" on the splash screen, the welcome screen, the Settings footer and in the privacy policy and terms (home screen, iOS display name, splash, onboarding, all English/Hindi texts). Package ID unchanged so updates still install over 1.2.3. Version 1.3.0+7 | ✅ build |
| 13 | Alarm sound choice (Android): Reminders → Alarm sound opens the phone's tone picker (alarm, ringtone and notification tones, with preview); saved on the device only (local DB schema v3, never synced); each tone gets its own notification channel and all scheduled alarms are re-created with it; the alarm screen plays the chosen tone and falls back to the phone's alarm tone if it cannot be played. "Test the alarm" is now at the top of the setup guide (also linked from the Reminders screen), and the guide no longer hides behind a spinner or error if one phone check fails | ✅ logic and tests · ✅ owner confirmed on their phone (2026-12-04): the test alarm rings and the chosen tone is used |

## Test report

### Automated (run: `flutter test`)

69 tests, **all passing**. `flutter analyze`: **no issues**.

| Suite | Tests | Covers |
|---|---|---|
| `test/unit/reminder_planner_test.dart` | 16 | slot generation; repeats never overlap the next slot; repeat off; done/skipped/missed get no alerts; snooze (including past the next slot); quiet hours (including across midnight); weekend modes; 60-notification budget; deterministic, unique IDs; nothing in the past; validation |
| `test/unit/reminder_engine_test.dart` | 16 | idempotent sync (no duplicates); **dismissal ≠ done** (repeats continue); DONE logs once; default amount; **concurrent DONE from two isolates logs once**; SNOOZE; no Skip (an old Skip button is ignored and the reminder stays open); alerts from an older style are re-created; a new alarm tone, or switching to the ringer service, re-creates every alert once; unanswered → missed; goal reached stops reminders; midnight rollover; back-fill after app was closed; time-zone change; disable cancels all |
| `test/unit/water_log_and_analytics_test.dart` | 12 | add/total; double-tap duplicate guard; validation; historical entries; edit across days; tombstone delete + undo; past targets preserved; target bounds; containers CRUD; weekly/monthly/yearly analytics; day-key helpers |
| `test/unit/sync_service_test.dart` | 7 | guest data uploaded on sign-in without duplicates; offline queue + retry; second device receives history/settings/reminder status; last-write-wins both ways; delete propagation; user isolation; guest mode stays local; account deletion |
| `test/unit/usage_and_update_test.dart` | 13 | usage stats: one ping per day; stable random ID that is not the profile ID; only the documented fields are sent; offline retry; opt-out deletes the record and makes a fresh ID; no backend means nothing is sent; local-only columns are never synced. Update checks: version comparison; 12-hour throttle; Later/skip; failures are silent in the background but reported on demand; GitHub JSON parsing (drafts and pre-releases ignored). Real upgrade from a v1 database keeps water logs and adds the v3 columns. Alarm channel per tone is stable; the alarm tone never enters the sync queue. |
| `test/widget/app_smoke_test.dart` | 5 | the real app boots (router, providers, coordinator, reminder engine): first launch → onboarding; dashboard quick add writes a real log and reschedules reminders; update banner shows a newer release and Later hides it; the alarm screen rings for an open reminder and has no Skip; the test alarm screen closes on Stop |

### Database (run: `supabase/tests/run_local.sh`)

The migration was executed on **PostgreSQL 16**, with the Supabase `auth` schema and roles emulated. Result: `ALL RLS / SCHEMA CHECKS PASSED`.

Checked:
- natural-key upsert gives no duplicate reminder events;
- stale writes are ignored;
- check constraints are enforced;
- user B can neither read nor write user A's rows;
- the anon role is denied;
- `delete_my_account()` deletes only the caller and cascades all their data.
- Run twice: once with older-Supabase default table grants and once without (newer projects). The explicit-grants migration was added after a live check on the owner's project found that signed-in users had no table privileges.
- Usage stats: anon can record a ping; repeated pings update a single install row with one row per day; neither anon nor signed-in users can read the install tables or the `analytics` views; invalid platform values are rejected; `forget_install` removes the record and its day rows.

### Not yet verified (must be done on real devices before release)

- [ ] Android 13/14/15: notification permission prompt, exact-alarm settings screen, delivery at the exact minute in Doze, action buttons with the app killed, restore after reboot.
- [ ] Android OEM battery savers (Xiaomi/Samsung/Oppo/Vivo).
- [ ] iOS 17/18: permission, action buttons from lock screen, background action handling, 64-notification rolling window over several days, Focus/Time Sensitive.
- [ ] Live Supabase project: sign-up/sign-in, email confirmation, sync between two physical devices, account deletion.
- [ ] Hindi UI review by a native speaker; layout on small screens and large font sizes.
- [ ] Accessibility pass (TalkBack/VoiceOver labels, contrast).

## Known limitations

1. **Release signing (2026-12-04):** an upload key was generated for the owner (PKCS12, RSA 2048, alias `upload`, certificate SHA-256 `98:A4:89:6C:…:A2:25:91`) and handed over with its password. It is kept out of git (`/release-key/`, `android/key.properties`). Builds from 1.2.3 on are signed with it. Phones with an earlier (debug-signed) build must uninstall once before installing it.
   Earlier note: **the Android release APK was built but signed with the debug key.** It was built with `flutter build apk --release` on 2026-12-04 (69.5 MB, arm64-v8a, armeabi-v7a and x86_64).
   - Verified in the APK: package `com.hydratrack.hydratrack`, label HydraTrack, compileSdk 37 / targetSdk 36 / minSdk 23.
   - Permissions present: POST_NOTIFICATIONS, RECEIVE_BOOT_COMPLETED, SCHEDULE_EXACT_ALARM, VIBRATE, INTERNET, ACCESS_NETWORK_STATE.
   - The three notification receivers are present, including the boot receiver, and the `ic_stat_drop` notification icon survived resource shrinking.
   - It is fine for installing on test phones. For Play, sign with your own upload key (`android/key.properties`) and build an `appbundle`.
   - It was built without `env.json`, so it runs in local-only mode with no cloud sync.
2. **The iOS build needs macOS and Xcode.** The configuration is prepared (AppDelegate plugin registrant for background actions, notification delegate, display name) but has not been compiled.
3. **Reminder delivery depends on the OS.** On Android without exact-alarm permission, or with aggressive OEM battery savers, reminders can be late. The in-app permission guide covers this. On iOS, reminders are planned 2 days ahead (max 60), so if the app is not opened for more than 2 days, reminders stop until the next launch. This is an iOS limit; the plan refreshes whenever the app opens or an action runs.
4. **iOS background actions.** Done/Snooze from a notification run in a background isolate. iOS gives this limited time, and the work is a few small SQLite writes.
5. **Sync conflicts are resolved by last write wins** (per row, by `updated_at`), with device clocks assumed reasonably correct. There is no field-level merge.
6. **Time zones.** The day boundary is local midnight on the device. Past days keep their stored local date and do not shift when you travel.
7. **Email/password auth only.** Social login is not included, since it needs provider credentials and store configuration.
8. **The privacy policy and terms are in-app texts.** Host them at a public URL for the stores (`PRIVACY_POLICY_URL`) and have them reviewed for your jurisdiction.

## Configuration the owner must provide

| Item | Where | Needed for |
|---|---|---|
| Supabase URL + publishable key | `env.json` (copy `env.example.json`) | cloud sync / accounts (optional) |
| Apply SQL migration | Supabase SQL editor or `supabase db push` | cloud sync |
| Email auth provider settings | Supabase Dashboard → Authentication | sign-up |
| Android upload keystore | `android/key.properties` | Play release |
| Apple Team / Bundle ID, optional Time Sensitive capability | Xcode | App Store release |
| Privacy policy URL, support email | `env.json` | store listings, in-app links |

Never put the Supabase **service-role** key in the app or in `env.json`.

## Store release checklist

### Common
- [ ] Complete the device test list above.
- [ ] Final app name, icon and screenshots (phone; plus tablet if supported) in English and Hindi.
- [ ] Host the privacy policy and set `PRIVACY_POLICY_URL`. Set `SUPPORT_EMAIL`.
- [ ] Bump `version:` in `pubspec.yaml`.
- [ ] Build with `--dart-define-from-file=env.json` (production values).

### Google Play
- [ ] Own application ID and upload keystore (`key.properties`). Enable Play App Signing.
- [ ] `flutter build appbundle --release`.
- [ ] Exact alarm declaration: the core feature is user-configured reminders (`SCHEDULE_EXACT_ALARM`).
- [ ] `USE_EXACT_ALARM` declaration: Play allows it only for alarm clock / calendar-type apps. Otherwise remove it and rely on `SCHEDULE_EXACT_ALARM` plus the guide step.
- [ ] Full-screen intent declaration (`USE_FULL_SCREEN_INTENT`): Play allows it only for alarm/calling apps. Declare the reminders as user-set alarms; if refused, Play revokes the permission and reminders show as heads-up notifications instead.
- [ ] Data safety form:
  - Collected (only if the user signs in): email (account), health info, i.e. water intake (app functionality).
  - Optional profile data (name, age, weight, country).
  - Encrypted in transit. Users can request deletion in-app.
  - Not shared and not sold.
- [ ] Health apps declaration: general wellness, not a medical device.
- [ ] Target API level meets the current Play requirement.
- [ ] Content rating questionnaire.

### Apple App Store
- [ ] Bundle ID, signing, and capabilities: Push Notifications is **not** needed; Time Sensitive is optional.
- [ ] `flutter build ipa --release`.
- [ ] App Privacy "nutrition label" matching the Play data safety answers. No tracking.
- [ ] In-app account deletion: present (Settings → Delete account).
- [ ] Review notes: guest mode needs no login; explain the reminder actions.
- [ ] Medical disclaimer in the description (not a medical device).
