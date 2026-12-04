import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @developedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed by Ankisha Computers'**
  String get developedBy;

  /// No description provided for @legalProvider.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder is developed and provided by Ankisha Computers.'**
  String get legalProvider;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Drink Water. Build Habits. Stay Consistent.'**
  String get tagline;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get navReminders;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @snooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get snooze;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @recheck.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get recheck;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Could not connect. Please check your internet and try again.'**
  String get networkError;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get continueAsGuest;

  /// No description provided for @haveAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get haveAccountSignIn;

  /// No description provided for @noAccountCreate.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get noAccountCreate;

  /// No description provided for @featureReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders that wait for you'**
  String get featureReminderTitle;

  /// No description provided for @featureReminderBody.
  ///
  /// In en, this message translates to:
  /// **'A reminder stays pending until you tap Done, Snooze or Skip — dismissing it never counts.'**
  String get featureReminderBody;

  /// No description provided for @featureOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Works offline'**
  String get featureOfflineTitle;

  /// No description provided for @featureOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Logging, reminders and reports work without internet. Cloud backup is optional.'**
  String get featureOfflineBody;

  /// No description provided for @featurePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get featurePrivacyTitle;

  /// No description provided for @featurePrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Only what you choose to enter is stored. Your data is never sold.'**
  String get featurePrivacyBody;

  /// No description provided for @aboutYouTitle.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get aboutYouTitle;

  /// No description provided for @aboutYouSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All optional. Helps personalise the app — nothing here changes your target automatically.'**
  String get aboutYouSubtitle;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// No description provided for @fieldAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get fieldAge;

  /// No description provided for @fieldWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get fieldWeightKg;

  /// No description provided for @fieldCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get fieldCountry;

  /// No description provided for @fieldTimeZone.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get fieldTimeZone;

  /// No description provided for @optionalInfoNote.
  ///
  /// In en, this message translates to:
  /// **'Optional information is stored on your device (and in your account only if you sign in).'**
  String get optionalInfoNote;

  /// No description provided for @targetTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily water target'**
  String get targetTitle;

  /// No description provided for @targetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set the amount you want to drink each day. You can change it any time.'**
  String get targetSubtitle;

  /// No description provided for @targetMine.
  ///
  /// In en, this message translates to:
  /// **'My own target'**
  String get targetMine;

  /// No description provided for @targetDoctor.
  ///
  /// In en, this message translates to:
  /// **'Prescribed by doctor'**
  String get targetDoctor;

  /// No description provided for @customTargetMl.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get customTargetMl;

  /// No description provided for @prescribedAmountMl.
  ///
  /// In en, this message translates to:
  /// **'Prescribed amount'**
  String get prescribedAmountMl;

  /// No description provided for @doctorNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional), e.g. doctor\'s name'**
  String get doctorNoteOptional;

  /// No description provided for @doctorTargetNote.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder will never change a prescribed target automatically.'**
  String get doctorTargetNote;

  /// No description provided for @noMedicalAdvice.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder does not give medical advice. If you have a health condition, follow your doctor\'s guidance.'**
  String get noMedicalAdvice;

  /// No description provided for @targetRangeError.
  ///
  /// In en, this message translates to:
  /// **'Enter a target between 250 and 10000 ml.'**
  String get targetRangeError;

  /// No description provided for @ageRangeError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid age.'**
  String get ageRangeError;

  /// No description provided for @scheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Your reminder schedule'**
  String get scheduleTitle;

  /// No description provided for @scheduleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders run only between wake-up and sleep time, and never during quiet hours.'**
  String get scheduleSubtitle;

  /// No description provided for @scheduleInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please check the schedule: end time must be after start time.'**
  String get scheduleInvalid;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Needed for reminders to appear.'**
  String get notificationsSubtitle;

  /// No description provided for @notificationsExplain.
  ///
  /// In en, this message translates to:
  /// **'Each reminder has Done, Snooze and Skip buttons. If you ignore or swipe it away, it repeats according to your settings.'**
  String get notificationsExplain;

  /// No description provided for @allowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotifications;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @wakeUpTime.
  ///
  /// In en, this message translates to:
  /// **'Wake-up time'**
  String get wakeUpTime;

  /// No description provided for @sleepTime.
  ///
  /// In en, this message translates to:
  /// **'Sleep time'**
  String get sleepTime;

  /// No description provided for @endBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'Sleep time must be after wake-up time.'**
  String get endBeforeStart;

  /// No description provided for @reminderInterval.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderInterval;

  /// No description provided for @everyMinutes.
  ///
  /// In en, this message translates to:
  /// **'Every {minutes} min'**
  String everyMinutes(int minutes);

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @repeatUntilDone.
  ///
  /// In en, this message translates to:
  /// **'Repeat until done'**
  String get repeatUntilDone;

  /// No description provided for @repeatUntilDoneHelp.
  ///
  /// In en, this message translates to:
  /// **'Keep reminding until you respond'**
  String get repeatUntilDoneHelp;

  /// No description provided for @repeatEvery.
  ///
  /// In en, this message translates to:
  /// **'Repeat every'**
  String get repeatEvery;

  /// No description provided for @maxRepeats.
  ///
  /// In en, this message translates to:
  /// **'Maximum repeats'**
  String get maxRepeats;

  /// No description provided for @snoozeDuration.
  ///
  /// In en, this message translates to:
  /// **'Snooze duration'**
  String get snoozeDuration;

  /// No description provided for @quietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get quietHours;

  /// No description provided for @quietHoursHelp.
  ///
  /// In en, this message translates to:
  /// **'No reminders during this time'**
  String get quietHoursHelp;

  /// No description provided for @quietFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get quietFrom;

  /// No description provided for @quietTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get quietTo;

  /// No description provided for @weekendSchedule.
  ///
  /// In en, this message translates to:
  /// **'Weekend schedule'**
  String get weekendSchedule;

  /// No description provided for @weekendSame.
  ///
  /// In en, this message translates to:
  /// **'Same'**
  String get weekendSame;

  /// No description provided for @weekendCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get weekendCustom;

  /// No description provided for @weekendOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get weekendOff;

  /// No description provided for @weekendStart.
  ///
  /// In en, this message translates to:
  /// **'Weekend start'**
  String get weekendStart;

  /// No description provided for @weekendEnd.
  ///
  /// In en, this message translates to:
  /// **'Weekend end'**
  String get weekendEnd;

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersTitle;

  /// No description provided for @remindersEnabled.
  ///
  /// In en, this message translates to:
  /// **'Water reminders'**
  String get remindersEnabled;

  /// No description provided for @remindersOff.
  ///
  /// In en, this message translates to:
  /// **'Reminders are off'**
  String get remindersOff;

  /// No description provided for @nextReminderAt.
  ///
  /// In en, this message translates to:
  /// **'Next reminder at {time}'**
  String nextReminderAt(String time);

  /// No description provided for @noMoreRemindersToday.
  ///
  /// In en, this message translates to:
  /// **'No more reminders scheduled'**
  String get noMoreRemindersToday;

  /// No description provided for @doneAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount for \"Done\"'**
  String get doneAmount;

  /// No description provided for @doneAmountHelp.
  ///
  /// In en, this message translates to:
  /// **'Logged when you tap Done on a notification'**
  String get doneAmountHelp;

  /// No description provided for @reminderRulesNote.
  ///
  /// In en, this message translates to:
  /// **'How it works: a reminder stays pending until you tap Done, Snooze or Skip. Swiping it away does not complete it. Unanswered reminders repeat up to your limit and stop when the next reminder is due. Reminders stop for the day once you reach your target, and missed amounts are never added up.'**
  String get reminderRulesNote;

  /// No description provided for @reminderHistory.
  ///
  /// In en, this message translates to:
  /// **'Reminder history'**
  String get reminderHistory;

  /// No description provided for @noReminderHistory.
  ///
  /// In en, this message translates to:
  /// **'No reminders yet.'**
  String get noReminderHistory;

  /// No description provided for @doneCount.
  ///
  /// In en, this message translates to:
  /// **'{count} done'**
  String doneCount(int count);

  /// No description provided for @snoozedTimes.
  ///
  /// In en, this message translates to:
  /// **'snoozed {count}×'**
  String snoozedTimes(int count);

  /// No description provided for @atTime.
  ///
  /// In en, this message translates to:
  /// **'at {time}'**
  String atTime(String time);

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Water reminder'**
  String get reminderTitle;

  /// No description provided for @reminderFor.
  ///
  /// In en, this message translates to:
  /// **'{time} · {date}'**
  String reminderFor(String time, String date);

  /// No description provided for @howMuchDidYouDrink.
  ///
  /// In en, this message translates to:
  /// **'How much did you drink?'**
  String get howMuchDidYouDrink;

  /// No description provided for @doneWithAmount.
  ///
  /// In en, this message translates to:
  /// **'Done · {amount}'**
  String doneWithAmount(String amount);

  /// No description provided for @snoozeMinutes.
  ///
  /// In en, this message translates to:
  /// **'Snooze {minutes} min'**
  String snoozeMinutes(int minutes);

  /// No description provided for @snoozedFor.
  ///
  /// In en, this message translates to:
  /// **'Snoozed for {minutes} min'**
  String snoozedFor(int minutes);

  /// No description provided for @reminderAlreadyHandled.
  ///
  /// In en, this message translates to:
  /// **'This reminder was already answered'**
  String get reminderAlreadyHandled;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get statusSnoozed;

  /// No description provided for @statusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get statusDone;

  /// No description provided for @statusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get statusSkipped;

  /// No description provided for @statusMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get statusMissed;

  /// No description provided for @statusGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get statusGoalReached;

  /// No description provided for @reminderPendingSince.
  ///
  /// In en, this message translates to:
  /// **'Reminder pending since {time}'**
  String reminderPendingSince(String time);

  /// No description provided for @reminderSnoozedUntil.
  ///
  /// In en, this message translates to:
  /// **'Snoozed until {time}'**
  String reminderSnoozedUntil(String time);

  /// No description provided for @reminderPendingHelp.
  ///
  /// In en, this message translates to:
  /// **'It will keep reminding you until you respond.'**
  String get reminderPendingHelp;

  /// No description provided for @chooseAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose amount'**
  String get chooseAmount;

  /// No description provided for @permissionGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification setup guide'**
  String get permissionGuideTitle;

  /// No description provided for @permissionGuideTeaser.
  ///
  /// In en, this message translates to:
  /// **'Make sure reminders arrive on time'**
  String get permissionGuideTeaser;

  /// No description provided for @permissionGuideIntro.
  ///
  /// In en, this message translates to:
  /// **'Phones limit background apps to save battery. Check these settings so reminders arrive reliably.'**
  String get permissionGuideIntro;

  /// No description provided for @stepNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Allow notifications'**
  String get stepNotificationsTitle;

  /// No description provided for @stepNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Without this permission no reminder can be shown.'**
  String get stepNotificationsBody;

  /// No description provided for @stepExactTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Alarms & reminders'**
  String get stepExactTitle;

  /// No description provided for @stepExactBody.
  ///
  /// In en, this message translates to:
  /// **'Lets reminders fire at the exact minute. Without it Android may delay them by several minutes.'**
  String get stepExactBody;

  /// No description provided for @stepFullScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Full-screen alarm'**
  String get stepFullScreenTitle;

  /// No description provided for @stepFullScreenBody.
  ///
  /// In en, this message translates to:
  /// **'Lets the reminder ring like an alarm and appear over the lock screen. On Android 14 and newer, make sure \"Allow full screen notifications\" is on for Water Reminder.'**
  String get stepFullScreenBody;

  /// No description provided for @alarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to drink water'**
  String get alarmTitle;

  /// No description provided for @alarmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drink {amount} · {time} reminder'**
  String alarmSubtitle(String amount, String time);

  /// No description provided for @changeAmount.
  ///
  /// In en, this message translates to:
  /// **'Drank a different amount?'**
  String get changeAmount;

  /// No description provided for @alarmUntilDone.
  ///
  /// In en, this message translates to:
  /// **'This alarm keeps ringing until you tap Done. Snooze only delays it.'**
  String get alarmUntilDone;

  /// No description provided for @testAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Test the alarm'**
  String get testAlarmTitle;

  /// No description provided for @alarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get alarmSound;

  /// No description provided for @alarmSoundDefault.
  ///
  /// In en, this message translates to:
  /// **'Phone\'s default alarm tone'**
  String get alarmSoundDefault;

  /// No description provided for @alarmSoundChanged.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound saved. Use \'Test the alarm\' to hear it.'**
  String get alarmSoundChanged;

  /// No description provided for @testAlarmBody.
  ///
  /// In en, this message translates to:
  /// **'Rings a real reminder alarm in 10 seconds. Lock your phone after tapping to check the lock screen too. Nothing is logged.'**
  String get testAlarmBody;

  /// No description provided for @testAlarmButton.
  ///
  /// In en, this message translates to:
  /// **'Ring in 10 seconds'**
  String get testAlarmButton;

  /// No description provided for @testAlarmScheduled.
  ///
  /// In en, this message translates to:
  /// **'Test alarm in 10 seconds — lock your phone now.'**
  String get testAlarmScheduled;

  /// No description provided for @testAlarmNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder test alarm 💧'**
  String get testAlarmNotifTitle;

  /// No description provided for @testAlarmNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Your reminders will ring like this. Tap Stop.'**
  String get testAlarmNotifBody;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @alarmsScheduled.
  ///
  /// In en, this message translates to:
  /// **'Reminder alarms set on this phone: {count}'**
  String alarmsScheduled(int count);

  /// No description provided for @noAlarmsScheduled.
  ///
  /// In en, this message translates to:
  /// **'No reminder alarms are set. Check that reminders are on and today\'s goal is not yet reached.'**
  String get noAlarmsScheduled;

  /// No description provided for @stepBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'4. Battery: unrestricted'**
  String get stepBatteryTitle;

  /// No description provided for @stepBatteryBody.
  ///
  /// In en, this message translates to:
  /// **'In App info → Battery, choose \"Unrestricted\" so the system does not stop reminders.'**
  String get stepBatteryBody;

  /// No description provided for @stepOemTitle.
  ///
  /// In en, this message translates to:
  /// **'5. Phone-specific settings'**
  String get stepOemTitle;

  /// No description provided for @stepOemBody.
  ///
  /// In en, this message translates to:
  /// **'Some brands (Xiaomi, Redmi, Oppo, Vivo, Realme, Huawei, Samsung…) have extra settings. In App info → Water Reminder allow: Auto-start, \"Show on lock screen\" and \"Display pop-up windows while running in the background\" (so the alarm screen with Done / Snooze can open over the lock screen), and keep it out of sleeping apps. See dontkillmyapp.com for your model.'**
  String get stepOemBody;

  /// No description provided for @stepFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus & Time Sensitive'**
  String get stepFocusTitle;

  /// No description provided for @stepFocusBody.
  ///
  /// In en, this message translates to:
  /// **'If you use Focus modes, allow Water Reminder or enable \"Time Sensitive Notifications\" in Settings → Notifications → Water Reminder. Open the app at least once a day so upcoming reminders are refreshed (iOS keeps a limited number scheduled).'**
  String get stepFocusBody;

  /// No description provided for @helloGuest.
  ///
  /// In en, this message translates to:
  /// **'Hello 👋'**
  String get helloGuest;

  /// No description provided for @helloName.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name} 👋'**
  String helloName(String name);

  /// No description provided for @ofTarget.
  ///
  /// In en, this message translates to:
  /// **'of {target}'**
  String ofTarget(String target);

  /// No description provided for @remainingToday.
  ///
  /// In en, this message translates to:
  /// **'{amount} to go today'**
  String remainingToday(String amount);

  /// No description provided for @goalReachedToday.
  ///
  /// In en, this message translates to:
  /// **'Daily target reached! 🎉'**
  String get goalReachedToday;

  /// No description provided for @doctorTargetBadge.
  ///
  /// In en, this message translates to:
  /// **'Prescribed target'**
  String get doctorTargetBadge;

  /// No description provided for @nextReminder.
  ///
  /// In en, this message translates to:
  /// **'Next reminder'**
  String get nextReminder;

  /// No description provided for @remindersStatus.
  ///
  /// In en, this message translates to:
  /// **'Reminders done'**
  String get remindersStatus;

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get quickAdd;

  /// No description provided for @undoLast.
  ///
  /// In en, this message translates to:
  /// **'Undo last'**
  String get undoLast;

  /// No description provided for @customAmount.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customAmount;

  /// No description provided for @todaysHistory.
  ///
  /// In en, this message translates to:
  /// **'Today\'s water'**
  String get todaysHistory;

  /// No description provided for @noEntriesYet.
  ///
  /// In en, this message translates to:
  /// **'No water logged yet today. Tap a quick-add button to start.'**
  String get noEntriesYet;

  /// No description provided for @addWater.
  ///
  /// In en, this message translates to:
  /// **'Add water'**
  String get addWater;

  /// No description provided for @addedAmount.
  ///
  /// In en, this message translates to:
  /// **'Added {amount}'**
  String addedAmount(String amount);

  /// No description provided for @removedAmount.
  ///
  /// In en, this message translates to:
  /// **'Removed {amount}'**
  String removedAmount(String amount);

  /// No description provided for @nothingToUndo.
  ///
  /// In en, this message translates to:
  /// **'Nothing to undo today'**
  String get nothingToUndo;

  /// No description provided for @viaReminder.
  ///
  /// In en, this message translates to:
  /// **'via reminder'**
  String get viaReminder;

  /// No description provided for @deleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete entry?'**
  String get deleteEntry;

  /// No description provided for @deleteEntryMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove {amount} from your history?'**
  String deleteEntryMessage(String amount);

  /// No description provided for @duplicateTitle.
  ///
  /// In en, this message translates to:
  /// **'Add again?'**
  String get duplicateTitle;

  /// No description provided for @duplicateMessage.
  ///
  /// In en, this message translates to:
  /// **'You just logged {amount}. Add it again?'**
  String duplicateMessage(String amount);

  /// No description provided for @addAnyway.
  ///
  /// In en, this message translates to:
  /// **'Add anyway'**
  String get addAnyway;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get editEntry;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @whenLabel.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get whenLabel;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @amountRangeError.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount between 1 and 5000 ml.'**
  String get amountRangeError;

  /// No description provided for @futureTimeError.
  ///
  /// In en, this message translates to:
  /// **'The time can\'t be in the future.'**
  String get futureTimeError;

  /// No description provided for @glassesAndBottles.
  ///
  /// In en, this message translates to:
  /// **'Glasses & bottles'**
  String get glassesAndBottles;

  /// No description provided for @noContainers.
  ///
  /// In en, this message translates to:
  /// **'No glasses or bottles yet.'**
  String get noContainers;

  /// No description provided for @addContainer.
  ///
  /// In en, this message translates to:
  /// **'Add glass or bottle'**
  String get addContainer;

  /// No description provided for @editContainer.
  ///
  /// In en, this message translates to:
  /// **'Edit glass or bottle'**
  String get editContainer;

  /// No description provided for @deleteContainer.
  ///
  /// In en, this message translates to:
  /// **'Delete?'**
  String get deleteContainer;

  /// No description provided for @deleteContainerMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? Past entries are kept.'**
  String deleteContainerMessage(String name);

  /// No description provided for @kindGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get kindGlass;

  /// No description provided for @kindBottle.
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get kindBottle;

  /// No description provided for @kindCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get kindCup;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @containerInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a name and a volume between 10 and 5000 ml.'**
  String get containerInvalid;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Hydration calendar'**
  String get calendar;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get monthly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get yearly;

  /// No description provided for @totalConsumed.
  ///
  /// In en, this message translates to:
  /// **'Total consumed'**
  String get totalConsumed;

  /// No description provided for @dailyTarget.
  ///
  /// In en, this message translates to:
  /// **'Daily target'**
  String get dailyTarget;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @completion.
  ///
  /// In en, this message translates to:
  /// **'Completion'**
  String get completion;

  /// No description provided for @completedReminders.
  ///
  /// In en, this message translates to:
  /// **'Completed reminders'**
  String get completedReminders;

  /// No description provided for @skippedReminders.
  ///
  /// In en, this message translates to:
  /// **'Skipped reminders'**
  String get skippedReminders;

  /// No description provided for @entries.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entries;

  /// No description provided for @averageIntake.
  ///
  /// In en, this message translates to:
  /// **'Average intake'**
  String get averageIntake;

  /// No description provided for @completionRate.
  ///
  /// In en, this message translates to:
  /// **'Completion rate'**
  String get completionRate;

  /// No description provided for @bestDay.
  ///
  /// In en, this message translates to:
  /// **'Best day'**
  String get bestDay;

  /// No description provided for @goalDays.
  ///
  /// In en, this message translates to:
  /// **'Goal days'**
  String get goalDays;

  /// No description provided for @averageNote.
  ///
  /// In en, this message translates to:
  /// **'Average is calculated over days with at least one entry.'**
  String get averageNote;

  /// No description provided for @monthlyAverageChart.
  ///
  /// In en, this message translates to:
  /// **'Average daily intake per month'**
  String get monthlyAverageChart;

  /// No description provided for @monthLine.
  ///
  /// In en, this message translates to:
  /// **'{total} · {days} days tracked · {goals} goal days'**
  String monthLine(String total, int days, int goals);

  /// No description provided for @legendLow.
  ///
  /// In en, this message translates to:
  /// **'Below target'**
  String get legendLow;

  /// No description provided for @legendGoal.
  ///
  /// In en, this message translates to:
  /// **'Target reached'**
  String get legendGoal;

  /// No description provided for @noDataForDay.
  ///
  /// In en, this message translates to:
  /// **'No data for this day.'**
  String get noDataForDay;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @guestMode.
  ///
  /// In en, this message translates to:
  /// **'Guest mode'**
  String get guestMode;

  /// No description provided for @guestModeHelp.
  ///
  /// In en, this message translates to:
  /// **'Your data is stored only on this device.'**
  String get guestModeHelp;

  /// No description provided for @cloudNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync is not set up in this build. Everything works offline on this device.'**
  String get cloudNotConfigured;

  /// No description provided for @signInOrCreate.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create account to back up'**
  String get signInOrCreate;

  /// No description provided for @signedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get signedIn;

  /// No description provided for @allSynced.
  ///
  /// In en, this message translates to:
  /// **'All changes backed up'**
  String get allSynced;

  /// No description provided for @pendingChanges.
  ///
  /// In en, this message translates to:
  /// **'{count} changes waiting to sync'**
  String pendingChanges(int count);

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline — will sync automatically later'**
  String get syncOffline;

  /// No description provided for @syncDone.
  ///
  /// In en, this message translates to:
  /// **'Synced: {pushed} sent, {pulled} received'**
  String syncDone(int pushed, int pulled);

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutHelp.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this device; reminders keep working.'**
  String get signOutHelp;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile & target'**
  String get profile;

  /// No description provided for @hydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get hydration;

  /// No description provided for @prescribed.
  ///
  /// In en, this message translates to:
  /// **'prescribed'**
  String get prescribed;

  /// No description provided for @targetChangeNote.
  ///
  /// In en, this message translates to:
  /// **'A new target applies from today. Past days keep the target they had.'**
  String get targetChangeNote;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @privacyAndData.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get privacyAndData;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get exportData;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms & conditions'**
  String get terms;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @eraseAllData.
  ///
  /// In en, this message translates to:
  /// **'Erase all data'**
  String get eraseAllData;

  /// No description provided for @exportIntro.
  ///
  /// In en, this message translates to:
  /// **'Export your records as CSV files you can open in any spreadsheet app.'**
  String get exportIntro;

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get dateRange;

  /// No description provided for @rangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get rangeAll;

  /// No description provided for @rangeLast30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get rangeLast30;

  /// No description provided for @rangeThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get rangeThisMonth;

  /// No description provided for @include.
  ///
  /// In en, this message translates to:
  /// **'Include'**
  String get include;

  /// No description provided for @waterEntries.
  ///
  /// In en, this message translates to:
  /// **'Water entries'**
  String get waterEntries;

  /// No description provided for @dailyTotals.
  ///
  /// In en, this message translates to:
  /// **'Daily totals'**
  String get dailyTotals;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsv;

  /// No description provided for @exportPickOne.
  ///
  /// In en, this message translates to:
  /// **'Select at least one dataset.'**
  String get exportPickOne;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get exportFailed;

  /// No description provided for @deleteAccountExplain.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your Water Reminder account and all data stored in the cloud, then erases this device\'s data and reminders. This cannot be undone.'**
  String get deleteAccountExplain;

  /// No description provided for @eraseExplain.
  ///
  /// In en, this message translates to:
  /// **'This erases all water entries, reminders, history and settings from this device. This cannot be undone.'**
  String get eraseExplain;

  /// No description provided for @exportFirstHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: export your data first if you want to keep a copy.'**
  String get exportFirstHint;

  /// No description provided for @deleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteConfirmWord;

  /// No description provided for @typeToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String typeToConfirm(String word);

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get accountDeleted;

  /// No description provided for @dataErased.
  ///
  /// In en, this message translates to:
  /// **'All data erased'**
  String get dataErased;

  /// No description provided for @deleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete'**
  String get deleteFailed;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @authIntro.
  ///
  /// In en, this message translates to:
  /// **'An account backs up your history and syncs it across your devices. Your existing data on this phone is kept.'**
  String get authIntro;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get passwordTooShort;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @enterEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter your email first.'**
  String get enterEmailFirst;

  /// No description provided for @resetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent.'**
  String get resetEmailSent;

  /// No description provided for @checkEmailToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm your account, then sign in.'**
  String get checkEmailToConfirm;

  /// No description provided for @authPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'We only use your email to sign you in. See the privacy policy.'**
  String get authPrivacyNote;

  /// No description provided for @legalUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: {date}'**
  String legalUpdated(String date);

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Questions? Contact {email}'**
  String contactUs(String email);

  /// No description provided for @ppCollectTitle.
  ///
  /// In en, this message translates to:
  /// **'What we collect'**
  String get ppCollectTitle;

  /// No description provided for @ppCollectBody.
  ///
  /// In en, this message translates to:
  /// **'Water entries, reminder responses and settings you create. Optional profile details (name, age, weight, country, time zone) only if you enter them. If you create an account: your email address. We do not collect location, contacts or advertising identifiers.'**
  String get ppCollectBody;

  /// No description provided for @ppUseTitle.
  ///
  /// In en, this message translates to:
  /// **'How we use it'**
  String get ppUseTitle;

  /// No description provided for @ppUseBody.
  ///
  /// In en, this message translates to:
  /// **'Only to provide the app\'s features: tracking, reminders, reports and — if you sign in — backup and sync between your devices.'**
  String get ppUseBody;

  /// No description provided for @ppStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Where it is stored'**
  String get ppStorageTitle;

  /// No description provided for @ppStorageBody.
  ///
  /// In en, this message translates to:
  /// **'On your device. If you sign in, a copy is stored in our cloud database (Supabase), protected so that only your account can access your records. Sign-in tokens are kept in the device\'s secure storage.'**
  String get ppStorageBody;

  /// No description provided for @ppSharingTitle.
  ///
  /// In en, this message translates to:
  /// **'Sharing'**
  String get ppSharingTitle;

  /// No description provided for @ppSharingBody.
  ///
  /// In en, this message translates to:
  /// **'We never sell your personal or hydration data and do not share it for advertising.'**
  String get ppSharingBody;

  /// No description provided for @ppRightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your choices'**
  String get ppRightsTitle;

  /// No description provided for @ppRightsBody.
  ///
  /// In en, this message translates to:
  /// **'You can use the app without an account, export your data as CSV at any time, and delete your account and all cloud data from Settings → Delete account.'**
  String get ppRightsBody;

  /// No description provided for @ppMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Not medical advice'**
  String get ppMedicalTitle;

  /// No description provided for @ppMedicalBody.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder is a habit tracker, not a medical device, and does not provide medical recommendations.'**
  String get ppMedicalBody;

  /// No description provided for @ppChildrenTitle.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get ppChildrenTitle;

  /// No description provided for @ppChildrenBody.
  ///
  /// In en, this message translates to:
  /// **'The app is not directed at children under 13 and accounts should be created by an adult.'**
  String get ppChildrenBody;

  /// No description provided for @usageStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Share anonymous usage stats'**
  String get usageStatsTitle;

  /// No description provided for @usageStatsBody.
  ///
  /// In en, this message translates to:
  /// **'Once a day: a random ID, app version, language and country. Never your name, email or water data. Helps us know how many people use the app.'**
  String get usageStatsBody;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available: v{version}'**
  String updateAvailableTitle(String version);

  /// No description provided for @updateAvailableBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Water Reminder is ready. Download and install it — your data stays on your phone.'**
  String get updateAvailableBody;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkForUpdates;

  /// No description provided for @upToDate.
  ///
  /// In en, this message translates to:
  /// **'You have the latest version.'**
  String get upToDate;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check for updates. Check your internet connection.'**
  String get updateCheckFailed;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link.'**
  String get couldNotOpenLink;

  /// No description provided for @ppStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Anonymous usage statistics'**
  String get ppStatsTitle;

  /// No description provided for @ppStatsBody.
  ///
  /// In en, this message translates to:
  /// **'If enabled (Settings → Privacy & data), once a day the app sends a random install ID that is not linked to you or your account, plus the app version, platform, language and country from your phone settings. It is used only to count how many people use the app. Turning it off deletes this record.'**
  String get ppStatsBody;

  /// No description provided for @ppUpdatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Update checks'**
  String get ppUpdatesTitle;

  /// No description provided for @ppUpdatesBody.
  ///
  /// In en, this message translates to:
  /// **'On Android the app checks GitHub (github.com) for a newer version about twice a day. No personal data is sent; GitHub sees a normal web request.'**
  String get ppUpdatesBody;

  /// No description provided for @tcUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Using Water Reminder'**
  String get tcUseTitle;

  /// No description provided for @tcUseBody.
  ///
  /// In en, this message translates to:
  /// **'Water Reminder is provided free of charge for personal use. Do not misuse the service or attempt to access other users\' data.'**
  String get tcUseBody;

  /// No description provided for @tcMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Health disclaimer'**
  String get tcMedicalTitle;

  /// No description provided for @tcMedicalBody.
  ///
  /// In en, this message translates to:
  /// **'Targets and reminders are set by you. The app does not diagnose, treat or give medical advice. Follow your doctor\'s guidance.'**
  String get tcMedicalBody;

  /// No description provided for @tcAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get tcAccountTitle;

  /// No description provided for @tcAccountBody.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for keeping your password safe. You may delete your account at any time.'**
  String get tcAccountBody;

  /// No description provided for @tcLiabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get tcLiabilityTitle;

  /// No description provided for @tcLiabilityBody.
  ///
  /// In en, this message translates to:
  /// **'Reminders depend on your phone\'s notification and battery settings; we cannot guarantee delivery of every notification.'**
  String get tcLiabilityBody;

  /// No description provided for @tcChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get tcChangesTitle;

  /// No description provided for @tcChangesBody.
  ///
  /// In en, this message translates to:
  /// **'We may update these terms; significant changes will be shown in the app.'**
  String get tcChangesBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
