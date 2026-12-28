import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../core/phone_settings.dart';
import '../../core/reminders.dart';

/// One message for the phone to show, with its words.
@immutable
class Notice {
  const Notice({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.channel,
    this.at,
    this.slot,
    this.buttons = const {},
  });

  final int id;

  /// Null for the test.
  final ReminderKind? kind;
  final String title, body;

  /// The name of its group in the phone's settings.
  final String channel;

  /// Null to show it at once.
  final DateTime? at;

  /// The name of the meal.
  final String? slot;

  /// What a button says, by the way to log that it opens.
  final Map<String, String> buttons;

  /// What comes back with a tap. Only what is needed to open the page.
  String get payload => jsonEncode({
    'kind': kind?.name ?? 'test',
    'slot': ?slot,
    if (at case final at?) 'day': '${DateTime(at.year, at.month, at.day)}',
  });
}

/// A message or one of its buttons was tapped.
@immutable
class NoticeTap {
  const NoticeTap(this.kind, {this.slot, this.day, this.button});

  /// Null for anything that this version does not know.
  static NoticeTap? parse(String? payload, String? button) {
    try {
      final m = jsonDecode(payload!) as Map<String, Object?>;
      final kind = ReminderKind.values.asNameMap()[m['kind']];
      return kind == null
          ? null
          : NoticeTap(
              kind,
              slot: m['slot'] as String?,
              day: DateTime.tryParse('${m['day']}'),
              button: button,
            );
    } on Object {
      return null;
    }
  }

  final ReminderKind kind;
  final String? slot, button;
  final DateTime? day;
}

/// The notifications of the phone. Replaced in tests.
abstract class Notices {
  /// Gets ready, and returns the tap that opened the app, if one did.
  Future<NoticeTap?> start(void Function(NoticeTap) onTap);

  /// Whether the phone shows messages of this app.
  Future<bool> allowed();
  Future<bool> ask();

  /// Whether a message may come at an exact second.
  Future<bool> exact();

  /// Opens the page of the phone where that is allowed.
  Future<void> askExact();

  /// Puts [all] in place of everything that was planned.
  Future<void> plan(List<Notice> all);
  Future<void> show(Notice n);

  /// The ids of the messages that can be seen now.
  Future<Set<int>> shown();
  Future<void> remove(int id);

  /// The page of this app's messages in the phone's settings.
  Future<void> openSettings();
}

final noticesProvider = Provider<Notices>((_) => PhoneNotices());

class PhoneNotices implements Notices {
  final _plugin = FlutterLocalNotificationsPlugin();

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation();
  IOSFlutterLocalNotificationsPlugin? get _ios =>
      _plugin.resolvePlatformSpecificImplementation();

  @override
  Future<NoticeTap?> start(void Function(NoticeTap) onTap) async {
    NoticeTap? read(NotificationResponse? r) =>
        r == null ? null : NoticeTap.parse(r.payload, r.actionId);
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notice'),
        // Asked for with the first switch, not at the start.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (r) {
        if (read(r) case final tap?) onTap(tap);
      },
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    return launch?.didNotificationLaunchApp ?? false
        ? read(launch!.notificationResponse)
        : null;
  }

  @override
  Future<bool> allowed() async => _android == null
      ? (await _ios?.checkPermissions())?.isEnabled ?? false
      : await _android!.areNotificationsEnabled() ?? false;

  @override
  Future<bool> ask() async =>
      await (_android != null
          ? _android!.requestNotificationsPermission()
          : _ios?.requestPermissions(alert: true, sound: true)) ??
      false;

  /// Only Android tells an exact time from one that may be late.
  @override
  Future<bool> exact() async => _android == null
      ? true
      : await _android!.canScheduleExactNotifications() ?? false;

  /// The package has a way of its own, but on a phone without that page it
  /// ends the whole app.
  @override
  Future<void> askExact() => askExactTimes();

  @override
  Future<void> plan(List<Notice> all) async {
    await _plugin.cancelAllPendingNotifications();
    var exactly = all.isNotEmpty && await exact();
    for (final n in all) {
      // The moment is fixed, so the zone it is written in does not matter.
      final at = tz.TZDateTime.from(n.at!, tz.UTC);
      Future<void> set(AndroidScheduleMode mode) => _plugin.zonedSchedule(
        id: n.id,
        title: n.title,
        body: n.body,
        payload: n.payload,
        scheduledDate: at,
        notificationDetails: _details(n),
        androidScheduleMode: mode,
      );
      if (exactly) {
        try {
          await set(AndroidScheduleMode.exactAllowWhileIdle);
          continue;
        } on PlatformException {
          // The permission was taken back in between.
          exactly = false;
        }
      }
      // Android may then wait up to an hour while the phone lies unused. A
      // rest that is over so late would only disturb the next set.
      if (n.kind != ReminderKind.rest) {
        await set(AndroidScheduleMode.inexactAllowWhileIdle);
      }
    }
  }

  @override
  Future<void> show(Notice n) => _plugin.show(
    id: n.id,
    title: n.title,
    body: n.body,
    payload: n.payload,
    notificationDetails: _details(n),
  );

  NotificationDetails _details(Notice n) {
    final rest = n.kind == ReminderKind.rest;
    return NotificationDetails(
      android: AndroidNotificationDetails(
        n.kind?.name ?? 'test',
        n.channel,
        importance: rest ? Importance.high : Importance.defaultImportance,
        priority: rest ? Priority.high : Priority.defaultPriority,
        category: rest
            ? AndroidNotificationCategory.alarm
            : AndroidNotificationCategory.reminder,
        // Nobody needs an old one.
        timeoutAfter: rest
            ? const Duration(minutes: 5).inMilliseconds
            : const Duration(hours: 12).inMilliseconds,
        styleInformation: BigTextStyleInformation(n.body),
        actions: [
          for (final b in n.buttons.entries)
            AndroidNotificationAction(b.key, b.value, showsUserInterface: true),
        ],
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }

  @override
  Future<Set<int>> shown() async => {
    for (final n in await _plugin.getActiveNotifications()) ?n.id,
  };

  @override
  Future<void> remove(int id) => _plugin.cancel(id: id);

  @override
  Future<void> openSettings() async {
    await _plugin.openAppNotificationSettings();
  }
}
