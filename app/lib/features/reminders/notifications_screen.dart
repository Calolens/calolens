import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/phone_settings.dart';
import '../../core/reminders.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/fold.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import 'notices.dart';
import 'reminder_facts.dart';
import 'reminder_keeper.dart' show reminderName;

final _factsProvider = FutureProvider.autoDispose<ReminderFacts>(
  (ref) =>
      loadReminderFacts(ref.watch(databaseProvider), ref.watch(todayProvider)),
);

/// Switches a kind of reminder. The phone asks once whether the app may show
/// messages. Returns false when it may not, and the switch then stays off.
Future<bool> turnReminder(
  WidgetRef ref,
  ReminderKind kind, {
  required bool on,
}) async {
  final notices = ref.read(noticesProvider);
  final settings = ref.read(settingsProvider.notifier);
  final today = ref.read(todayProvider);
  if (on) {
    try {
      if (!await notices.allowed() && !await notices.ask()) return false;
    } on Object {
      return false;
    }
  }
  await settings.change(
    (s) => s.copyWith(
      reminders: s.reminders.turn(kind, on: on, today: on ? today : null),
    ),
  );
  return true;
}

/// The page with every reminder and its time.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  late final AppLifecycleListener _life;

  /// Until the phone has answered, nothing is said about it.
  bool _allowed = true, _exact = true;
  bool _refused = false, _help = false;

  @override
  void initState() {
    super.initState();
    // Someone may come back from the phone's settings.
    _life = AppLifecycleListener(onResume: _look);
    _look();
  }

  @override
  void dispose() {
    _life.dispose();
    super.dispose();
  }

  Future<void> _look() async {
    final notices = ref.read(noticesProvider);
    try {
      final allowed = await notices.allowed(), exact = await notices.exact();
      if (!mounted) return;
      setState(() {
        _allowed = allowed;
        _exact = exact;
        if (allowed) _refused = false;
      });
    } on Object {
      // The page then only has its switches.
    }
  }

  Future<void> _turn(ReminderKind kind, bool on) async {
    final done = await turnReminder(ref, kind, on: on);
    if (!done) Feel.stop();
    if (!mounted) return;
    setState(() => _refused = !done);
    if (done && on && kind == ReminderKind.rest && !_exact) await _askExact();
    await _look();
  }

  Future<void> _askExact() async {
    try {
      await ref.read(noticesProvider).askExact();
    } on Object {
      // The row still says what is missing.
    }
    await _look();
  }

  Future<void> _test() async {
    final l = context.l;
    try {
      await ref
          .read(noticesProvider)
          .show(
            Notice(
              id: testNoticeId,
              kind: null,
              title: l.remindTestTitle,
              body: l.remindTestBody,
              channel: l.notifications,
            ),
          );
      Feel.success();
    } on Object {
      Feel.stop();
      if (mounted) setState(() => _refused = true);
    }
  }

  Future<void> _openSettings() async {
    try {
      await ref.read(noticesProvider).openSettings();
    } on Object {
      await openPhoneSettings();
    }
  }

  void _change(ReminderSettings Function(ReminderSettings) f) => ref
      .read(settingsProvider.notifier)
      .change((s) => s.copyWith(reminders: f(s.reminders)))
      .ignore();

  Future<void> _pick(
    String name,
    String title,
    int now, {
    bool learned = false,
  }) async {
    final chosen = await showAppSheet<int>(
      context,
      title: title,
      builder: (_) => _TimeSheet(now, learned: learned),
    );
    if (chosen == null || !mounted) return;
    _change((r) => chosen < 0 ? r.forget(name) : r.move(name, chosen));
  }

  String _clock(int minutes) =>
      context.l.time(DateTime(2000, 1, 1, minutes ~/ 60, minutes % 60));

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final s = ref.watch(settingsProvider.select((s) => s.reminders));
    final facts = ref.watch(_factsProvider).value;
    final blocked = _refused || !_allowed && s.on.isNotEmpty;

    Widget block(
      ReminderKind kind,
      IconData icon,
      String note,
      List<Widget> inside,
    ) {
      final on = s.on.contains(kind);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SwitchRow(
            icon: context.wide ? icon : null,
            title: reminderName(l, kind),
            note: note,
            value: on,
            onChanged: (v) => _turn(kind, v),
          ),
          Fold(
            child: !on || inside.isEmpty
                ? null
                : Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: Gap.x18,
                      top: Gap.x4,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: Gap.x4,
                      children: inside,
                    ),
                  ),
          ),
        ],
      );
    }

    /// The one time of a kind.
    Widget at(ReminderKind kind) {
      final time = s.at[kind.name] ?? ReminderSettings.usual[kind.name]!;
      return RowTile(
        color: Hue.white,
        title: l.remindAt(_clock(time)),
        trailing: const Icon(AppIcons.edit, size: 18),
        onTap: () => _pick(kind.name, reminderName(l, kind), time),
      );
    }

    return AppPage(
      title: l.notifications,
      children: [
        Text(l.notificationsIntro, style: context.text.bodyMedium),
        Fold(
          child: !blocked
              ? null
              : Padding(
                  padding: const EdgeInsets.only(top: Gap.x18),
                  child: Semantics(
                    liveRegion: true,
                    child: AskBox.problem(
                      l.remindBlocked,
                      actions: [
                        FilledButton(
                          onPressed: _openSettings,
                          child: PillLabel(
                            AppIcons.settings,
                            l.openPhoneSettings,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
        const SizedBox(height: Gap.x26),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x7,
          children: [
            block(ReminderKind.meals, AppIcons.food, l.remindMealsNote, [
              for (final slot in ReminderSettings.meals)
                _meal(s, facts ?? const ReminderFacts(), slot),
            ]),
            block(
              ReminderKind.workout,
              AppIcons.protein,
              facts != null && facts.workoutDays == 0
                  ? l.remindNoPlan
                  : l.remindWorkoutNote,
              [at(ReminderKind.workout)],
            ),
            block(ReminderKind.rest, AppIcons.timer, l.remindRestNote, [
              if (!_exact)
                AskBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x13,
                    children: [
                      SignedLine(AppIcons.info, l.remindRestOpen),
                      FilledButton(
                        onPressed: _askExact,
                        child: Text(l.remindAllow),
                      ),
                    ],
                  ),
                ),
            ]),
            block(ReminderKind.weight, AppIcons.scales, l.remindWeightNote, [
              at(ReminderKind.weight),
            ]),
            block(ReminderKind.checkIn, AppIcons.goal, l.remindCheckInNote, [
              at(ReminderKind.checkIn),
            ]),
            block(ReminderKind.backup, AppIcons.lock, l.remindBackupNote, [
              at(ReminderKind.backup),
            ]),
          ],
        ),
        Fold(
          child: s.on.isEmpty
              ? null
              : Padding(
                  padding: const EdgeInsets.only(top: Gap.x26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x13,
                    children: [
                      OutlinedButton(
                        onPressed: _test,
                        child: PillLabel(AppIcons.bell, l.remindTest),
                      ),
                      AccordionRow(
                        title: l.remindMissing,
                        open: _help,
                        onToggle: () => setState(() => _help = !_help),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: Gap.x13,
                          children: [
                            Text(
                              l.remindMissingBody,
                              style: context.text.bodyMedium,
                            ),
                            OutlinedButton(
                              onPressed: openPhoneSettings,
                              child: Text(l.openPhoneSettings),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  /// A meal with its time and its own switch.
  Widget _meal(ReminderSettings s, ReminderFacts facts, MealSlot slot) {
    final l = context.l, chosen = s.at.containsKey(slot.name);
    final time = mealTime(s, facts, slot);
    final on = !s.quiet.contains(slot);
    // Without a habit yet, the time is only a first guess.
    final learned =
        !chosen && time != null && time != ReminderSettings.usual[slot.name];
    return RowTile(
      color: Hue.white,
      title: l.slot(slot),
      note: time == null
          ? l.remindNever
          : learned
          ? l.remindUsual(_clock(time))
          : l.remindAt(_clock(time)),
      onTap: () => _pick(
        slot.name,
        l.slot(slot),
        time ?? ReminderSettings.usual[slot.name]!,
        learned: chosen,
      ),
      trailing: Semantics(
        label: l.slot(slot),
        child: Switch(
          value: on,
          onChanged: (v) {
            Feel.select();
            _change((r) => r.turnMeal(slot, on: v));
          },
        ),
      ),
    );
  }
}

/// Changes a time in steps of five minutes. Holding a side keeps counting.
class _TimeSheet extends StatefulWidget {
  const _TimeSheet(this.minutes, {required this.learned});

  final int minutes;

  /// Offers the way back to the usual time.
  final bool learned;

  @override
  State<_TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<_TimeSheet> {
  static const _day = 24 * 60;
  late int _at = widget.minutes;

  bool _step({required bool up}) {
    // On a round time first, and round the clock.
    final next = up ? _at - _at % 5 + 5 : _at - (_at % 5 == 0 ? 5 : _at % 5);
    setState(() => _at = next % _day);
    Feel.step(up: up);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final time = l.time(DateTime(2000, 1, 1, _at ~/ 60, _at % 60));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x13,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Hue.plaster,
            borderRadius: Radii.input,
          ),
          padding: const EdgeInsets.all(Gap.x4),
          child: Row(
            children: [
              HoldButton(
                icon: AppIcons.remove,
                label: l.timeEarlier,
                onStep: () => _step(up: false),
              ),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    time,
                    textAlign: TextAlign.center,
                    style: CountTo.figures(context.text.headlineSmall),
                  ),
                ),
              ),
              HoldButton(
                icon: AppIcons.add,
                label: l.timeLater,
                onStep: () => _step(up: true),
              ),
            ],
          ),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _at),
          child: Text(l.save),
        ),
        if (widget.learned)
          OutlinedButton(
            onPressed: () => Navigator.pop(context, -1),
            child: Text(l.remindFollow),
          ),
      ],
    );
  }
}

/// The switch on the start pages.
class MealReminderSwitch extends ConsumerWidget {
  const MealReminderSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => SwitchRow(
    icon: AppIcons.bell,
    title: context.l.startRemind,
    value: ref.watch(
      settingsProvider.select(
        (s) => s.reminders.on.contains(ReminderKind.meals),
      ),
    ),
    onChanged: (on) async {
      if (!await turnReminder(ref, ReminderKind.meals, on: on)) Feel.stop();
    },
  );
}
