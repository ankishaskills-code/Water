import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../features/analytics/presentation/analytics_screen.dart';
import '../features/analytics/presentation/calendar_screen.dart';
import '../features/auth/presentation/auth_screen.dart';
import '../features/containers/presentation/container_manager_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/reminders/presentation/permission_guide_screen.dart';
import '../features/reminders/presentation/reminder_action_screen.dart';
import '../features/reminders/presentation/test_alarm_screen.dart';
import '../features/reminders/presentation/reminder_history_screen.dart';
import '../features/reminders/presentation/reminder_settings_screen.dart';
import '../features/settings/presentation/delete_account_screen.dart';
import '../features/settings/presentation/export_screen.dart';
import '../features/settings/presentation/legal_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/water_log/presentation/add_water_screen.dart';
import '../shared/widgets/main_shell.dart';

class Routes {
  Routes._();
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const auth = '/auth';
  static const home = '/home';
  static const analytics = '/analytics';
  static const reminders = '/reminders';
  static const settings = '/settings';
  static const addWater = '/add';
  static const reminderHistory = '/reminders/history';
  static const permissionGuide = '/reminders/setup';
  static const calendar = '/analytics/calendar';
  static const containers = '/settings/containers';
  static const profile = '/settings/profile';
  static const export = '/settings/export';
  static const privacy = '/settings/privacy';
  static const terms = '/settings/terms';
  static const deleteAccount = '/settings/delete';

  static String reminder(String day, int slot) => '/reminder/$day/$slot';
  static const testAlarm = '/alarm-test';
}

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: Routes.splash,
  routes: [
    GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
    GoRoute(
      path: Routes.onboarding,
      builder: (_, _) => const OnboardingScreen(),
    ),
    GoRoute(
      path: Routes.auth,
      builder: (_, s) =>
          AuthScreen(startInSignUp: s.uri.queryParameters['mode'] == 'signup'),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => MainShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.analytics,
              builder: (_, _) => const AnalyticsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.reminders,
              builder: (_, _) => const ReminderSettingsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (_, _) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: Routes.addWater,
      builder: (_, s) => AddWaterScreen(
        editLogId: s.uri.queryParameters['edit'],
        initialAmount: int.tryParse(s.uri.queryParameters['ml'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/reminder/:day/:slot',
      builder: (_, s) => ReminderActionScreen(
        day: s.pathParameters['day']!,
        slot: int.parse(s.pathParameters['slot']!),
        alarm: s.uri.queryParameters['alarm'] == '1',
      ),
    ),
    GoRoute(path: Routes.testAlarm, builder: (_, _) => const TestAlarmScreen()),
    GoRoute(
      path: Routes.reminderHistory,
      builder: (_, _) => const ReminderHistoryScreen(),
    ),
    GoRoute(
      path: Routes.permissionGuide,
      builder: (_, _) => const PermissionGuideScreen(),
    ),
    GoRoute(path: Routes.calendar, builder: (_, _) => const CalendarScreen()),
    GoRoute(
      path: Routes.containers,
      builder: (_, _) => const ContainerManagerScreen(),
    ),
    GoRoute(path: Routes.profile, builder: (_, _) => const ProfileScreen()),
    GoRoute(path: Routes.export, builder: (_, _) => const ExportScreen()),
    GoRoute(
      path: Routes.privacy,
      builder: (_, _) => const LegalScreen(kind: LegalKind.privacy),
    ),
    GoRoute(
      path: Routes.terms,
      builder: (_, _) => const LegalScreen(kind: LegalKind.terms),
    ),
    GoRoute(
      path: Routes.deleteAccount,
      builder: (_, _) => const DeleteAccountScreen(),
    ),
  ],
);
