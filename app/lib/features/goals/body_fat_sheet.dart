import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/controls.dart';
import '../../widgets/grow.dart';
import '../../widgets/number_row.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import 'body_outline.dart';
import 'goal_parts.dart';

/// Where the body fat comes from.
enum BodyFatFrom { estimate, tape, own, drawing }

/// Tape measures, always in cm. Hips are not needed for men.
typedef Tape = ({double? waist, double? neck, double? hips});

typedef BodyFatAnswer = ({BodyFatFrom from, double? share, Tape? tape});

/// "About 22%, estimated".
String bodyFatText(AppLocalizations l, BodyFatFrom from, double share) =>
    switch (from) {
      BodyFatFrom.estimate => l.bodyFatEstimated(percent(share)),
      BodyFatFrom.tape => l.bodyFatTape(percent(share)),
      BodyFatFrom.own => l.bodyFatOwn(percent(share)),
      BodyFatFrom.drawing => l.bodyFatDrawn(percent(share)),
    };

/// Asks for the body fat. Null when nothing was chosen.
Future<BodyFatAnswer?> showBodyFat(
  BuildContext context, {
  required BodyFatAnswer now,
  required BodySex sex,
  required double heightCm,
  required double estimate,
}) => showAppSheet<BodyFatAnswer>(
  context,
  title: context.l.bodyFat,
  builder: (_) => _BodyFat(now, sex, heightCm, estimate),
);

class _BodyFat extends StatefulWidget {
  const _BodyFat(this.now, this.sex, this.heightCm, this.estimate);

  final BodyFatAnswer now;
  final BodySex sex;
  final double heightCm;
  final double estimate;

  @override
  State<_BodyFat> createState() => _BodyFatState();
}

class _BodyFatState extends State<_BodyFat> {
  late BodyFatFrom _from = widget.now.from;
  late final _waist = NumberEntry(
    example: 85,
    min: 40,
    max: 220,
    step: 0.5,
    measure: Measure.length,
    initial: widget.now.tape?.waist,
  );
  late final _neck = NumberEntry(
    example: 36,
    min: 20,
    max: 70,
    step: 0.5,
    measure: Measure.length,
    initial: widget.now.tape?.neck,
  );
  late final _hips = NumberEntry(
    example: 98,
    min: 50,
    max: 220,
    step: 0.5,
    measure: Measure.length,
    initial: widget.now.tape?.hips,
  );
  late final _own = NumberEntry(
    example: (widget.estimate * 100).roundToDouble(),
    min: 4,
    max: 60,
    // Many scales show a decimal.
    step: 0.5,
    initial: widget.now.from == BodyFatFrom.own
        ? (widget.now.share! * 1000).round() / 10
        : null,
  );
  late int? _drawing = widget.now.from == BodyFatFrom.drawing
      ? drawnBodyFat(widget.sex).indexOf(widget.now.share!)
      : null;

  List<NumberEntry> get _tape => [
    _neck,
    _waist,
    if (widget.sex != BodySex.male) _hips,
  ];

  @override
  void initState() {
    super.initState();
    if (_drawing == -1) _drawing = null;
    for (final e in [_waist, _neck, _hips, _own]) {
      e.focus.addListener(() => mounted ? setState(() {}) : null);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final e in [_waist, _neck, _hips]) {
      e.units = context.units;
    }
  }

  @override
  void dispose() {
    for (final e in [_waist, _neck, _hips, _own]) {
      e.dispose();
    }
    super.dispose();
  }

  bool get _measured => _tape.every((e) => e.own != null);

  double? get _share => switch (_from) {
    BodyFatFrom.estimate => widget.estimate,
    BodyFatFrom.tape =>
      _measured
          ? bodyFatFromTape(
              sex: widget.sex,
              heightCm: widget.heightCm,
              waist: _waist.own!,
              neck: _neck.own!,
              hips: _hips.own,
            )
          : null,
    BodyFatFrom.own => _own.own == null ? null : _own.own! / 100,
    BodyFatFrom.drawing =>
      _drawing == null ? null : drawnBodyFat(widget.sex)[_drawing!],
  };

  void _use() => Navigator.pop(context, (
    from: _from,
    share: _from == BodyFatFrom.estimate ? null : _share,
    tape: _from == BodyFatFrom.tape
        ? (waist: _waist.own, neck: _neck.own, hips: _hips.own)
        : widget.now.tape,
  ));

  @override
  Widget build(BuildContext context) {
    final l = context.l, share = _share;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.bodyFatWhy, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        Segments<BodyFatFrom>(
          options: [
            (BodyFatFrom.estimate, l.fromEstimate),
            (BodyFatFrom.tape, l.fromTape),
            (BodyFatFrom.own, l.goalOwn),
            (BodyFatFrom.drawing, l.fromDrawing),
          ],
          value: _from,
          onChanged: (f) {
            FocusManager.instance.primaryFocus?.unfocus();
            setState(() => _from = f);
          },
        ),
        const SizedBox(height: Gap.x26),
        Grow(
          child: SizedBox(
            width: double.infinity,
            child: switch (_from) {
              BodyFatFrom.estimate => Text(
                l.bodyFatEstimateNote,
                style: context.text.bodyMedium,
              ),
              BodyFatFrom.tape => _tapeFields(),
              BodyFatFrom.own => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Gap.x13,
                children: [
                  _number(_own, l.bodyFat, l.unitPercent),
                  Text(l.bodyFatOwnNote, style: context.text.bodySmall),
                ],
              ),
              BodyFatFrom.drawing => _drawings(),
            },
          ),
        ),
        const SizedBox(height: Gap.x26),
        FilledButton(
          onPressed: share == null ? null : _use,
          child: Text(share == null ? l.done : l.useBodyFat(percent(share))),
        ),
      ],
    );
  }

  Widget _number(
    NumberEntry e,
    String name,
    String unit, {
    NumberEntry? next,
  }) => NumberRow(
    e,
    name: name,
    unit: unit,
    next: next,
    problem: !e.missing && e.own == null && !e.focus.hasFocus
        ? context.l.typeBetween(fmt(e.shownMin), fmt(e.shownMax))
        : null,
    onChanged: () => setState(() {}),
  );

  Widget _tapeFields() {
    final l = context.l, hips = widget.sex != BodySex.male;
    final length = context.units.unit(Measure.length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x9,
      children: [
        _number(_neck, l.neck, length, next: _waist),
        _number(_waist, l.waist, length, next: hips ? _hips : null),
        if (hips) _number(_hips, l.hips, length),
        if (_measured && _share == null)
          Semantics(
            liveRegion: true,
            child: SignedLine(AppIcons.warning, l.tapeWrong),
          ),
        const SizedBox(height: Gap.x4),
        Text(l.tapeHelp, style: context.text.bodySmall),
      ],
    );
  }

  Widget _drawings() {
    final l = context.l, all = drawnBodyFat(widget.sex);
    Widget card(int i) {
      final on = i == _drawing;
      return Semantics(
        button: true,
        selected: on,
        inMutuallyExclusiveGroup: true,
        label: l.bodyDrawing(percent(all[i])),
        excludeSemantics: true,
        onTap: () => setState(() => _drawing = i),
        child: Pressable(
          borderRadius: Radii.card,
          color: on ? Hue.white : Hue.bone,
          onTap: () {
            Feel.select();
            setState(() => _drawing = i);
          },
          child: Container(
            foregroundDecoration: on
                ? const BoxDecoration(
                    borderRadius: Radii.card,
                    border: Border.fromBorderSide(hairline),
                  )
                : null,
            padding: const EdgeInsets.fromLTRB(Gap.x9, Gap.x11, Gap.x9, Gap.x9),
            child: Column(
              spacing: Gap.x7,
              children: [
                BodyOutline(widget.sex, i),
                Text('${percent(all[i])}%', style: context.text.titleMedium),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final line in const [
          [0, 1, 2],
          [3, 4],
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: Row(
              spacing: Gap.x7,
              children: [
                for (var i = 0; i < 3; i++)
                  Expanded(
                    child: i < line.length
                        ? card(line[i])
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
        const SizedBox(height: Gap.x7),
        Text(l.drawingNote, style: context.text.bodySmall),
      ],
    );
  }
}
