import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';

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
      appBar: AppBar(title: Text(l.trends)),
      body: PageBody(
        children: [
          SegmentedButton<int>(
            segments: [
              ButtonSegment(value: 7, label: Text(l.lastDays(7))),
              ButtonSegment(value: 30, label: Text(l.lastDays(30))),
            ],
            selected: {_days},
            onSelectionChanged: (s) => setState(() => _days = s.first),
          ),
          SectionTitle(hide ? l.daysLoggedTitle : l.energyByDay),
          if (logged == 0)
            Text(l.trendsEmpty)
          else if (hide)
            Text(l.daysLogged(logged, _days), style: context.text.titleLarge)
          else ...[
            Text(
              l.averageKcal(fmt(sum.kcal / logged)),
              style: context.text.titleLarge,
            ),
            Text(l.daysLogged(logged, _days), style: context.text.bodySmall),
            const SizedBox(height: 16),
            _EnergyChart(days: days, totals: totals, goal: goal?.kcal),
            SectionTitle(l.averagePerDay),
            MacroRow(
              sum.scale(1 / logged),
              goal: goal == null ? null : (goal.protein, goal.carbs, goal.fat),
            ),
          ],
          if (!hide) _Weight(from: from, today: today, days: _days),
        ],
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
            child: BarChart(
              BarChartData(
                maxY: top,
                alignment: BarChartAlignment.spaceAround,
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  drawVerticalLine: false,
                  horizontalInterval: step,
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: colors.outlineVariant, strokeWidth: 1),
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
                        if (days.length > 7 && (days.length - 1 - i) % 7 != 0) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            (days.length > 7 ? short : weekday).format(days[i]),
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
                          color: colors.primary,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                      ],
                    ),
                ],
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
    final kg = await showDialog<double>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(c.l.addWeight),
        content: TextField(
          controller: field,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
            LengthLimitingTextInputFormatter(6),
          ],
          decoration: InputDecoration(
            labelText: c.l.weightToday,
            suffixText: 'kg',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(c.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              c,
              double.tryParse(field.text.replaceAll(',', '.')),
            ),
            child: Text(c.l.save),
          ),
        ],
      ),
    );
    if (kg != null && kg >= 20 && kg <= 400) {
      await ref.read(diaryProvider).saveWeight(today, kg);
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
        SectionTitle(
          l.weight,
          action: TextButton(
            onPressed: () => _add(context, ref, last?.weightKg),
            child: Text(l.addWeight),
          ),
        ),
        if (last == null)
          Text(l.weightEmpty)
        else ...[
          Text(
            '${last.weightKg.toStringAsFixed(1)} kg',
            style: context.text.titleLarge,
          ),
          Text(l.day(DateTime.parse(last.day)), style: context.text.bodySmall),
        ],
        if (points.length > 1) ...[
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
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
                      FlLine(color: colors.outlineVariant, strokeWidth: 1),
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
                    color: colors.primary,
                    barWidth: 2,
                    dotData: FlDotData(
                      getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                        radius: 4,
                        color: colors.primary,
                        strokeWidth: 2,
                        strokeColor: colors.surface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
