import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../notifications/alarm_window.dart';
import '../../../notifications/local_notification_gateway.dart';
import '../../../routing/app_router.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

/// Shown when the test alarm fires: rings like a real reminder until Stop.
class TestAlarmScreen extends ConsumerStatefulWidget {
  const TestAlarmScreen({super.key});

  @override
  ConsumerState<TestAlarmScreen> createState() => _TestAlarmScreenState();
}

class _TestAlarmScreenState extends ConsumerState<TestAlarmScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final gw = ref.read(notificationGatewayProvider);
      await gw.cancel(LocalNotificationGateway.testAlarmId);
      await AlarmWindow.startRinging(
        soundUri: (await ref.read(profileRepositoryProvider).preferences())
            .alarmSoundUri,
      );
    });
  }

  @override
  void dispose() {
    AlarmWindow.stopRinging();
    super.dispose();
  }

  Future<void> _stop() async {
    await AlarmWindow.release();
    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.waterBlue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.alarm, size: 120, color: Colors.white),
              const SizedBox(height: 24),
              Text(
                l.testAlarmNotifTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l.testAlarmNotifBody,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 64,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.waterBlue,
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onPressed: _stop,
                  icon: const Icon(Icons.stop_circle_outlined, size: 28),
                  label: Text(l.stop),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
