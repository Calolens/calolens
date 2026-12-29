import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/reminders.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../l10n/app_localizations.dart';
import '../log/log_actions.dart';
import 'notices.dart';
import 'reminder_facts.dart';

/// The words of a reminder. Others can see them on a locked phone, so they
/// name no food, no amount and no weight.
Notice noticeOf(AppLocalizations l, Reminder r) => Notice(
  id: r.id,
  kind: r.kind,
  at: r.at,
  slot: r.slot?.name,
  channel: reminderName(l, r.kind),
  title: switch (r.kind) {
    ReminderKind.meals => l.slot(r.slot!),
    ReminderKind.workout => l.noticeWorkout,
    ReminderKind.rest => l.noticeRest,
    ReminderKind.weight => l.noticeWeight,
    ReminderKind.checkIn => l.noticeCheckIn,
    ReminderKind.backup => l.noticeBackup,
  },
  body: switch (r.kind) {
    ReminderKind.meals => l.noticeMealBody,
    ReminderKind.workout => l.noticeWorkoutBody(r.name ?? ''),
    ReminderKind.rest => l.noticeRestBody,
    ReminderKind.weight => l.noticeWeightBody,
    ReminderKind.checkIn => l.noticeCheckInBody,
    ReminderKind.backup => l.noticeBackupBody,
  },
  buttons: r.kind == ReminderKind.meals
      ? {LogWay.speak.name: l.logSpeak, LogWay.photo.name: l.logPhoto}
      : const {},
);

/// What a switch and its group in the phone's settings are called.
String reminderName(AppLocalizations l, ReminderKind k) => switch (k) {
  ReminderKind.meals => l.remindMeals,
  ReminderKind.workout => l.remindWorkout,
  ReminderKind.rest => l.remindRest,
  ReminderKind.weight => l.remindWeight,
  ReminderKind.checkIn => l.remindCheckIn,
  ReminderKind.backup => l.remindBackup,
};

/// Keeps the reminders of the phone in step with the diary while the app is
/// open, and opens the right page when one is tapped. Nothing runs while the
/// app is closed: the phone only shows what was handed to it.
class ReminderKeeper extends ConsumerStatefulWidget {
  const ReminderKeeper({required this.router, required this.child, super.key});

  final GoRouter router;
  final Widget child;

  @override
  ConsumerState<ReminderKeeper> createState() => _ReminderKeeperState();
}

class _ReminderKeeperState extends ConsumerState<ReminderKeeper> {
  late final AppLifecycleListener _life;
  StreamSubscription<void>? _changes;
  Timer? _wait;

  /// One after the other, so that an old plan never lands on a new one.
  Future<void> _work = Future.value();
  bool _started = false;

  /// Whether the phone may still have something planned.
  bool _planned = false;

  /// The app is in the background, where the end of a rest needs a message.
  bool _away = false;

  bool get _any => ref.read(settingsProvider).reminders.on.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _life = AppLifecycleListener(
      onHide: () {
        _away = true;
        _now();
      },
      onShow: () {
        _away = false;
        _now();
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The first time, and in another language.
    Localizations.localeOf(context);
    _soon();
  }

  @override
  void dispose() {
    _wait?.cancel();
    _changes?.cancel().ignore();
    _life.dispose();
    super.dispose();
  }

  /// Several changes at once, such as a meal and its foods, are one.
  void _soon() {
    _wait?.cancel();
    _wait = null;
    if (!_any && !_planned) return;
    final db = ref.read(databaseProvider);
    _changes ??= db.tableUpdates(reminderTables(db)).listen((_) => _soon());
    _wait = Timer(const Duration(milliseconds: 400), _now);
  }

  void _now() {
    _wait?.cancel();
    if (!_any && !_planned) return;
    _work = _work.then((_) => _sync()).catchError((Object _) {
      // The phone does not take reminders. The Notifications page says so.
    });
  }

  Future<void> _sync() async {
    if (!mounted) return;
    final notices = ref.read(noticesProvider);
    if (!_started) {
      _started = true;
      final tap = await notices.start((t) => _open(t).ignore());
      if (tap != null) _open(tap).ignore();
      if (!mounted) return;
    }
    final settings = ref.read(settingsProvider), s = settings.reminders;
    final db = ref.read(databaseProvider);
    final now = ref.read(clockProvider)(), l = context.l;
    if (s.on.isEmpty) {
      await notices.plan(const []);
      _planned = false;
      return;
    }
    _planned = true;
    final facts = await loadReminderFacts(
      db,
      now,
      lastBackup: settings.lastBackup,
    );
    final rest = _away && s.on.contains(ReminderKind.rest)
        ? await restEnds(db, now, settings.restSeconds)
        : null;
    final all = [
      for (final r in planReminders(s, facts, now)) noticeOf(l, r),
      if (rest != null && await notices.exact())
        Notice(
          id: restNoticeId,
          kind: ReminderKind.rest,
          at: rest,
          channel: l.remindRest,
          title: l.noticeRest,
          body: l.noticeRestBody,
        ),
    ];
    await notices.plan(all);
    await _tidy(notices, facts);
  }

  /// Takes back messages that are no longer true.
  Future<void> _tidy(Notices notices, ReminderFacts facts) async {
    final old = {
      if (!_away) restNoticeId,
      for (final m in facts.meals)
        Reminder(ReminderKind.meals, DateTime.parse(m.day), slot: m.slot).id,
      for (final d in facts.trained)
        Reminder(ReminderKind.workout, DateTime.parse(d)).id,
    };
    // Done since that day, so there is nothing to be reminded of.
    bool done(int id) {
      final was = Reminder.of(id);
      if (was == null) return false;
      bool since(DateTime? d) => d != null && dayKey(d).compareTo(was.$2) >= 0;
      return switch (was.$1) {
        ReminderKind.weight => facts.weighed.any(
          (d) => d.compareTo(was.$2) >= 0,
        ),
        ReminderKind.checkIn => since(facts.checkInSince),
        ReminderKind.backup => since(facts.lastBackup),
        _ => false,
      };
    }

    for (final id in await notices.shown()) {
      if (old.contains(id) || done(id)) await notices.remove(id);
    }
  }

  /// Opens the page of a reminder, also when the tap started the app.
  Future<void> _open(NoticeTap tap) async {
    // The first page has to be there. This also asks for a frame, because none
    // comes by itself while nothing on the page moves.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !ref.read(settingsProvider).onboarded) return;
    final go = widget.router;
    switch (tap.kind) {
      case ReminderKind.workout || ReminderKind.rest:
        final running = await ref.read(trainingProvider).watchRunning().first;
        if (!mounted) return;
        final path = running == null
            ? '/workouts'
            : '/workout/${running.row.id}';
        // The page may be open already.
        if (go.state.uri.path == path) return;
        // It is about today, also when the Diary shows another day.
        ref.read(selectedDayProvider.notifier).today();
        go
          ..go('/')
          ..push<void>(path).ignore();
      case ReminderKind.weight || ReminderKind.checkIn:
        go.go('/trends');
      case ReminderKind.backup:
        go
          ..go('/settings')
          ..push<void>('/backup').ignore();
      case ReminderKind.meals:
        go.go('/');
        // The day of the message, also when it is tapped after midnight.
        if (tap.day case final day?) {
          ref.read(selectedDayProvider.notifier).set(day);
        }
        await WidgetsBinding.instance.endOfFrame;
        final page = go.routerDelegate.navigatorKey.currentContext;
        if (page == null || !page.mounted || !mounted) return;
        final slot = MealSlot.parse(tap.slot ?? '');
        final way = LogWay.values.asNameMap()[tap.button];
        await (way == null
            ? showLogActions(page, ref, slot)
            : startLog(page, ref, slot, way));
    }
  }

  @override
  Widget build(BuildContext context) {
    ref
      ..listen(
        settingsProvider.select((s) => (s.reminders, s.restSeconds)),
        (_, _) => _soon(),
      )
      ..listen(todayProvider, (_, _) => _soon());
    return widget.child;
  }
}
