import 'package:drift/native.dart';
import 'package:hydratrack/database/app_database.dart';
import 'package:hydratrack/services/reminder/notification_gateway.dart';
import 'package:hydratrack/services/reminder/reminder_models.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

class ScheduledFake {
  ScheduledFake(this.n, this.content, this.payload);
  final PlannedNotification n;
  final NotificationContent content;
  final ReminderPayload payload;
}

/// In-memory stand-in for the OS notification center. `fireDue` moves
/// scheduled notifications whose time has come into the "tray", the way the
/// OS would, so tests can exercise repeat / dismiss behaviour end-to-end.
class FakeGateway implements NotificationGateway {
  final Map<int, ScheduledFake> scheduled = {};
  final Map<int, ScheduledFake> tray = {};
  int scheduleCalls = 0;
  int cancelCalls = 0;
  String tz = 'Asia/Kolkata';

  @override
  int budget = 60;

  @override
  int horizonDays = 2;

  @override
  String get timeZoneName => tz;

  @override
  String alertStyle = 'test';

  @override
  Future<List<OsNotification>> pending() async => scheduled.entries
      .map((e) => OsNotification(id: e.key, payload: e.value.payload.encode()))
      .toList();

  @override
  Future<List<OsNotification>> delivered() async => tray.entries
      .map((e) => OsNotification(id: e.key, payload: e.value.payload.encode()))
      .toList();

  @override
  Future<void> schedule(
    PlannedNotification n,
    NotificationContent content,
    ReminderPayload payload,
  ) async {
    scheduleCalls++;
    scheduled[n.id] = ScheduledFake(n, content, payload);
  }

  @override
  Future<void> cancel(int id) async {
    cancelCalls++;
    scheduled.remove(id);
    tray.remove(id);
  }

  /// Simulates the OS firing everything due at [now].
  List<ScheduledFake> fireDue(DateTime now) {
    final due = scheduled.entries
        .where((e) => !e.value.n.fireAt.isAfter(now))
        .toList();
    for (final e in due) {
      scheduled.remove(e.key);
      tray[e.key] = e.value;
    }
    return due.map((e) => e.value).toList();
  }

  /// User swipes a notification away — the app is NOT told (that is exactly
  /// how a dismissal behaves on both platforms for our purposes).
  void dismiss(int id) => tray.remove(id);

  List<PlannedNotification> get sortedScheduled =>
      scheduled.values.map((s) => s.n).toList()
        ..sort((a, b) => a.fireAt.compareTo(b.fireAt));
}
