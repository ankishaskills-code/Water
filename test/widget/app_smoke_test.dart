import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydratrack/app.dart';
import 'package:hydratrack/database/app_database.dart';
import 'package:hydratrack/features/profile/data/profile_repository.dart';
import 'package:hydratrack/routing/app_router.dart';
import 'package:hydratrack/shared/providers.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fakes.dart';

/// Boots the real app (router, providers, coordinator, reminder engine) on an
/// in-memory database and a fake notification center.
Future<(AppDatabase, FakeGateway)> _boot(
  WidgetTester tester, {
  bool onboarded = false,
}) async {
  final db = memoryDb();
  final gw = FakeGateway();
  final p = ProfileRepository(db);
  await p.ensureProfile();
  if (onboarded) await p.completeOnboarding();
  // The app has one process-wide router; start each test from the splash.
  appRouter.go(Routes.splash);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        notificationGatewayProvider.overrideWithValue(gw),
      ],
      child: const HydraTrackApp(),
    ),
  );
  await _settle(tester, 20);
  return (db, gw);
}

Future<void> _settle(WidgetTester tester, int frames) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _teardown(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(const SizedBox());
  await _settle(tester, 2);
  final closing = db.close();
  await _settle(tester, 2);
  await closing;
}

void main() {
  // Each test opens its own in-memory database on purpose.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  setUp(() {
    // No platform plugins in widget tests: stub the connectivity stream.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockStreamHandler(
          const EventChannel('dev.fluttercommunity.plus/connectivity_status'),
          MockStreamHandler.inline(
            onListen: (args, sink) => sink.success(['wifi']),
          ),
        );
  });

  testWidgets('first launch: splash routes to onboarding', (tester) async {
    final (db, _) = await _boot(tester);
    expect(find.text('Reminders that wait for you'), findsOneWidget);
    expect(find.text('Continue as guest'), findsOneWidget);
    await _teardown(tester, db);
  });

  testWidgets('dashboard quick add logs real water and reschedules', (
    tester,
  ) async {
    final (db, gw) = await _boot(tester, onboarded: true);
    // Built in the list's cache extent, below the fold until scrolled.
    final quick = find.text('250 ml', skipOffstage: false);
    expect(quick, findsOneWidget);
    await tester.ensureVisible(quick);
    await tester.pump();
    await tester.tap(quick);
    await _settle(tester, 5);
    final rows = await db.select(db.waterLogs).get();
    expect(rows.single.amountMl, 250);
    expect(gw.scheduleCalls, greaterThan(0));
    await _teardown(tester, db);
  });
}
