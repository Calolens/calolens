import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import 'day_parts.dart';

DateTime _monday(DateTime d) => addDays(d, 1 - d.weekday);

/// One week at a time, and a small chart of it: each day is a glass that fills
/// towards the goal. A tap chooses a day. A swipe chooses the same day of
/// another week, so that the strip and the title always agree.
class WeekStrip extends ConsumerStatefulWidget {
  const WeekStrip(this.day, {super.key});

  final DateTime day;

  static const height = 110.0;

  @override
  ConsumerState<WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends ConsumerState<WeekStrip> {
  late final _pages = PageController(initialPage: _pageOf(widget.day));

  /// How many moves of its own the strip is making. A finger makes the others.
  int _moves = 0;

  /// Weeks before this one.
  static int _pageOf(DateTime d) =>
      // Hours, because a day can have 23 or 25 of them.
      (_monday(today).difference(_monday(d)).inHours / 24 / 7).round();

  void _choose(DateTime d) => ref.read(selectedDayProvider.notifier).set(d);

  void _turned(int page) {
    if (_moves > 0 || page == _pageOf(widget.day)) return;
    final d = addDays(_monday(today), widget.day.weekday - 1 - 7 * page);
    Feel.select();
    _choose(d.isAfter(today) ? today : d);
  }

  Future<void> _show(int page) async {
    final from = _pages.page!.round();
    _moves++;
    if (MediaQuery.disableAnimationsOf(context)) {
      _pages.jumpToPage(page);
    } else {
      // A far week comes from next door, not past all the weeks between.
      if ((page - from).abs() > 1) _pages.jumpToPage(page + (from - page).sign);
      await _pages.animateToPage(
        page,
        duration: Motion.move,
        curve: Motion.curve,
      );
    }
    _moves--;
    // A finger may have stopped it on the way.
    if (mounted) _turned(_pages.page!.round());
  }

  @override
  void didUpdateWidget(WeekStrip old) {
    super.didUpdateWidget(old);
    if (old.day == widget.day || !_pages.hasClients) return;
    final to = _pageOf(widget.day);
    if (_moves > 0 || _pages.page?.round() != to) _show(to);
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
          maxWidth: box.maxWidth + Gap.x18,
          child: PageView.builder(
            controller: _pages,
            reverse: true,
            onPageChanged: _turned,
            itemBuilder: (_, page) => _week(addDays(_monday(today), -7 * page)),
          ),
        ),
      ),
    ),
  );

  Widget _week(DateTime monday) => DaysBuilder(
    from: monday,
    to: addDays(monday, 6),
    builder: (info) => Row(
      children: [
        for (var i = 0; i < 7; i++)
          Expanded(child: _day(addDays(monday, i), info(addDays(monday, i)))),
      ],
    ),
  );

  /// One day: its letter, how much was eaten, and the date.
  Widget _day(DateTime d, DayInfo info) {
    final on = d == widget.day;
    return DayButton(
      day: d,
      on: on,
      words: info.words,
      onChoose: _choose,
      child: SizedBox(
        height: WeekStrip.height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // The hanging letters of Urdu need more of the height.
          spacing: context.text.bodySmall!.height! > 1.5 ? Gap.x4 : Gap.x7,
          children: [
            Text(
              DateFormat.EEEEE(context.l.localeName).format(d),
              style: context.text.bodySmall,
            ),
            DayGlass(
              info.level,
              size: const Size(24, Gap.x35),
              ink: d.isAfter(today) ? Hue.ash : null,
            ),
            DayNumber(d, on: on, style: context.text.labelMedium),
          ],
        ),
      ),
    );
  }
}
