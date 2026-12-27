import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../core/db/database.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import 'charts.dart';
import 'insights.dart';
import '../../widgets/waiting.dart';

/// Every weight, so that the last one is known however old it is.
final weightsProvider = StreamProvider.autoDispose<List<BodyMetricRow>>(
  (ref) => ref.watch(diaryProvider).watchWeights(DateTime(2000)),
);

/// The last weight, how it changed, and a field for today that starts at the
/// last weight. Touching the line shows that day, and it can be deleted.
class WeightCard extends ConsumerStatefulWidget {
  const WeightCard({required this.today, required this.length, super.key});

  final DateTime today;
  final int length;

  @override
  ConsumerState<WeightCard> createState() => _WeightCardState();
}

class _WeightCardState extends ConsumerState<WeightCard> {
  /// The touched day, by key.
  String? _picked;

  /// The field was asked for, on a first use or to correct today.
  bool _open = false;

  Future<void> _save(double kg, BodyMetricRow? before) async {
    final diary = ref.read(diaryProvider), l = context.l;
    final today = widget.today;
    setState(() {
      _open = false;
      _picked = null;
    });
    await diary.saveWeight(today, kg);
    Feel.success();
    if (!mounted) return;
    showMessage(
      context,
      l.weightSaved,
      action: MessageAction(
        label: l.undo,
        onPressed: () => before == null
            ? diary.deleteWeight(dayKey(today))
            : diary.saveWeight(today, before.weightKg),
      ),
    );
  }

  void _delete(BodyMetricRow row) {
    final diary = ref.read(diaryProvider), l = context.l;
    setState(() {
      _open = false;
      _picked = null;
    });
    diary.deleteWeight(row.day);
    Feel.gone();
    showMessage(
      context,
      l.weightDeleted,
      action: MessageAction(
        label: l.undo,
        onPressed: () =>
            diary.saveWeight(DateTime.parse(row.day), row.weightKg),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final loaded = ref.watch(weightsProvider), all = loaded.value;
    if (all == null) {
      return Waiting(
        loaded,
        problem: l.weightFailed,
        onRetry: () => ref.invalidate(weightsProvider),
      );
    }
    final last = all.lastOrNull;
    if (last == null && !_open) {
      return RowTile(
        roomy: true,
        icon: AppIcons.scales,
        title: l.weightFirst,
        note: l.weightFirstNote,
        trailing: const PlusMark(Mark.plus),
        onTap: () => setState(() => _open = true),
      );
    }

    final from = addDays(widget.today, 1 - widget.length);
    final rows = [
      for (final r in all)
        if (r.day.compareTo(dayKey(from)) >= 0) r,
    ];
    final points = [for (final r in rows) (DateTime.parse(r.day), r.weightKg)];
    final at = rows.indexWhere((r) => r.day == _picked);
    final shown = at < 0 ? last : rows[at];
    final now = all.where((r) => r.day == dayKey(widget.today)).firstOrNull;

    final card = PaperCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x18,
        children: [
          if (shown != null)
            Row(
              spacing: Gap.x9,
              children: [
                Expanded(
                  child: MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Gap.x4,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            spacing: Gap.x9,
                            children: [
                              if (!context.largeText)
                                const Icon(AppIcons.scales, size: 26),
                              Text(
                                l.kg(shown.weightKg.toStringAsFixed(1)),
                                style: context.text.headlineLarge,
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _date(DateTime.parse(shown.day)),
                          style: context.text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                CircleButton(
                  icon: AppIcons.delete,
                  label: l.weightDelete(_date(DateTime.parse(shown.day))),
                  onTap: () => _delete(shown),
                ),
              ],
            ),
          if (_change(points) case final String words)
            // It is about the last weight, so it makes way for a touched one
            // but keeps its room.
            Visibility.maintain(
              visible: at < 0,
              child: ExcludeSemantics(
                excluding: at >= 0,
                child: Text(words, style: context.text.titleMedium),
              ),
            ),
          if (points.length > 1)
            WeightLine(
              points: points,
              from: from,
              length: widget.length,
              words: l.weightWords(
                points.length,
                _least(points).toStringAsFixed(1),
                _most(points).toStringAsFixed(1),
              ),
              valueWords: (i) =>
                  '${_date(points[i].$1)}, '
                  '${l.kg(points[i].$2.toStringAsFixed(1))}',
              picked: at < 0 ? null : at,
              onPick: (i) =>
                  setState(() => _picked = i == null ? null : rows[i].day),
            ),
          if (now == null || _open)
            _Entry(
              // Starts again from the last weight whenever that changes.
              key: ValueKey(last?.weightKg),
              start: last?.weightKg,
              focus: last == null,
              onSave: (kg) => _save(kg, now),
              onClose: _open ? _close : null,
            )
          else
            OutlinedButton(
              style: smallPill,
              onPressed: () => setState(() => _open = true),
              child: PillLabel(AppIcons.edit, l.weightChangeToday),
            ),
        ],
      ),
    );
    return PopScope(
      canPop: !_open,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _close();
      },
      child: card,
    );
  }

  void _close() => setState(() => _open = false);

  static double _least(List<(DateTime, double)> p) =>
      p.map((e) => e.$2).reduce((a, b) => a < b ? a : b);
  static double _most(List<(DateTime, double)> p) =>
      p.map((e) => e.$2).reduce((a, b) => a > b ? a : b);

  String? _change(List<(DateTime, double)> points) {
    final kg = weightChange(points);
    if (kg == null) return null;
    final l = context.l, day = _date(points.first.$1);
    final amount = kg.abs().toStringAsFixed(1);
    return kg == 0
        ? l.weightSame(day)
        : kg < 0
        ? l.weightLess(amount, day)
        : l.weightMore(amount, day);
  }

  /// With the year when it is not this one.
  String _date(DateTime d) => d.year == widget.today.year
      ? context.l.day(d)
      : DateFormat('d MMM y', context.l.localeName).format(d);
}

/// Today's weight: a step up or down, or a tap on the number to type it.
class _Entry extends StatefulWidget {
  const _Entry({
    required this.start,
    required this.focus,
    required this.onSave,
    super.key,
    this.onClose,
  });

  final double? start;
  final bool focus;
  final ValueChanged<double> onSave;

  /// Null when the field is always there.
  final VoidCallback? onClose;

  @override
  State<_Entry> createState() => _EntryState();
}

class _EntryState extends State<_Entry> {
  late final _field = TextEditingController(
    text: widget.start?.toStringAsFixed(1),
  );
  final _focus = FocusNode();
  bool _wrong = false;

  @override
  void dispose() {
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  double? get _kg => double.tryParse(_field.text.replaceAll(',', '.'));

  static bool _possible(double? kg) =>
      kg != null && kg >= leastKg && kg <= mostKg;

  void _save() {
    final kg = _kg;
    if (!_possible(kg)) {
      Feel.stop();
      setState(() => _wrong = true);
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    widget.onSave(kg!);
  }

  /// The number has no field of its own, so the whole stepper shows the line
  /// that every field has while it is typed in.
  Widget _focusLine(Widget stepper) => ListenableBuilder(
    listenable: _focus,
    builder: (context, child) => DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: Radii.input,
        border: _focus.hasFocus
            ? Border.fromBorderSide(
                Theme.of(context)
                    .inputDecorationTheme
                    .focusedBorder!
                    .borderSide,
              )
            : null,
      ),
      child: child,
    ),
    child: stepper,
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l, style = context.text.titleMedium;
    final typing = Semantics(
      label: l.weightNow,
      child: TextField(
        controller: _field,
        focusNode: _focus,
        autofocus: widget.focus,
        // Keeps the button under the field above the keyboard.
        scrollPadding: const EdgeInsets.only(bottom: Gap.x105),
        textAlign: TextAlign.center,
        style: style,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.done,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
          LengthLimitingTextInputFormatter(6),
        ],
        decoration: widget.start == null
            ? const InputDecoration(suffixText: 'kg')
            : const InputDecoration(
                filled: false,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: Gap.x13),
              ),
        onTap: () => _field.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _field.text.length,
        ),
        onChanged: (_) => setState(() => _wrong = false),
        onSubmitted: (_) => _save(),
      ),
    );
    final amount = widget.start == null
        ? typing
        : _focusLine(
            AmountStepper(
              // The stepper moves by 10, which is 0.1 kg in hundredths.
              quantity: ((_kg ?? widget.start!) * 100).roundToDouble(),
              unit: PortionUnit.gram,
              of: l.weight.toLowerCase(),
              onChanged: (q) {
                if (!_possible(q / 100)) return false;
                setState(() {
                  _wrong = false;
                  _field.text = (q / 100).toStringAsFixed(1);
                });
                return true;
              },
              child: Row(
                // The number comes before its unit in every language.
                textDirection: TextDirection.ltr,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: Gap.x4,
                children: [
                  Flexible(child: IntrinsicWidth(child: typing)),
                  ExcludeSemantics(child: Text('kg', style: style)),
                ],
              ),
            ),
          );
    final save = FilledButton(
      style: smallPill,
      onPressed: _save,
      child: Text(l.save),
    );
    final problem = _wrong
        ? ProblemLine(l.weightInvalid(fmt(leastKg), fmt(mostKg)))
        : null;
    final title = Text(l.weightNow, style: context.text.titleMedium);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x9,
      children: [
        if (widget.onClose == null)
          title
        else
          Row(
            children: [
              Expanded(child: title),
              CircleButton(
                icon: AppIcons.close,
                label: l.cancel,
                bare: true,
                onTap: widget.onClose,
              ),
            ],
          ),
        LayoutBuilder(
          builder: (context, box) {
            double wide(String s) => textSize(context, s, style!).width;
            final button = textSize(
              context,
              l.save,
              smallPill.textStyle!.resolve({})!,
            ).width;
            // A small phone or a long word for Save would cut off the number.
            final room = box.maxWidth - Gap.x9 - button - 2 * Gap.x18;
            final needs = widget.start == null
                ? 0
                : 2 * (40 + Gap.x4) + wide('888.8') + Gap.x4 + wide('kg') + 4;
            return context.largeText || wide(l.save) > 72 || room < needs
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x9,
                    children: [amount, ?problem, save],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x9,
                    children: [
                      Row(
                        spacing: Gap.x9,
                        children: [
                          Expanded(child: amount),
                          save,
                        ],
                      ),
                      ?problem,
                    ],
                  );
          },
        ),
      ],
    );
  }
}
