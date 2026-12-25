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

/// One week at a time. Swipe for earlier weeks, tap for a day. A dot marks
/// the days with something logged.
class WeekStrip extends ConsumerStatefulWidget {
  const WeekStrip(this.day, {super.key});

  final DateTime day;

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
      height: 72,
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
            ),
          ),
        ),
      ),
    ),
  );
}

class _Week extends ConsumerWidget {
  const _Week(this.monday, {required this.selected});

  final DateTime monday;
  final DateTime selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, c = context.colors;
    final logged = ref.watch(_weekProvider(monday)).value ?? const {};
    final today = dayKey(DateTime.now());
    final letter = DateFormat.E(l.localeName);
    return Row(
      children: [
        for (final d in [for (var i = 0; i < 7; i++) addDays(monday, i)])
          Expanded(
            child: Builder(
              builder: (context) {
                final key = dayKey(d), on = key == dayKey(selected);
                final future = key.compareTo(today) > 0;
                final has = logged.containsKey(key);
                final name = DateFormat('EEEE d MMMM', l.localeName).format(d);
                return Semantics(
                  button: true,
                  enabled: !future,
                  selected: on,
                  label: has ? l.dayLogged(name) : name,
                  excludeSemantics: true,
                  onTap: future ? null : () => _go(ref, d),
                  child: Pressable(
                    borderRadius: Radii.field,
                    onTap: future ? null : () => _go(ref, d),
                    child: AnimatedContainer(
                      duration: Motion.of(context, Motion.quick),
                      height: 72,
                      decoration: BoxDecoration(
                        color: on ? c.primary : Colors.transparent,
                        borderRadius: Radii.field,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4,
                        children: [
                          Text(
                            letter.format(d),
                            style: context.text.labelSmall?.copyWith(
                              color: on ? c.onPrimary : c.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            '${d.day}',
                            style: context.text.labelLarge?.copyWith(
                              color: on
                                  ? c.onPrimary
                                  : future
                                  ? c.onSurfaceVariant.withValues(alpha: 0.55)
                                  : c.onSurface,
                            ),
                          ),
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: !has
                                  ? Colors.transparent
                                  : on
                                  ? c.onPrimary
                                  : c.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  static void _go(WidgetRef ref, DateTime d) {
    Feel.select();
    ref.read(selectedDayProvider.notifier).set(d);
  }
}
