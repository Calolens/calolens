import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';

final _totalsProvider = StreamProvider.autoDispose
    .family<Map<String, Nutrients>, (DateTime, DateTime)>(
      (ref, r) => ref.watch(diaryProvider).watchTotals(r.$1, r.$2),
    );
final _weightsProvider = StreamProvider.autoDispose
    .family<List<BodyMetricRow>, DateTime>(
      (ref, from) => ref.watch(diaryProvider).watchWeights(from),
    );

class TrendsScreen extends ConsumerStatefulWidget {
  const TrendsScreen({super.key});

  @override
  ConsumerState<TrendsScreen> createState() => _TrendsScreenState();
}

class _TrendsScreenState extends ConsumerState<TrendsScreen> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final l = context.l, now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final from = addDays(today, 1 - _days);
    final totals =
        ref.watch(_totalsProvider((from, today))).value ??
        const <String, Nutrients>{};
    final goal = ref.watch(goalProvider(today)).value;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final days = [for (var i = 0; i < _days; i++) addDays(from, i)];
    final logged = totals.length;
    final sum = sumNutrients(totals.values);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageBody(
          children: [
            LargeTitle(l.trends),
            Segments<int>(
              options: [(7, l.lastDays(7)), (30, l.lastDays(30))],
              value: _days,
              onChanged: (v) => setState(() => _days = v),
            ),
            const SizedBox(height: 16),
            if (logged == 0)
              CloudCard(
                child: Row(
                  spacing: 14,
                  children: [
                    const IconDisc(Icons.bar_chart_rounded),
                    Expanded(
                      child: Text(
                        l.trendsEmpty,
                        style: context.text.bodyMedium,
                      ),
                    ),
                  ],
                ),
              )
            else if (hide)
              CloudCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Text(l.daysLoggedTitle, style: context.text.bodySmall),
                    Text(
                      l.daysLogged(logged, _days),
                      style: context.text.titleLarge,
                    ),
                  ],
                ),
              )
            else ...[
              CloudCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l.energyByDay, style: context.text.bodySmall),
                    const SizedBox(height: 6),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        child: CountTo(
                          sum.kcal / logged,
                          format: (v) => l.averageKcal(fmt(v)),
                          style: context.text.headlineSmall,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.daysLogged(logged, _days),
                      style: context.text.bodySmall,
                    ),
                    const SizedBox(height: 20),
                    _EnergyChart(days: days, totals: totals, goal: goal?.kcal),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              CloudCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: [
                    Text(l.averagePerDay, style: context.text.bodySmall),
                    MacroRow(
                      sum.scale(1 / logged),
                      goal: goal == null
                          ? null
                          : (goal.protein, goal.carbs, goal.fat),
                    ),
                  ],
                ),
              ),
            ],
            if (!hide) ...[
              const SizedBox(height: 12),
              CloudCard(
                child: _Weight(from: from, today: today, days: _days),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "1 k", "500": short axis labels.
String _axis(double v) => v >= 1000
    ? '${(v / 1000).toStringAsFixed(v % 1000 == 0 ? 0 : 1)}k'
    : fmt(v);

class _EnergyChart extends StatelessWidget {
  const _EnergyChart({required this.days, required this.totals, this.goal});

  final List<DateTime> days;
  final Map<String, Nutrients> totals;
  final double? goal;

  @override
  Widget build(BuildContext context) {
    final l = context.l, colors = context.colors;
    final values = [for (final d in days) totals[dayKey(d)]?.kcal ?? 0.0];
    final most = math.max(values.reduce(math.max), goal ?? 0);
    final step = most <= 1500 ? 500.0 : 1000.0;
    final top = math.max(step, (most * 1.08 / step).ceil() * step);
    final small = context.text.bodySmall;
    final weekday = DateFormat.E(l.localeName);
    final short = DateFormat.d(l.localeName);
    final sentence = [
      for (final (i, d) in days.indexed)
        if (values[i] > 0) '${l.day(d)}: ${l.kcal(fmt(values[i]))}',
    ].join('. ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: sentence,
          excludeSemantics: true,
          child: SizedBox(
            height: 200,
            // The labels have fixed room, so they grow only a little.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.15,
              child: BarChart(
                BarChartData(
                  maxY: top,
                  alignment: BarChartAlignment.spaceAround,
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: step,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: context.palette.track, strokeWidth: 1),
                  ),
                  extraLinesData: ExtraLinesData(
                    horizontalLines: [
                      if (goal != null)
                        HorizontalLine(
                          y: goal!,
                          color: colors.onSurface,
                          strokeWidth: 1.5,
                          dashArray: [6, 4],
                        ),
                    ],
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: step,
                        getTitlesWidget: (v, _) => Text(_axis(v), style: small),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 24,
                        getTitlesWidget: (v, _) {
                          final i = v.toInt();
                          if (days.length > 7 &&
                              (days.length - 1 - i) % 7 != 0) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              (days.length > 7 ? short : weekday).format(
                                days[i],
                              ),
                              style: small,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => colors.inverseSurface,
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      getTooltipItem: (g, _, rod, _) => rod.toY == 0
                          ? null
                          : BarTooltipItem(
                              '${l.day(days[g.x])}\n${l.kcal(fmt(rod.toY))}',
                              TextStyle(color: colors.onInverseSurface),
                            ),
                    ),
                  ),
                  barGroups: [
                    for (final (i, v) in values.indexed)
                      BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY: v,
                            width: days.length > 7 ? 6 : 22,
                            color: context.palette.energy,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(days.length > 7 ? 3 : 8),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (goal != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(l.goalLine(fmt(goal!)), style: small),
          ),
      ],
    );
  }
}

class _Weight extends ConsumerWidget {
  const _Weight({required this.from, required this.today, required this.days});

  final DateTime from;
  final DateTime today;
  final int days;

  Future<void> _add(BuildContext context, WidgetRef ref, double? last) async {
    final field = TextEditingController(text: last?.toStringAsFixed(1));
    final kg = await showAppSheet<double>(
      context,
      title: context.l.weightToday,
      builder: (c) {
        void done() => Navigator.pop(
          c,
          double.tryParse(field.text.replaceAll(',', '.')) ?? 0,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            TextField(
              controller: field,
              autofocus: true,
              textAlign: TextAlign.center,
              style: c.text.headlineMedium,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
                LengthLimitingTextInputFormatter(6),
              ],
              decoration: const InputDecoration(
                suffixText: 'kg',
                contentPadding: EdgeInsets.all(18),
              ),
              onSubmitted: (_) => done(),
            ),
            FilledButton(onPressed: done, child: Text(c.l.save)),
          ],
        );
      },
    );
    if (kg != null && kg >= 20 && kg <= 400) {
      await ref.read(diaryProvider).saveWeight(today, kg);
      Feel.success();
    } else if (kg != null && context.mounted) {
      showMessage(context, context.l.weightInvalid);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, colors = context.colors;
    final rows =
        ref.watch(_weightsProvider(from)).value ?? const <BodyMetricRow>[];
    final last = rows.lastOrNull;
    final points = [
      for (final r in rows)
        FlSpot(DateTime.parse(r.day).difference(from).inHours / 24, r.weightKg),
    ];
    final low = points.map((p) => p.y).fold(double.infinity, math.min);
    final high = points.map((p) => p.y).fold(0.0, math.max);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Semantics(
                    header: true,
                    child: Text(l.weight, style: context.text.bodySmall),
                  ),
                  if (last == null)
                    Text(l.weightEmpty, style: context.text.bodyMedium)
                  else ...[
                    CountTo(
                      last.weightKg,
                      format: (v) => '${v.toStringAsFixed(1)} kg',
                      style: context.text.headlineSmall,
                    ),
                    Text(
                      l.day(DateTime.parse(last.day)),
                      style: context.text.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            CircleButton(
              icon: Icons.add_rounded,
              label: l.addWeight,
              onTap: () => _add(context, ref, last?.weightKg),
            ),
          ],
        ),
        if (points.length > 1) ...[
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            // The labels have fixed room, so they grow only a little.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.15,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: days - 1,
                  minY: (low - 1).floorToDouble(),
                  maxY: (high + 1).ceilToDouble(),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: context.palette.track, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    bottomTitles: const AxisTitles(),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        minIncluded: false,
                        maxIncluded: false,
                        getTitlesWidget: (v, _) =>
                            Text(fmtGrams(v), style: context.text.bodySmall),
                      ),
                    ),
                  ),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => colors.inverseSurface,
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      getTooltipItems: (spots) => [
                        for (final s in spots)
                          LineTooltipItem(
                            '${l.day(addDays(from, s.x.round()))}\n'
                            '${s.y.toStringAsFixed(1)} kg',
                            TextStyle(color: colors.onInverseSurface),
                          ),
                      ],
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: points,
                      color: context.palette.energy,
                      barWidth: 2.5,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                          radius: 4,
                          color: context.palette.energy,
                          strokeWidth: 2,
                          strokeColor: context.palette.card,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
