import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../notifications/alarm_window.dart';
import '../../../notifications/local_notification_gateway.dart';
import '../../../routing/app_router.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';
import 'widgets/alarm_ring_view.dart';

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
    return AlarmRingView(
      title: l.testAlarmNotifTitle,
      subtitle: l.testAlarmNotifBody,
      primaryLabel: l.stop,
      primaryIcon: Icons.stop_circle_outlined,
      onPrimary: _stop,
    );
  }
}
