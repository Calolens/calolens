import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/surfaces.dart';

final _weekProvider = StreamProvider.autoDispose
    .family<Map<String, Nutrients>, DateTime>(
      (ref, monday) =>
          ref.watch(diaryProvider).watchTotals(monday, addDays(monday, 6)),
    );

DateTime _monday(DateTime d) => addDays(d, 1 - d.weekday);

/// One week at a time, and a small chart of it: each day is a glass that fills
/// towards the goal. Swipe for earlier weeks, tap for a day.
class WeekStrip extends ConsumerStatefulWidget {
  const WeekStrip(this.day, {super.key, this.goal});

  final DateTime day;

  /// The daily goal in kcal.
  final double? goal;

  static const height = 110.0;

  @override
  ConsumerState<WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends ConsumerState<WeekStrip> {
  late final _pages = PageController(initialPage: _pageOf(widget.day));

  /// Weeks before this one.
  static int _pageOf(DateTime d) {
    final now = DateTime.now();
    final a = _monday(DateTime(now.year, now.month, now.day));
    // Hours, because a day can have 23 or 25 of them.
    return (a.difference(_monday(d)).inHours / 24 / 7).round();
  }

  @override
  void didUpdateWidget(WeekStrip old) {
    super.didUpdateWidget(old);
    if (old.day == widget.day || !_pages.hasClients) return;
    final to = _pageOf(widget.day);
    if (_pages.page?.round() == to) return;
    MediaQuery.disableAnimationsOf(context)
        ? _pages.jumpToPage(to)
        : _pages.animateToPage(to, duration: Motion.move, curve: Motion.curve);
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.2,
    child: SizedBox(
      height: WeekStrip.height,
      // A little wider than the page text, so that each day is wide enough
      // for a finger on a small phone.
      child: LayoutBuilder(
        builder: (context, box) => OverflowBox(
          maxWidth: box.maxWidth + 16,
          child: PageView.builder(
            controller: _pages,
            reverse: true,
            itemBuilder: (_, page) => _Week(
              addDays(_monday(DateTime.now()), -7 * page),
              selected: widget.day,
              goal: widget.goal,
            ),
          ),
        ),
      ),
    ),
  );
}

class _Week extends ConsumerWidget {
  const _Week(this.monday, {required this.selected, required this.goal});

  final DateTime monday;
  final DateTime selected;
  final double? goal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logged = ref.watch(_weekProvider(monday)).value ?? const {};
    final days = [for (var i = 0; i < 7; i++) addDays(monday, i)];
    // Without a goal the fullest day of the week is a full glass.
    final full =
        goal ??
        [for (final n in logged.values) n.kcal].fold<double>(1, math.max);
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    return Row(
      children: [
        for (final d in days)
          Expanded(
            child: _Day(
              d,
              on: dayKey(d) == dayKey(selected),
              level: switch (logged[dayKey(d)]) {
                null => null,
                final n => hide ? 1 : n.kcal / full,
              },
            ),
          ),
      ],
    );
  }
}

/// One day: its letter, a glass that shows how much was eaten, and the date.
class _Day extends ConsumerWidget {
  const _Day(this.day, {required this.on, required this.level});

  final DateTime day;
  final bool on;

  /// Null when nothing was logged.
  final double? level;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final future = dayKey(day).compareTo(dayKey(DateTime.now())) > 0;
    final name = DateFormat('EEEE d MMMM', l.localeName).format(day);
    void go() {
      Feel.select();
      ref.read(selectedDayProvider.notifier).set(day);
    }

    return Semantics(
      button: true,
      enabled: !future,
      selected: on,
      label: level == null ? name : l.dayLogged(name),
      excludeSemantics: true,
      onTap: future ? null : go,
      child: Pressable(
        borderRadius: Radii.card,
        onTap: future ? null : go,
        child: SizedBox(
          height: WeekStrip.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: Gap.x7,
            children: [
              Text(
                DateFormat.EEEEE(l.localeName).format(day),
                style: context.text.bodySmall,
              ),
              Container(
                width: 24,
                height: Gap.x35,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  color: Hue.white,
                  borderRadius: Radii.nav,
                ),
                foregroundDecoration: BoxDecoration(
                  borderRadius: Radii.nav,
                  border: Border.all(color: future ? Hue.ash : Hue.carbon),
                ),
                alignment: Alignment.bottomCenter,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: (level ?? 0).clamp(0, 1).toDouble()),
                  duration: Motion.of(context, Motion.count),
                  curve: Motion.curve,
                  builder: (_, v, _) => FractionallySizedBox(
                    heightFactor: v,
                    widthFactor: 1,
                    child: const ColoredBox(color: Hue.carbon),
                  ),
                ),
              ),
              AnimatedContainer(
                duration: Motion.of(context, Motion.quick),
                padding: const EdgeInsets.symmetric(
                  horizontal: Gap.x9,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: on ? Hue.carbon : const Color(0x000F0F0F),
                  borderRadius: Radii.nav,
                ),
                child: Text(
                  '${day.day}',
                  style: context.text.labelMedium?.copyWith(
                    color: on
                        ? Hue.white
                        : future
                        ? Hue.ash
                        : Hue.obsidian,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
