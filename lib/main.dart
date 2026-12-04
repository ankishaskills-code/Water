import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/config/env.dart';
import 'database/app_database.dart';
import 'features/profile/data/profile_repository.dart';
import 'notifications/local_notification_gateway.dart';
import 'notifications/notification_dispatcher.dart';
import 'notifications/notification_router.dart';
import 'services/reminder/notification_texts.dart';
import 'shared/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase.open();
  final profiles = ProfileRepository(db);
  await profiles.ensureProfile();
  final prefs = await profiles.preferences();
  final schedule = await profiles.schedule();
  final hs = await profiles.hydrationSettings();
  final texts = NotificationTexts.of(prefs.localeCode);

  final gateway = LocalNotificationGateway.instance;
  await gateway.initialize(
    onResponse: NotificationRouter.onForegroundResponse,
    onBackgroundResponse: notificationBackgroundHandler,
    doneLabel: texts.actionDone(hs.reminderAmountMl),
    snoozeLabel: texts.actionSnooze(schedule.snoozeMinutes),
    skipLabel: texts.actionSkip,
  );

  if (Env.isCloudConfigured) {
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabasePublishableKey,
      authOptions: FlutterAuthClientOptions(
        localStorage: SecureSessionStorageHolder.storage,
      ),
    );
  }

  final container = ProviderContainer(
    overrides: [
      databaseProvider.overrideWithValue(db),
      notificationGatewayProvider.overrideWithValue(gateway),
    ],
  );
  NotificationRouter.attach(container);

  // A tap on a notification that launched the app.
  final launch = await gateway.launchDetails();
  if (launch?.didNotificationLaunchApp ?? false) {
    final r = launch!.notificationResponse;
    if (r != null) NotificationRouter.pendingLaunch = r;
  }

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const HydraTrackApp(),
    ),
  );
}
