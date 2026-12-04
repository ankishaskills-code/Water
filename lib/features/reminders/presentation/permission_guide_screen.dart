import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/theme/app_theme.dart';
import '../../../notifications/local_notification_gateway.dart';
import '../../../services/app_coordinator.dart';
import '../../../services/reminder/notification_texts.dart';
import '../../../shared/providers.dart';
import '../../../shared/widgets/common.dart';

final _capsProvider =
    FutureProvider.autoDispose<(NotificationCapabilities?, bool?, int?)>((
      ref,
    ) async {
      final gw = ref.watch(notificationGatewayProvider);
      if (gw is! LocalNotificationGateway) return (null, null, null);
      // Each check is independent: one failing or hanging on a particular
      // phone must not hide the rest of the guide (or the test alarm).
      Future<T?> safe<T>(Future<T> Function() f) async {
        try {
          return await f().timeout(const Duration(seconds: 4));
        } catch (_) {
          return null;
        }
      }

      final caps = await safe(gw.capabilities);
      final batteryOk = Platform.isAndroid
          ? await safe(() => Permission.ignoreBatteryOptimizations.isGranted)
          : null;
      return (caps, batteryOk, await safe(gw.scheduledReminderCount));
    });

/// Step-by-step guide that checks the real permission state and links to the
/// relevant system settings. Reminders only work reliably when these are set.
class PermissionGuideScreen extends ConsumerWidget {
  const PermissionGuideScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final caps = ref.watch(_capsProvider);
    final gw = ref.read(notificationGatewayProvider);

    Future<void> refresh() async {
      ref.invalidate(_capsProvider);
      await ref.read(appCoordinatorProvider).afterLocalChange();
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.permissionGuideTitle)),
      body: Builder(
        builder: (context) {
          final (c, battery, alarms) = caps.value ?? (null, null, null);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(l.permissionGuideIntro),
              const SizedBox(height: 16),
              if (gw is LocalNotificationGateway) ...[
                _Step(
                  ok: alarms == null ? null : alarms > 0,
                  title: l.testAlarmTitle,
                  body: [
                    l.testAlarmBody,
                    if (alarms != null)
                      alarms > 0
                          ? l.alarmsScheduled(alarms)
                          : l.noAlarmsScheduled,
                  ].join('\n\n'),
                  action: l.testAlarmButton,
                  alwaysShowAction: true,
                  onTap: () async {
                    final texts = NotificationTexts.of(
                      ref.read(preferencesProvider).value?.localeCode ??
                          'system',
                    );
                    await gw.scheduleTestAlarm(
                      title: l.testAlarmNotifTitle,
                      body: l.testAlarmNotifBody,
                      stopLabel: l.stop,
                      channelName: texts.channelName,
                      channelDescription: texts.channelDescription,
                      soundUri: ref
                          .read(preferencesProvider)
                          .value
                          ?.alarmSoundUri,
                    );
                    if (context.mounted) context.toast(l.testAlarmScheduled);
                  },
                ),
              ],
              _Step(
                ok: c?.notificationsEnabled,
                title: l.stepNotificationsTitle,
                body: l.stepNotificationsBody,
                action: l.allow,
                onTap: () async {
                  if (gw is LocalNotificationGateway) {
                    final granted = await gw.requestPermission();
                    if (!granted) await openAppSettings();
                  }
                  await refresh();
                },
              ),
              if (Platform.isAndroid) ...[
                _Step(
                  ok: c?.exactAlarmsAllowed,
                  title: l.stepExactTitle,
                  body: l.stepExactBody,
                  action: l.allow,
                  onTap: () async {
                    if (gw is LocalNotificationGateway) {
                      await gw.requestExactAlarms();
                    }
                    await refresh();
                  },
                ),
                _Step(
                  ok: null,
                  title: l.stepFullScreenTitle,
                  body: l.stepFullScreenBody,
                  action: l.openSettings,
                  onTap: () async {
                    if (gw is LocalNotificationGateway) {
                      await gw.requestFullScreenAlarms();
                    }
                    await refresh();
                  },
                ),
                _Step(
                  ok: battery,
                  title: l.stepBatteryTitle,
                  body: l.stepBatteryBody,
                  action: l.openSettings,
                  // Only the status is checked (no restricted permission is
                  // requested); the user changes it in the app's settings.
                  onTap: () async {
                    await openAppSettings();
                    await refresh();
                  },
                ),
                _Step(
                  ok: null,
                  title: l.stepOemTitle,
                  body: l.stepOemBody,
                  action: l.openSettings,
                  onTap: () async {
                    await openAppSettings();
                  },
                ),
              ],
              if (Platform.isIOS)
                _Step(
                  ok: null,
                  title: l.stepFocusTitle,
                  body: l.stepFocusBody,
                  action: l.openSettings,
                  onTap: openAppSettings,
                ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: refresh,
                icon: const Icon(Icons.refresh),
                label: Text(l.recheck),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.ok,
    required this.title,
    required this.body,
    this.action,
    this.onTap,
    this.alwaysShowAction = false,
  });
  final bool alwaysShowAction;
  final bool? ok;
  final String title;
  final String body;
  final String? action;
  final Future<void> Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (ok) {
      true => (Icons.check_circle, AppColors.success),
      false => (Icons.error_outline, AppColors.warning),
      null => (Icons.info_outline, AppColors.waterBlue),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(body),
              if (action != null &&
                  onTap != null &&
                  (ok != true || alwaysShowAction)) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonal(
                    onPressed: onTap,
                    child: Text(action!),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
