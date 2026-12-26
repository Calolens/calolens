import 'package:intl/intl.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/controls.dart';
import 'day_parts.dart';

/// A month to choose a day from. One tap chooses it and closes the sheet.
Future<DateTime?> showCalendar(BuildContext context, DateTime day) =>
    showAppSheet<DateTime>(
      context,
      title: context.l.chooseDay,
      action: Builder(
        builder: (sheet) => OutlinedButton(
          style: smallPill,
          onPressed: () => Navigator.pop(sheet, today),
          child: Text(sheet.l.today),
        ),
      ),
      builder: (_) => _Calendar(day),
    );

class _Calendar extends StatefulWidget {
  const _Calendar(this.day);

  final DateTime day;

  @override
  State<_Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<_Calendar> {
  static const _row = Gap.x55;

  /// Months before this one.
  late int _page =
      (today.year - widget.day.year) * 12 + today.month - widget.day.month;
  late final _pages = PageController(initialPage: _page);

  void _go(int page) => MediaQuery.disableAnimationsOf(context)
      ? _pages.jumpToPage(page)
      : _pages.animateToPage(page, duration: Motion.move, curve: Motion.curve);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, names = MaterialLocalizations.of(context);
    return Column(
      children: [
        // Wider by the unseen edge of the circles, which then stand on the
        // margin.
        LayoutBuilder(
          builder: (context, box) => OverflowBox(
            fit: OverflowBoxFit.deferToChild,
            maxWidth: box.maxWidth + 2 * CircleButton.inset,
            child: Row(
              spacing: Gap.x9,
              children: [
                CircleButton(
                  icon: AppIcons.chevronLeft,
                  label: names.previousMonthTooltip,
                  onTap: () => _go(_page + 1),
                ),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        DateFormat(
                          'MMMM y',
                          l.localeName,
                        ).format(DateTime(today.year, today.month - _page)),
                        style: context.text.titleLarge,
                      ),
                    ),
                  ),
                ),
                CircleButton(
                  icon: AppIcons.chevronRight,
                  label: names.nextMonthTooltip,
                  onTap: _page == 0 ? null : () => _go(_page - 1),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Gap.x13),
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: SizedBox(
            height: Gap.x31 + 6 * _row,
            // Wider than the text of the sheet, so that the first date stands
            // below the title and a day is wide enough for a finger.
            child: LayoutBuilder(
              builder: (context, box) => OverflowBox(
                maxWidth: box.maxWidth + 2 * Gap.x13,
                child: PageView.builder(
                  controller: _pages,
                  reverse: true,
                  onPageChanged: (p) {
                    Feel.select();
                    setState(() => _page = p);
                  },
                  itemBuilder: (_, page) =>
                      _month(DateTime(today.year, today.month - page)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _month(DateTime first) {
    final monday = addDays(first, 1 - first.weekday);
    return DaysBuilder(
      from: first,
      to: DateTime(first.year, first.month + 1, 0),
      builder: (info) => Column(
        children: [
          SizedBox(
            height: Gap.x31,
            child: Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: ExcludeSemantics(
                      child: Text(
                        DateFormat.EEEEE(context.l.localeName)
                            .format(addDays(monday, i)),
                        textAlign: TextAlign.center,
                        style: context.text.bodySmall,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          for (var week = 0; week < 6; week++)
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: switch (addDays(monday, week * 7 + i)) {
                      final d when d.month == first.month => _day(d, info(d)),
                      _ => const SizedBox(height: _row),
                    },
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _day(DateTime d, DayInfo info) {
    final on = d == widget.day;
    return DayButton(
      day: d,
      on: on,
      words: info.words,
      onChoose: (d) => Navigator.pop(context, d),
      child: SizedBox(
        height: _row,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: Gap.x4,
          children: [
            DayNumber(d, on: on, style: context.text.titleMedium),
            // Days to come keep the place of the dot.
            d.isAfter(today)
                ? const SizedBox(height: Gap.x13)
                : DayGlass(
                    info.level,
                    size: const Size.square(Gap.x13),
                    ink: info.level == null ? Hue.slate : null,
                  ),
          ],
        ),
      ),
    );
  }
}
