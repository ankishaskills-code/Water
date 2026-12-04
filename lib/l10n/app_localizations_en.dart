// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get developedBy => 'Developed by Ankisha Computers';

  @override
  String get legalProvider =>
      'Water Reminder is developed and provided by Ankisha Computers.';

  @override
  String get tagline => 'Drink Water. Build Habits. Stay Consistent.';

  @override
  String get navToday => 'Today';

  @override
  String get navReports => 'Reports';

  @override
  String get navReminders => 'Reminders';

  @override
  String get navSettings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get skip => 'Skip';

  @override
  String get snooze => 'Snooze';

  @override
  String get undo => 'Undo';

  @override
  String get allow => 'Allow';

  @override
  String get manage => 'Manage';

  @override
  String get continueLabel => 'Continue';

  @override
  String get openSettings => 'Open settings';

  @override
  String get recheck => 'Check again';

  @override
  String get networkError =>
      'Could not connect. Please check your internet and try again.';

  @override
  String get getStarted => 'Get started';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get haveAccountSignIn => 'I already have an account';

  @override
  String get noAccountCreate => 'New here? Create an account';

  @override
  String get featureReminderTitle => 'Reminders that wait for you';

  @override
  String get featureReminderBody =>
      'A reminder stays pending until you tap Done, Snooze or Skip — dismissing it never counts.';

  @override
  String get featureOfflineTitle => 'Works offline';

  @override
  String get featureOfflineBody =>
      'Logging, reminders and reports work without internet. Cloud backup is optional.';

  @override
  String get featurePrivacyTitle => 'Private by design';

  @override
  String get featurePrivacyBody =>
      'Only what you choose to enter is stored. Your data is never sold.';

  @override
  String get aboutYouTitle => 'About you';

  @override
  String get aboutYouSubtitle =>
      'All optional. Helps personalise the app — nothing here changes your target automatically.';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldAge => 'Age';

  @override
  String get fieldWeightKg => 'Weight (kg)';

  @override
  String get fieldCountry => 'Country';

  @override
  String get fieldTimeZone => 'Time zone';

  @override
  String get optionalInfoNote =>
      'Optional information is stored on your device (and in your account only if you sign in).';

  @override
  String get targetTitle => 'Daily water target';

  @override
  String get targetSubtitle =>
      'Set the amount you want to drink each day. You can change it any time.';

  @override
  String get targetMine => 'My own target';

  @override
  String get targetDoctor => 'Prescribed by doctor';

  @override
  String get customTargetMl => 'Target';

  @override
  String get prescribedAmountMl => 'Prescribed amount';

  @override
  String get doctorNoteOptional => 'Note (optional), e.g. doctor\'s name';

  @override
  String get doctorTargetNote =>
      'Water Reminder will never change a prescribed target automatically.';

  @override
  String get noMedicalAdvice =>
      'Water Reminder does not give medical advice. If you have a health condition, follow your doctor\'s guidance.';

  @override
  String get targetRangeError => 'Enter a target between 250 and 10000 ml.';

  @override
  String get ageRangeError => 'Enter a valid age.';

  @override
  String get scheduleTitle => 'Your reminder schedule';

  @override
  String get scheduleSubtitle =>
      'Reminders run only between wake-up and sleep time, and never during quiet hours.';

  @override
  String get scheduleInvalid =>
      'Please check the schedule: end time must be after start time.';

  @override
  String get notificationsTitle => 'Turn on notifications';

  @override
  String get notificationsSubtitle => 'Needed for reminders to appear.';

  @override
  String get notificationsExplain =>
      'Each reminder has Done, Snooze and Skip buttons. If you ignore or swipe it away, it repeats according to your settings.';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get notNow => 'Not now';

  @override
  String get wakeUpTime => 'Wake-up time';

  @override
  String get sleepTime => 'Sleep time';

  @override
  String get endBeforeStart => 'Sleep time must be after wake-up time.';

  @override
  String get reminderInterval => 'Remind me';

  @override
  String everyMinutes(int minutes) {
    return 'Every $minutes min';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get repeatUntilDone => 'Repeat until done';

  @override
  String get repeatUntilDoneHelp => 'Keep reminding until you respond';

  @override
  String get repeatEvery => 'Repeat every';

  @override
  String get maxRepeats => 'Maximum repeats';

  @override
  String get snoozeDuration => 'Snooze duration';

  @override
  String get quietHours => 'Quiet hours';

  @override
  String get quietHoursHelp => 'No reminders during this time';

  @override
  String get quietFrom => 'From';

  @override
  String get quietTo => 'To';

  @override
  String get weekendSchedule => 'Weekend schedule';

  @override
  String get weekendSame => 'Same';

  @override
  String get weekendCustom => 'Custom';

  @override
  String get weekendOff => 'Off';

  @override
  String get weekendStart => 'Weekend start';

  @override
  String get weekendEnd => 'Weekend end';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get remindersEnabled => 'Water reminders';

  @override
  String get remindersOff => 'Reminders are off';

  @override
  String nextReminderAt(String time) {
    return 'Next reminder at $time';
  }

  @override
  String get noMoreRemindersToday => 'No more reminders scheduled';

  @override
  String get doneAmount => 'Amount for \"Done\"';

  @override
  String get doneAmountHelp => 'Logged when you tap Done on a notification';

  @override
  String get reminderRulesNote =>
      'How it works: a reminder stays pending until you tap Done, Snooze or Skip. Swiping it away does not complete it. Unanswered reminders repeat up to your limit and stop when the next reminder is due. Reminders stop for the day once you reach your target, and missed amounts are never added up.';

  @override
  String get reminderHistory => 'Reminder history';

  @override
  String get noReminderHistory => 'No reminders yet.';

  @override
  String doneCount(int count) {
    return '$count done';
  }

  @override
  String snoozedTimes(int count) {
    return 'snoozed $count×';
  }

  @override
  String atTime(String time) {
    return 'at $time';
  }

  @override
  String get reminderTitle => 'Water reminder';

  @override
  String reminderFor(String time, String date) {
    return '$time · $date';
  }

  @override
  String get howMuchDidYouDrink => 'How much did you drink?';

  @override
  String doneWithAmount(String amount) {
    return 'Done · $amount';
  }

  @override
  String snoozeMinutes(int minutes) {
    return 'Snooze $minutes min';
  }

  @override
  String snoozedFor(int minutes) {
    return 'Snoozed for $minutes min';
  }

  @override
  String get reminderAlreadyHandled => 'This reminder was already answered';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusSnoozed => 'Snoozed';

  @override
  String get statusDone => 'Done';

  @override
  String get statusSkipped => 'Skipped';

  @override
  String get statusMissed => 'Missed';

  @override
  String get statusGoalReached => 'Goal reached';

  @override
  String reminderPendingSince(String time) {
    return 'Reminder pending since $time';
  }

  @override
  String reminderSnoozedUntil(String time) {
    return 'Snoozed until $time';
  }

  @override
  String get reminderPendingHelp =>
      'It will keep reminding you until you respond.';

  @override
  String get chooseAmount => 'Choose amount';

  @override
  String get permissionGuideTitle => 'Notification setup guide';

  @override
  String get permissionGuideTeaser => 'Make sure reminders arrive on time';

  @override
  String get permissionGuideIntro =>
      'Phones limit background apps to save battery. Check these settings so reminders arrive reliably.';

  @override
  String get stepNotificationsTitle => '1. Allow notifications';

  @override
  String get stepNotificationsBody =>
      'Without this permission no reminder can be shown.';

  @override
  String get stepExactTitle => '2. Alarms & reminders';

  @override
  String get stepExactBody =>
      'Lets reminders fire at the exact minute. Without it Android may delay them by several minutes.';

  @override
  String get stepFullScreenTitle => '3. Full-screen alarm';

  @override
  String get stepFullScreenBody =>
      'Lets the reminder ring like an alarm and appear over the lock screen. On Android 14 and newer, make sure \"Allow full screen notifications\" is on for Water Reminder.';

  @override
  String get alarmTitle => 'Time to drink water';

  @override
  String alarmSubtitle(String amount, String time) {
    return 'Drink $amount · $time reminder';
  }

  @override
  String get changeAmount => 'Drank a different amount?';

  @override
  String get alarmUntilDone =>
      'This alarm keeps ringing until you tap Done. Snooze only delays it.';

  @override
  String get testAlarmTitle => 'Test the alarm';

  @override
  String get alarmSound => 'Alarm sound';

  @override
  String get alarmSoundDefault => 'Phone\'s default alarm tone';

  @override
  String get alarmSoundChanged =>
      'Alarm sound saved. Use \'Test the alarm\' to hear it.';

  @override
  String get testAlarmBody =>
      'Rings a real reminder alarm in 10 seconds. Lock your phone after tapping to check the lock screen too. Nothing is logged.';

  @override
  String get testAlarmButton => 'Ring in 10 seconds';

  @override
  String get testAlarmScheduled =>
      'Test alarm in 10 seconds — lock your phone now.';

  @override
  String get testAlarmNotifTitle => 'Water Reminder test alarm 💧';

  @override
  String get testAlarmNotifBody =>
      'Your reminders will ring like this. Tap Stop.';

  @override
  String get stop => 'Stop';

  @override
  String alarmsScheduled(int count) {
    return 'Reminder alarms set on this phone: $count';
  }

  @override
  String get noAlarmsScheduled =>
      'No reminder alarms are set. Check that reminders are on and today\'s goal is not yet reached.';

  @override
  String get stepBatteryTitle => '4. Battery: unrestricted';

  @override
  String get stepBatteryBody =>
      'In App info → Battery, choose \"Unrestricted\" so the system does not stop reminders.';

  @override
  String get stepOemTitle => '5. Phone-specific settings';

  @override
  String get stepOemBody =>
      'Some brands (Xiaomi, Redmi, Oppo, Vivo, Realme, Huawei, Samsung…) have extra settings. In App info → Water Reminder allow: Auto-start, \"Show on lock screen\" and \"Display pop-up windows while running in the background\" (so the alarm screen with Done / Snooze can open over the lock screen), and keep it out of sleeping apps. See dontkillmyapp.com for your model.';

  @override
  String get stepFocusTitle => 'Focus & Time Sensitive';

  @override
  String get stepFocusBody =>
      'If you use Focus modes, allow Water Reminder or enable \"Time Sensitive Notifications\" in Settings → Notifications → Water Reminder. Open the app at least once a day so upcoming reminders are refreshed (iOS keeps a limited number scheduled).';

  @override
  String get helloGuest => 'Hello 👋';

  @override
  String helloName(String name) {
    return 'Hello, $name 👋';
  }

  @override
  String ofTarget(String target) {
    return 'of $target';
  }

  @override
  String remainingToday(String amount) {
    return '$amount to go today';
  }

  @override
  String get goalReachedToday => 'Daily target reached! 🎉';

  @override
  String get doctorTargetBadge => 'Prescribed target';

  @override
  String get nextReminder => 'Next reminder';

  @override
  String get remindersStatus => 'Reminders done';

  @override
  String get quickAdd => 'Quick add';

  @override
  String get undoLast => 'Undo last';

  @override
  String get customAmount => 'Custom';

  @override
  String get todaysHistory => 'Today\'s water';

  @override
  String get noEntriesYet =>
      'No water logged yet today. Tap a quick-add button to start.';

  @override
  String get addWater => 'Add water';

  @override
  String addedAmount(String amount) {
    return 'Added $amount';
  }

  @override
  String removedAmount(String amount) {
    return 'Removed $amount';
  }

  @override
  String get nothingToUndo => 'Nothing to undo today';

  @override
  String get viaReminder => 'via reminder';

  @override
  String get deleteEntry => 'Delete entry?';

  @override
  String deleteEntryMessage(String amount) {
    return 'Remove $amount from your history?';
  }

  @override
  String get duplicateTitle => 'Add again?';

  @override
  String duplicateMessage(String amount) {
    return 'You just logged $amount. Add it again?';
  }

  @override
  String get addAnyway => 'Add anyway';

  @override
  String get editEntry => 'Edit entry';

  @override
  String get amount => 'Amount';

  @override
  String get whenLabel => 'When';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get amountRangeError => 'Enter an amount between 1 and 5000 ml.';

  @override
  String get futureTimeError => 'The time can\'t be in the future.';

  @override
  String get glassesAndBottles => 'Glasses & bottles';

  @override
  String get noContainers => 'No glasses or bottles yet.';

  @override
  String get addContainer => 'Add glass or bottle';

  @override
  String get editContainer => 'Edit glass or bottle';

  @override
  String get deleteContainer => 'Delete?';

  @override
  String deleteContainerMessage(String name) {
    return 'Delete \"$name\"? Past entries are kept.';
  }

  @override
  String get kindGlass => 'Glass';

  @override
  String get kindBottle => 'Bottle';

  @override
  String get kindCup => 'Cup';

  @override
  String get volume => 'Volume';

  @override
  String get containerInvalid =>
      'Enter a name and a volume between 10 and 5000 ml.';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get calendar => 'Hydration calendar';

  @override
  String get daily => 'Day';

  @override
  String get weekly => 'Week';

  @override
  String get monthly => 'Month';

  @override
  String get yearly => 'Year';

  @override
  String get totalConsumed => 'Total consumed';

  @override
  String get dailyTarget => 'Daily target';

  @override
  String get remaining => 'Remaining';

  @override
  String get completion => 'Completion';

  @override
  String get completedReminders => 'Completed reminders';

  @override
  String get skippedReminders => 'Skipped reminders';

  @override
  String get entries => 'Entries';

  @override
  String get averageIntake => 'Average intake';

  @override
  String get completionRate => 'Completion rate';

  @override
  String get bestDay => 'Best day';

  @override
  String get goalDays => 'Goal days';

  @override
  String get averageNote =>
      'Average is calculated over days with at least one entry.';

  @override
  String get monthlyAverageChart => 'Average daily intake per month';

  @override
  String monthLine(String total, int days, int goals) {
    return '$total · $days days tracked · $goals goal days';
  }

  @override
  String get legendLow => 'Below target';

  @override
  String get legendGoal => 'Target reached';

  @override
  String get noDataForDay => 'No data for this day.';

  @override
  String get account => 'Account';

  @override
  String get guestMode => 'Guest mode';

  @override
  String get guestModeHelp => 'Your data is stored only on this device.';

  @override
  String get cloudNotConfigured =>
      'Cloud sync is not set up in this build. Everything works offline on this device.';

  @override
  String get signInOrCreate => 'Sign in or create account to back up';

  @override
  String get signedIn => 'Signed in';

  @override
  String get allSynced => 'All changes backed up';

  @override
  String pendingChanges(int count) {
    return '$count changes waiting to sync';
  }

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncOffline => 'Offline — will sync automatically later';

  @override
  String syncDone(int pushed, int pulled) {
    return 'Synced: $pushed sent, $pulled received';
  }

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutHelp =>
      'Your data stays on this device; reminders keep working.';

  @override
  String get profile => 'Profile & target';

  @override
  String get hydration => 'Hydration';

  @override
  String get prescribed => 'prescribed';

  @override
  String get targetChangeNote =>
      'A new target applies from today. Past days keep the target they had.';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get privacyAndData => 'Privacy & data';

  @override
  String get exportData => 'Export data';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get terms => 'Terms & conditions';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get eraseAllData => 'Erase all data';

  @override
  String get exportIntro =>
      'Export your records as CSV files you can open in any spreadsheet app.';

  @override
  String get dateRange => 'Date range';

  @override
  String get rangeAll => 'All';

  @override
  String get rangeLast30 => '30 days';

  @override
  String get rangeThisMonth => 'This month';

  @override
  String get include => 'Include';

  @override
  String get waterEntries => 'Water entries';

  @override
  String get dailyTotals => 'Daily totals';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get exportPickOne => 'Select at least one dataset.';

  @override
  String get exportFailed => 'Export failed';

  @override
  String get deleteAccountExplain =>
      'This permanently deletes your Water Reminder account and all data stored in the cloud, then erases this device\'s data and reminders. This cannot be undone.';

  @override
  String get eraseExplain =>
      'This erases all water entries, reminders, history and settings from this device. This cannot be undone.';

  @override
  String get exportFirstHint =>
      'Tip: export your data first if you want to keep a copy.';

  @override
  String get deleteConfirmWord => 'DELETE';

  @override
  String typeToConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get dataErased => 'All data erased';

  @override
  String get deleteFailed => 'Could not delete';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get authIntro =>
      'An account backs up your history and syncs it across your devices. Your existing data on this phone is kept.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get passwordTooShort => 'Use at least 8 characters.';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get enterEmailFirst => 'Enter your email first.';

  @override
  String get resetEmailSent => 'Password reset email sent.';

  @override
  String get checkEmailToConfirm =>
      'Check your email to confirm your account, then sign in.';

  @override
  String get authPrivacyNote =>
      'We only use your email to sign you in. See the privacy policy.';

  @override
  String legalUpdated(String date) {
    return 'Last updated: $date';
  }

  @override
  String contactUs(String email) {
    return 'Questions? Contact $email';
  }

  @override
  String get ppCollectTitle => 'What we collect';

  @override
  String get ppCollectBody =>
      'Water entries, reminder responses and settings you create. Optional profile details (name, age, weight, country, time zone) only if you enter them. If you create an account: your email address. We do not collect location, contacts or advertising identifiers.';

  @override
  String get ppUseTitle => 'How we use it';

  @override
  String get ppUseBody =>
      'Only to provide the app\'s features: tracking, reminders, reports and — if you sign in — backup and sync between your devices.';

  @override
  String get ppStorageTitle => 'Where it is stored';

  @override
  String get ppStorageBody =>
      'On your device. If you sign in, a copy is stored in our cloud database (Supabase), protected so that only your account can access your records. Sign-in tokens are kept in the device\'s secure storage.';

  @override
  String get ppSharingTitle => 'Sharing';

  @override
  String get ppSharingBody =>
      'We never sell your personal or hydration data and do not share it for advertising.';

  @override
  String get ppRightsTitle => 'Your choices';

  @override
  String get ppRightsBody =>
      'You can use the app without an account, export your data as CSV at any time, and delete your account and all cloud data from Settings → Delete account.';

  @override
  String get ppMedicalTitle => 'Not medical advice';

  @override
  String get ppMedicalBody =>
      'Water Reminder is a habit tracker, not a medical device, and does not provide medical recommendations.';

  @override
  String get ppChildrenTitle => 'Children';

  @override
  String get ppChildrenBody =>
      'The app is not directed at children under 13 and accounts should be created by an adult.';

  @override
  String get usageStatsTitle => 'Share anonymous usage stats';

  @override
  String get usageStatsBody =>
      'Once a day: a random ID, app version, language and country. Never your name, email or water data. Helps us know how many people use the app.';

  @override
  String updateAvailableTitle(String version) {
    return 'Update available: v$version';
  }

  @override
  String get updateAvailableBody =>
      'A new version of Water Reminder is ready. Download and install it — your data stays on your phone.';

  @override
  String get download => 'Download';

  @override
  String get later => 'Later';

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get upToDate => 'You have the latest version.';

  @override
  String get updateCheckFailed =>
      'Couldn\'t check for updates. Check your internet connection.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get couldNotOpenLink => 'Couldn\'t open the link.';

  @override
  String get ppStatsTitle => 'Anonymous usage statistics';

  @override
  String get ppStatsBody =>
      'If enabled (Settings → Privacy & data), once a day the app sends a random install ID that is not linked to you or your account, plus the app version, platform, language and country from your phone settings. It is used only to count how many people use the app. Turning it off deletes this record.';

  @override
  String get ppUpdatesTitle => 'Update checks';

  @override
  String get ppUpdatesBody =>
      'On Android the app checks GitHub (github.com) for a newer version about twice a day. No personal data is sent; GitHub sees a normal web request.';

  @override
  String get tcUseTitle => 'Using Water Reminder';

  @override
  String get tcUseBody =>
      'Water Reminder is provided free of charge for personal use. Do not misuse the service or attempt to access other users\' data.';

  @override
  String get tcMedicalTitle => 'Health disclaimer';

  @override
  String get tcMedicalBody =>
      'Targets and reminders are set by you. The app does not diagnose, treat or give medical advice. Follow your doctor\'s guidance.';

  @override
  String get tcAccountTitle => 'Your account';

  @override
  String get tcAccountBody =>
      'You are responsible for keeping your password safe. You may delete your account at any time.';

  @override
  String get tcLiabilityTitle => 'Availability';

  @override
  String get tcLiabilityBody =>
      'Reminders depend on your phone\'s notification and battery settings; we cannot guarantee delivery of every notification.';

  @override
  String get tcChangesTitle => 'Changes';

  @override
  String get tcChangesBody =>
      'We may update these terms; significant changes will be shown in the app.';
}
