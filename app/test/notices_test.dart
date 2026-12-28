import 'package:calolens/core/reminders.dart';
import 'package:calolens/features/reminders/notices.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

/// What the app asks of the phone when its reminders change.
void main() {
  final messages =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('dexterous.com/flutter/local_notifications');

  late Map<int, String> phone;
  late List<String> asked;
  late bool exact;

  setUp(() {
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    phone = {};
    asked = [];
    exact = true;
    messages.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'canScheduleExactNotifications':
          return exact;
        case 'pendingNotificationRequests':
          return [
            for (final id in phone.keys)
              {'id': id, 'title': '', 'body': '', 'payload': ''},
          ];
        case 'zonedSchedule':
          final a = call.arguments as Map;
          final how = (a['platformSpecifics'] as Map)['scheduleMode'];
          phone[a['id'] as int] = '$how';
          asked.add('set ${a['id']}');
        case 'cancel':
          final id = (call.arguments as Map)['id'] as int;
          phone.remove(id);
          asked.add('cancel $id');
        default:
          asked.add(call.method);
      }
      return null;
    });
  });

  final day = DateTime.now().add(const Duration(days: 1));
  Notice notice(int id, {String title = 'Lunch', ReminderKind? kind}) => Notice(
    id: id,
    kind: kind ?? ReminderKind.meals,
    title: title,
    body: '',
    channel: 'Meals',
    at: day.add(Duration(hours: id)),
  );

  test('what stays the same is never taken away or set again', () async {
    final notices = PhoneNotices();
    await notices.plan([notice(1), notice(2), notice(3)]);
    expect(asked, ['set 1', 'set 2', 'set 3']);
    asked.clear();

    await notices.plan([notice(1), notice(2), notice(3)]);
    expect(asked, isEmpty);

    // One is logged, one has other words, one is new.
    await notices.plan([notice(2, title: 'Dinner'), notice(3), notice(4)]);
    expect(asked, ['cancel 1', 'set 2', 'set 4']);
    expect(phone.keys, unorderedEquals([2, 3, 4]));
  });

  test('a new start of the app sets them in place, without a gap', () async {
    await PhoneNotices().plan([notice(1), notice(2)]);
    asked.clear();
    await PhoneNotices().plan([notice(1), notice(2)]);
    expect(asked, ['set 1', 'set 2']);
  });

  test('one that the phone has lost comes back', () async {
    final notices = PhoneNotices();
    await notices.plan([notice(1), notice(2)]);
    phone.remove(1);
    asked.clear();
    await notices.plan([notice(1), notice(2)]);
    expect(asked, ['set 1']);
  });

  test('without exact times all are set again, but no rest', () async {
    final notices = PhoneNotices();
    final all = [notice(1), notice(2, kind: ReminderKind.rest)];
    await notices.plan(all);
    final exactly = phone[1];
    expect(phone.keys, [1, 2]);
    exact = false;
    asked.clear();
    await notices.plan(all);
    expect(asked, ['cancel 2', 'set 1']);
    expect(phone[1], isNot(exactly));
  });

  test('with everything off nothing stays, and the past is left out', () async {
    final notices = PhoneNotices();
    await notices.plan([
      notice(1),
      Notice(
        id: 9,
        kind: ReminderKind.meals,
        title: '',
        body: '',
        channel: '',
        at: DateTime.now().subtract(const Duration(seconds: 1)),
      ),
    ]);
    expect(phone.keys, [1]);
    await notices.plan(const []);
    expect(phone, isEmpty);
  });
}
