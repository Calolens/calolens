import 'dart:math' as math;

import 'package:drift/drift.dart' show ComparableExpr;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../guides/guide.dart';
import '../guides/guide_link.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../log/log_actions.dart';
import 'charts.dart';
import 'check_in_card.dart';
import 'insights.dart';
import '../../widgets/waiting.dart';
import '../../widgets/whole_words.dart';
import '../today/day_parts.dart' show goalsProvider;
import 'training_card.dart';
import 'weight_card.dart';

/// Twice the longest period, so that another period needs no loading and each
/// one can be compared with the one before.
const _reach = 60;

final _totalsProvider = StreamProvider.autoDispose
    .family<Map<String, Nutrients>, DateTime>(
      (ref, today) =>
          ref.watch(diaryProvider).watchTotals(addDays(today, -_reach), today),
    );

/// The meals of each day, without what was in them.
final _mealsProvider = StreamProvider.autoDispose
    .family<Map<String, List<MealSlot>>, DateTime>((ref, today) {
      final db = ref.watch(databaseProvider);
      final rows = db.select(db.meals)
        ..where(
          (t) => t.day.isBiggerOrEqualValue(dayKey(addDays(today, -_reach))),
        );
      return rows.watch().map((all) {
        final days = <String, List<MealSlot>>{};
        for (final m in all) {
          (days[m.day] ??= []).add(MealSlot.parse(m.slot));
        }
        return days;
      });
    });

/// The last 7 or 30 days: one number, what it means, what stands out, and
/// then the days themselves.
class TrendsScreen extends ConsumerStatefulWidget {
  const TrendsScreen({super.key});

  @override
  ConsumerState<TrendsScreen> createState() => _TrendsScreenState();
}

class _TrendsScreenState extends ConsumerState<TrendsScreen> {
  int _length = 7;

  void _show(int length) => setState(() => _length = length);

  @override
  Widget build(BuildContext context) {
    final today = ref.watch(todayProvider);
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageBody(
          children: [
            _Header(_length, _show),
            const SizedBox(height: Gap.x31),
            if (hide)
              ..._without(ref.watch(_mealsProvider(today)), today)
            else
              ..._with(
                ref.watch(_totalsProvider(today)),
                ref.watch(goalsProvider),
                today,
              ),
            const SizedBox(height: Gap.x42),
            RowTile(
              icon: AppIcons.guides,
              title: context.l.guides,
              note: context.l.guidesNote,
              onTap: () => context.push('/guides'),
            ),
            if (!hide) ...[
              SectionTitle(context.l.weight),
              WeightCard(today: today, length: _length),
              const SizedBox(height: Gap.x13),
              WaistRow(today: today),
              CheckInCard(today: today),
              const SizedBox(height: Gap.x13),
              const GuideLink(GuideId.progress),
            ],
            TrainingCards(today: today, length: _length),
          ],
        ),
      ),
    );
  }

  List<Widget> _with(
    AsyncValue<Map<String, Nutrients>> totals,
    AsyncValue<GoalBook> goal,
    DateTime today,
  ) {
    final l = context.l;
    final data = totals.value, book = goal.value;
    // Together with the goal, so that nothing on the page changes its mind.
    if (data == null || book == null) {
      return [
        Waiting(
          data == null ? totals : goal,
          lines: 5,
          problem: l.trendsFailed,
          onRetry: () => ref
            ..invalidate(_totalsProvider(today))
            ..invalidate(goalsProvider),
        ),
      ];
    }
    final p = Period(
      data,
      today: today,
      length: _length,
      goalOn: (d) => switch (book.on(d, now: today)) {
        final r? => Goal(
          kcal: r.kcal,
          protein: r.protein,
          carbs: r.carbs,
          fat: r.fat,
        ),
        null => null,
      },
    );
    // The goal that was set. With more carbs on training days it is the average
    // of the week.
    final g = book.goals.lastOrNull;
    if (p.logged.isEmpty) return _nothing(data.keys, today);
    final missing = enoughDays - p.counted.length;
    return [
      MergeSemantics(
        child: Column(
          children: [
            Eyebrow(
              p.onlyToday
                  ? l.trendsTodayOnly
                  : p.counted.length == 1
                  ? l.trendsOneDay(_name(p.counted.single))
                  : l.trendsAverage,
              icon: AppIcons.fire,
            ),
            const SizedBox(height: Gap.x18),
            Display.number(p.average.kcal, format: fmt),
            const SizedBox(height: Gap.x18),
            if (_meaning(p) case final String words)
              Text(
                words,
                textAlign: TextAlign.center,
                style: context.text.titleLarge,
              ),
            if (!p.onlyToday)
              Padding(
                padding: const EdgeInsets.only(top: Gap.x7),
                child: Text(
                  [
                    l.fromFullDays(p.counted.length),
                    if (p.logged.last == today) l.todayLater,
                  ].join(' '),
                  textAlign: TextAlign.center,
                  style: context.text.bodySmall,
                ),
              ),
          ],
        ),
      ),
      const SizedBox(height: Gap.x42),
      if (p.facts.isNotEmpty)
        _Facts([for (final f in p.facts) _words(f, p)])
      else if (!p.onlyToday)
        Text(
          l.factsSoon(missing),
          textAlign: TextAlign.center,
          style: context.text.bodyMedium,
        ),
      if (g == null) ...[
        if (!p.onlyToday) const SizedBox(height: Gap.x18),
        RowTile(
          roomy: true,
          icon: AppIcons.goal,
          title: l.setGoal,
          note: l.setGoalNote,
          onTap: () => context.push('/goal'),
        ),
      ],
      if (!p.onlyToday || g == null) const SizedBox(height: Gap.x42),
      _DaysCard(
        days: p.days,
        values: [for (final d in p.days) p.kcal(d)],
        line: g != null
            ? (l.goalWord, g.kcal)
            : p.counted.length >= enoughDays
            ? (l.averageWord, p.average.kcal)
            : null,
      ),
      SectionTitle(
        p.onlyToday
            ? l.todaySoFar
            : p.counted.length == 1
            ? _name(p.counted.single)
            : l.averageDay,
      ),
      MacroRow(
        p.average,
        goal: switch (p.goal) {
          final g? => (g.protein, g.carbs, g.fat),
          null => null,
        },
      ),
    ];
  }

  /// A weekday is clear within a week. A longer period needs the date.
  String _name(DateTime d) => DateFormat(
    _length > 7 ? 'EEE d MMM' : 'EEEE',
    context.l.localeName,
  ).format(d);

  String? _meaning(Period p) {
    final l = context.l;
    if (p.onlyToday) return l.averageSoon;
    final goal = p.goal?.kcal ?? 0, off = fmt((p.average.kcal - goal).abs());
    return switch (p.closeness) {
      Closeness.near => l.nearGoal(fmt(goal)),
      Closeness.under => l.underGoal(off, fmt(goal)),
      Closeness.over => l.overGoal(off, fmt(goal)),
      null => switch (p.range) {
        (final low, final high) => l.betweenDays(fmt(low), fmt(high)),
        null => null,
      },
    };
  }

  _Said _words(Fact f, Period p) {
    final l = context.l;
    return switch (f) {
      OnTarget(:final hit, :final of) => _Said(
        AppIcons.goal,
        l.factTarget(hit, of),
        l.factTargetNote(switch (p.goalRange!) {
          (final low, final high) when fmt(low) == fmt(high) => fmt(low),
          (final low, final high) => '${fmt(low)}\u2013${fmt(high)}',
        }),
      ),
      Change(kcal: 0) => _Said(
        AppIcons.repeat,
        l.factSame,
        l.factAsBefore(_length),
      ),
      Change(:final kcal) => _Said(
        kcal > 0 ? AppIcons.trendUp : AppIcons.trendDown,
        kcal > 0 ? l.factMore(fmt(kcal)) : l.factLess(fmt(-kcal)),
        l.factThanBefore(_length),
      ),
      Weekend(:final kcal) => _Said(
        AppIcons.calendar,
        kcal > 0 ? l.factWeekendMore(fmt(kcal)) : l.factWeekendLess(fmt(-kcal)),
        l.factWeekendNote,
      ),
      Highest(:final day, :final kcal) => _Said(
        AppIcons.fire,
        day == p.today ? l.factHighestToday : l.factHighest(_name(day)),
        l.kcal(fmt(kcal)),
      ),
      Protein(:final grams, :final goal, :final short) => _Said(
        AppIcons.protein,
        l.factProtein(fmt(grams)),
        short > 0
            ? l.factProteinShort(fmt(short))
            : grams >= goal
            ? l.factProteinReached
            : l.factProteinNear,
        color: Hue.protein,
      ),
    };
  }

  List<Widget> _without(
    AsyncValue<Map<String, List<MealSlot>>> meals,
    DateTime today,
  ) {
    final l = context.l, data = meals.value;
    if (data == null) {
      return [
        Waiting(
          meals,
          lines: 5,
          problem: l.trendsFailed,
          onRetry: () => ref.invalidate(_mealsProvider(today)),
        ),
      ];
    }
    final h = Habits(data, today: today, length: _length);
    if (h.logged == 0) return _nothing(data.keys, today, hide: true);
    final facts = [
      if (h.inARow > 0)
        _Said(
          AppIcons.calendar,
          l.factInARow(h.inARow),
          h.todayLogged ? l.upToToday : l.upToYesterday,
        ),
      if (h.most case (final slot, final days))
        _Said(slotIcon(slot), l.factMost(l.slot(slot)), l.onDays(days)),
    ];
    return [
      MergeSemantics(
        child: Column(
          children: [
            Eyebrow(l.daysWithMeals(h.logged)),
            const SizedBox(height: Gap.x18),
            Display.number(h.logged.toDouble(), format: fmt),
            const SizedBox(height: Gap.x18),
            Text(
              l.ofLastDays(_length),
              textAlign: TextAlign.center,
              style: context.text.titleLarge,
            ),
          ],
        ),
      ),
      const SizedBox(height: Gap.x42),
      if (facts.isNotEmpty)
        _Facts(facts)
      else if (h.logged < enoughDays)
        Text(
          l.factsSoon(enoughDays - h.logged),
          textAlign: TextAlign.center,
          style: context.text.bodyMedium,
        ),
      if (facts.isNotEmpty || h.logged < enoughDays)
        const SizedBox(height: Gap.x42),
      _DaysCard(
        days: h.days,
        values: [
          for (final d in h.days)
            if (h.count(d) case final n) n == 0 ? null : n.toDouble(),
        ],
        meals: true,
      ),
    ];
  }

  List<Widget> _nothing(
    Iterable<String> logged,
    DateTime today, {
    bool hide = false,
  }) {
    final l = context.l;
    // Only a short period can be empty while a longer one is not.
    final earlier =
        _length == 7 &&
        logged.any((d) => d.compareTo(dayKey(addDays(today, -29))) >= 0);
    return [
      _Preview(
        hide
            ? [l.slotBreakfast, l.slotDinner, l.slotLunch]
            : [l.averageWord, l.highestWord, l.goalWord],
      ),
      const SizedBox(height: Gap.x26),
      Semantics(
        header: true,
        child: Text(
          logged.isEmpty ? l.trendsEmptyTitle : l.nothingInDays(_length),
          textAlign: TextAlign.center,
          style: context.text.headlineLarge,
        ),
      ),
      const SizedBox(height: Gap.x11),
      Text(
        earlier ? l.lookBack : l.trendsEmpty,
        textAlign: TextAlign.center,
        style: context.text.bodyLarge?.copyWith(color: Hue.ash),
      ),
      const SizedBox(height: Gap.x26),
      FilledButton(
        onPressed: () => earlier ? _show(30) : showLogActions(context, ref),
        child: Text(earlier ? l.showDays(30) : l.logMeal),
      ),
    ];
  }
}

/// The title and the period, on one line so that the number comes first.
class _Header extends StatelessWidget {
  const _Header(this.length, this.onChanged);

  final int length;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final title = Semantics(
      header: true,
      child: Text(l.trends, style: context.text.headlineLarge),
    );
    final period = Segments<int>(
      options: [(7, l.lastDays(7)), (30, l.lastDays(30))],
      value: length,
      onChanged: onChanged,
    );
    return LayoutBuilder(
      builder: (context, box) {
        final beside =
            box.maxWidth -
            Gap.x18 -
            textSize(context, l.trends, context.text.headlineLarge!).width;
        // A long word for Trends takes the line for itself.
        if (context.largeText || beside < 144) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x11,
            children: [title, period],
          );
        }
        return Row(
          spacing: Gap.x18,
          children: [
            title,
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 184),
                  child: period,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// One fact: a sign, a short headline and the detail behind it.
class _Said {
  const _Said(this.icon, this.text, this.detail, {this.color});

  final IconData icon;
  final String text;
  final String detail;
  final Color? color;
}

/// Up to three stickers: the first across the page, the others side by side.
class _Facts extends StatelessWidget {
  const _Facts(this.facts);

  final List<_Said> facts;

  @override
  Widget build(BuildContext context) {
    // Pink means protein, so it is the last colour to be given away.
    Widget card(int i, {required bool wide, double fit = 1}) => _FactCard(
      facts[i],
      fit: fit,
      color: facts[i].color ?? const [Hue.yellow, Hue.blue, Hue.pink][i],
      wide: wide,
    );
    final n = facts.length;
    if (context.largeText) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x9,
        children: [for (var i = 0; i < n; i++) card(i, wide: false)],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x9,
      children: [
        if (n.isOdd) card(0, wide: true),
        if (n > 1)
          LayoutBuilder(
            builder: (context, box) {
              // The longest word stays whole, and both keep one size.
              final fit = sharedFit(
                context,
                [for (final f in facts.skip(n % 2)) ...words(f.text)],
                context.text.titleLarge!,
                (box.maxWidth - Gap.x9) / 2 - 2 * Gap.x18,
              );
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Gap.x9,
                  children: [
                    for (var i = n % 2; i < n; i++)
                      Expanded(child: card(i, wide: false, fit: fit)),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}

class _FactCard extends StatelessWidget {
  const _FactCard(
    this.fact, {
    required this.color,
    required this.wide,
    required this.fit,
  });

  final _Said fact;
  final Color color;
  final bool wide;

  /// How much smaller the words are to stay whole.
  final double fit;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(fact.icon, size: 24);
    final text = Text(
      fact.text,
      style: wide
          ? context.text.headlineSmall
          : context.text.titleLarge!.apply(fontSizeFactor: fit),
    );
    final tag = Tag(fact.detail);
    return MergeSemantics(
      child: Sticker(
        color: color,
        padding: const EdgeInsets.all(Gap.x18),
        child: wide
            ? Row(
                spacing: Gap.x18,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Gap.x11,
                      children: [text, tag],
                    ),
                  ),
                  icon,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  icon,
                  const SizedBox(height: Gap.x18),
                  text,
                  const SizedBox(height: Gap.x11),
                  tag,
                ],
              ),
      ),
    );
  }
}

/// The bars, and above them the touched day with the way to its meals.
class _DaysCard extends ConsumerStatefulWidget {
  const _DaysCard({
    required this.days,
    required this.values,
    this.meals = false,
    this.line,
  });

  final List<DateTime> days;

  /// Null for a day without entries.
  final List<double?> values;

  /// The values are meals, not calories.
  final bool meals;
  final (String, double)? line;

  @override
  ConsumerState<_DaysCard> createState() => _DaysCardState();
}

class _DaysCardState extends ConsumerState<_DaysCard> {
  DateTime? _day;

  String _value(int i) {
    final l = context.l, v = widget.values[i];
    return v == null
        ? l.notLogged
        : widget.meals
        ? l.mealCount(v.round())
        : l.kcal(fmt(v));
  }

  /// What the bars mean. The [exact] amounts are for a screen reader.
  String _said({bool exact = false}) {
    final l = context.l, v = widget.values;
    final today = v.length - 1,
        name = DateFormat(v.length > 7 ? 'd MMM' : 'EEE', l.localeName);
    String day(int i) => i == today ? l.todayWord : name.format(widget.days[i]);
    final (high, low) = ends(v);
    final logged = v.nonNulls;
    if (logged.length == 1) return l.barsOnly(day(high));
    if (widget.meals) {
      final least = logged.reduce(math.min).round(), most = v[high]!.round();
      return least == most ? l.barsMealsSame(most) : l.barsMeals(least, most);
    }
    if (high == low) return l.barsOneFull(day(high));
    if (_value(high) == _value(low)) return l.barsSame;
    String at(int i) => exact ? '${day(i)}, ${_value(i)}' : day(i);
    return l.barsEnds(at(high), at(low));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, days = widget.days, values = widget.values;
    final at = _day == null ? -1 : days.indexOf(_day!);
    return PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Both take their room all the time, so the chart never jumps.
          IndexedStack(
            index: at < 0 ? 0 : 1,
            alignment: AlignmentDirectional.centerStart,
            children: [
              ExcludeSemantics(child: _TwoLines(_said(), l.touchBar)),
              Row(
                spacing: Gap.x9,
                children: [
                  Expanded(
                    child: _TwoLines(
                      at < 0 ? '' : _value(at),
                      at < 0 ? '' : l.day(days[at]),
                    ),
                  ),
                  CircleButton(
                    icon: AppIcons.forward,
                    label: at < 0 ? '' : l.openDay(l.day(days[at])),
                    onTap: () {
                      ref.read(selectedDayProvider.notifier).set(days[at]);
                      context.go('/');
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: Gap.x18),
          DayBars(
            days: days,
            values: values,
            line: widget.line,
            words: l.barsWords(
              days.length,
              _said(exact: true),
              values.where((v) => v == null).length,
            ),
            valueWords: (i) => '${l.day(days[i])}, ${_value(i)}',
            picked: at < 0 ? null : at,
            onPick: (i) => setState(() => _day = i == null ? null : days[i]),
          ),
          if (values.contains(null) || values.last != null)
            Padding(
              padding: const EdgeInsets.only(top: Gap.x9),
              child: Wrap(
                spacing: Gap.x18,
                runSpacing: Gap.x4,
                children: [
                  if (values.last != null) _Key(l.todaySoFar, striped: true),
                  if (values.contains(null)) _Key(l.notLogged, striped: false),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TwoLines extends StatelessWidget {
  const _TwoLines(this.title, this.note);

  final String title;
  final String note;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: context.text.titleMedium),
        Text(note, style: context.text.bodySmall),
      ],
    ),
  );
}

/// What a mark in the chart means.
class _Key extends StatelessWidget {
  const _Key(this.text, {required this.striped});

  final String text;
  final bool striped;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: Gap.x7,
    children: [
      KeyMark(striped: striped),
      Flexible(child: Text(text, style: context.text.bodySmall)),
    ],
  );
}

/// The chart as it will be: outlines, with stickers that say what comes.
class _Preview extends StatelessWidget {
  const _Preview(this.chips);

  /// Three words.
  final List<String> chips;

  static const _height = 176.0;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: SizedBox(
        height: _height,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: Gap.x18),
                decoration: const BoxDecoration(
                  border: Border(bottom: hairline),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: Gap.x9,
                  children: [
                    for (final h in [0.5, 0.72, 0.42, 0.6, 0.94, 0.66, 0.3])
                      Expanded(
                        child: Container(
                          height: _height * h,
                          decoration: BoxDecoration(
                            color: Hue.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radii.nav.topLeft,
                            ),
                            border: const Border.fromBorderSide(hairline),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            for (final (i, (x, y, turn, color)) in const [
              (-0.86, -0.4, -6.0, Hue.yellow),
              (0.92, -1.0, 5.0, Hue.blue),
              (0.1, 0.66, -3.0, Hue.pink),
            ].indexed)
              Align(
                alignment: Alignment(x, y),
                child: Sticker(
                  color: color,
                  turn: turn,
                  padding: const EdgeInsets.symmetric(
                    horizontal: Gap.x18,
                    vertical: Gap.x11,
                  ),
                  child: Text(chips[i], style: context.text.titleMedium),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
