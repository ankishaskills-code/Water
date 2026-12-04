import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'routing/app_router.dart';
import 'services/app_coordinator.dart';
import 'shared/providers.dart';

class HydraTrackApp extends ConsumerWidget {
  const HydraTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(preferencesProvider).value;
    final themeMode = switch (prefs?.themeMode) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    final locale = switch (prefs?.localeCode) {
      'en' => const Locale('en'),
      'hi' => const Locale('hi'),
      _ => null,
    };
    return MaterialApp.router(
      title: 'Water Reminder',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: appRouter,
      builder: (context, child) => _LifecycleHost(child: child!),
    );
  }
}

/// Starts the coordinator once and forwards app-resume events, so reminders
/// are reconciled and re-planned (and the cloud synced) whenever the user
/// returns to the app.
class _LifecycleHost extends ConsumerStatefulWidget {
  const _LifecycleHost({required this.child});
  final Widget child;

  @override
  ConsumerState<_LifecycleHost> createState() => _LifecycleHostState();
}

class _LifecycleHostState extends ConsumerState<_LifecycleHost>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(() => ref.read(appCoordinatorProvider).onStart());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(appCoordinatorProvider).onResume();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
