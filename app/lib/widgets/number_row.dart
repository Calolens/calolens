import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import '../core/units.dart';
import 'controls.dart';
import 'whole_words.dart';
import 'signed_line.dart';

/// A number that is typed, with the least and the most it can be. All of them
/// are metric. The field shows them in the units of the user.
class NumberEntry {
  NumberEntry({
    required this.example,
    required this.min,
    required this.max,
    this.step = 1,
    this.measure,
    double? usStep,
    double? initial,
  }) : usStep = usStep ?? step,
       _last = initial ?? example {
    if (initial != null) set(initial);
    focus.addListener(() {
      if (focus.hasFocus) {
        text.selection = TextSelection(
          baseOffset: 0,
          extentOffset: text.text.length,
        );
      }
    });
  }

  final double example, min, max, step;

  /// What the number measures. Null when it is the same in all units.
  final Measure? measure;

  /// The step in US units.
  final double usStep;

  final text = TextEditingController();
  final focus = FocusNode();
  double _last;

  /// The number that was set, and how the field shows it. As long as nobody
  /// types, it stays exactly that number, however it is rounded there.
  (String, double)? _given;

  Units _units = Units.metric;
  Units get units => _units;

  /// The same number in other units.
  set units(Units u) {
    if (u == _units) return;
    final now = own;
    _units = u;
    if (now != null) set(now);
  }

  double _show(double v) => switch (measure) {
    final m? => units.show(m, v),
    null => v,
  };

  double _read(double v) => switch (measure) {
    final m? => units.read(m, v),
    null => v,
  };

  bool get _converts => measure != null && units != Units.metric;

  double get shownStep => _converts ? usStep : step;

  /// The example and the limits as they are shown.
  double get shownExample =>
      _converts ? _show(example).roundToDouble() : example;
  double get shownMin => _converts ? _show(min).ceilToDouble() : min;
  double get shownMax => _converts ? _show(max).floorToDouble() : max;

  bool get missing => text.text.isEmpty;

  /// As it stands in the field.
  double? get typed => readNumber(text.text, thousands: shownMax > 1000);

  /// The user's own number, if it can be used.
  double? get own {
    if (_given case (final shown, final v) when shown == text.text) {
      return v < min || v > max ? null : v;
    }
    final v = switch (typed) {
      null => null,
      final t => _read(t),
    };
    return v == null || v < min || v > max ? null : v;
  }

  /// To store it: the number in metric, or what was typed when that is none.
  String get stored => switch (own) {
    final v? => show(v),
    null => text.text,
  };

  /// The number to calculate with. Half a number changes nothing yet.
  double get value => missing ? example : _last = own ?? _last;

  static String show(double v) =>
      v == v.roundToDouble() ? '${v.round()}' : '$v';

  void set(double v) {
    text.text = _converts ? plainNumber(_show(v)) : show(v);
    _given = (text.text, v);
  }

  /// False at the last step, and when a step would go the wrong way.
  bool canMove({required bool up}) {
    final v = typed ?? _show(value);
    return missing || (up ? v < shownMax : v > shownMin);
  }

  bool move({required bool up}) {
    if (!canMove(up: up)) return false;
    final v = typed ?? (missing ? shownExample : _show(value));
    final step = shownStep;
    final next = ((up ? (v / step).floor() + 1 : (v / step).ceil() - 1) * step)
        .clamp(shownMin, shownMax);
    set(_read(next.toDouble()));
    return true;
  }

  void dispose() {
    text.dispose();
    focus.dispose();
  }
}

/// A name, and a number with less and more beside it. A tap on the number
/// opens the keyboard.
class NumberRow extends StatelessWidget {
  const NumberRow(
    this.entry, {
    required this.name,
    required this.unit,
    required this.onChanged,
    super.key,
    this.icon,
    this.problem,
    this.next,
  });

  final NumberEntry entry;
  final IconData? icon;
  final String name;
  final String unit;
  final VoidCallback onChanged;
  final String? problem;
  final NumberEntry? next;

  bool get _decimal =>
      entry.step < 1 ||
      entry.shownStep < 1 ||
      // A weight typed in pounds rarely is a whole one.
      entry.measure == Measure.weight;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final style = context.text.headlineSmall;
    bool step(bool up) {
      if (!entry.move(up: up)) return false;
      Feel.step(up: up);
      onChanged();
      return true;
    }

    return _Row(
      name: name,
      unit: unit,
      icon: icon,
      problem: problem,
      focused: entry.focus.hasFocus,
      children: [
        HoldButton(
          icon: AppIcons.remove,
          label: l.lessOf(name.toLowerCase()),
          enabled: entry.canMove(up: false),
          onStep: () => step(false),
        ),
        Expanded(
          child: Semantics(
            label: unit.isEmpty ? name : '$name, $unit',
            child: TextField(
              controller: entry.text,
              focusNode: entry.focus,
              textAlign: TextAlign.center,
              style: style,
              keyboardType: TextInputType.numberWithOptions(decimal: _decimal),
              textInputAction: next == null
                  ? TextInputAction.done
                  : TextInputAction.next,
              onSubmitted: (_) => next?.focus.requestFocus(),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(_decimal ? '[0-9.,]' : '[0-9]'),
                ),
                LengthLimitingTextInputFormatter(5),
              ],
              // Room for the line about a problem below the field.
              scrollPadding: const EdgeInsets.all(Gap.x80),
              decoration: InputDecoration(
                filled: false,
                // The cursor would stand in the middle of it.
                hintText: entry.focus.hasFocus
                    ? null
                    : plainNumber(entry.shownExample),
                hintStyle: style?.copyWith(color: Hue.ash),
                contentPadding: const EdgeInsets.symmetric(vertical: Gap.x13),
                focusedBorder: InputBorder.none,
              ),
              onChanged: (_) => onChanged(),
            ),
          ),
        ),
        HoldButton(
          icon: AppIcons.add,
          label: l.moreOf(name.toLowerCase()),
          enabled: entry.canMove(up: true),
          onStep: () => step(true),
        ),
      ],
    );
  }
}

/// A height in feet and inches. The number itself stays in cm.
class FeetRow extends StatefulWidget {
  const FeetRow(
    this.entry, {
    required this.name,
    required this.onChanged,
    super.key,
    this.icon,
    this.problem,
    this.next,
  });

  final NumberEntry entry;
  final IconData? icon;
  final String name;
  final VoidCallback onChanged;
  final String? problem;
  final NumberEntry? next;

  @override
  State<FeetRow> createState() => _FeetRowState();
}

class _FeetRowState extends State<FeetRow> {
  final _feet = TextEditingController(), _inches = TextEditingController();
  final _inchFocus = FocusNode();

  NumberEntry get _entry => widget.entry;

  @override
  void initState() {
    super.initState();
    _fill();
    _entry.text.addListener(_fill);
    _entry.focus.addListener(_select);
    _inchFocus.addListener(_select);
  }

  @override
  void dispose() {
    _entry.text.removeListener(_fill);
    _entry.focus.removeListener(_select);
    _feet.dispose();
    _inches.dispose();
    _inchFocus.dispose();
    super.dispose();
  }

  bool _typing = false;

  /// Shows the height that was set from outside.
  void _fill() {
    if (_typing) return;
    final all = _entry.typed?.round();
    _feet.text = all == null ? '' : '${all ~/ 12}';
    _inches.text = all == null ? '' : '${all % 12}';
  }

  void _select() {
    for (final (focus, text) in [
      (_entry.focus, _feet),
      (_inchFocus, _inches),
    ]) {
      if (focus.hasFocus) {
        text.selection = TextSelection(
          baseOffset: 0,
          extentOffset: text.text.length,
        );
      }
    }
    if (mounted) setState(() {});
  }

  void _typed({required bool feet}) {
    final ft = int.tryParse(_feet.text), inch = int.tryParse(_inches.text);
    _typing = true;
    if (ft == null) {
      _entry.text.text = '';
    } else {
      // To the millimetre, which is finer than anyone measures.
      final cm = (ft * 12 + (inch ?? 0)) * Measure.length.perUs;
      _entry.set((cm * 10).round() / 10);
    }
    _typing = false;
    widget.onChanged();
    // One digit is all the feet there are.
    if (feet && _feet.text.length == 1) _inchFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, name = widget.name;
    final style = context.text.titleLarge;
    final example = _entry.shownExample.round();
    bool step(bool up) {
      if (!_entry.move(up: up)) return false;
      Feel.step(up: up);
      widget.onChanged();
      return true;
    }

    Widget part(
      TextEditingController text,
      FocusNode focus,
      String unit,
      int example, {
      required bool feet,
    }) => Expanded(
      child: Row(
        // The number comes before its unit in every language.
        textDirection: TextDirection.ltr,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Semantics(
              label: '$name, $unit',
              child: TextField(
                controller: text,
                focusNode: focus,
                textAlign: TextAlign.end,
                style: style,
                keyboardType: TextInputType.number,
                textInputAction: feet || widget.next != null
                    ? TextInputAction.next
                    : TextInputAction.done,
                onSubmitted: (_) => feet
                    ? _inchFocus.requestFocus()
                    : widget.next?.focus.requestFocus(),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(feet ? 1 : 2),
                ],
                scrollPadding: const EdgeInsets.all(Gap.x80),
                decoration: InputDecoration(
                  filled: false,
                  hintText: focus.hasFocus || !_entry.missing
                      ? null
                      : '$example',
                  hintStyle: style?.copyWith(color: Hue.ash),
                  contentPadding: const EdgeInsets.symmetric(vertical: Gap.x13),
                  focusedBorder: InputBorder.none,
                ),
                onChanged: (_) => _typed(feet: feet),
              ),
            ),
          ),
          const SizedBox(width: Gap.x4),
          ExcludeSemantics(child: Text(unit, style: context.text.bodySmall)),
          const SizedBox(width: Gap.x9),
        ],
      ),
    );

    return _Row(
      name: name,
      unit: '',
      icon: widget.icon,
      problem: widget.problem,
      focused: _entry.focus.hasFocus || _inchFocus.hasFocus,
      children: [
        HoldButton(
          icon: AppIcons.remove,
          label: l.lessOf(name.toLowerCase()),
          enabled: _entry.canMove(up: false),
          onStep: () => step(false),
        ),
        Expanded(
          child: Row(
            // Feet come first in every language.
            textDirection: TextDirection.ltr,
            children: [
              part(_feet, _entry.focus, 'ft', example ~/ 12, feet: true),
              part(_inches, _inchFocus, 'in', example % 12, feet: false),
            ],
          ),
        ),
        HoldButton(
          icon: AppIcons.add,
          label: l.moreOf(name.toLowerCase()),
          enabled: _entry.canMove(up: true),
          onStep: () => step(true),
        ),
      ],
    );
  }
}

/// A name, its unit and the control beside them, or below with large text.
class _Row extends StatelessWidget {
  const _Row({
    required this.name,
    required this.unit,
    required this.icon,
    required this.problem,
    required this.focused,
    required this.children,
  });

  final String name, unit;
  final IconData? icon;
  final String? problem;
  final bool focused;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final label = ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x4,
        children: [
          WholeWords(name, style: context.text.titleMedium),
          if (unit.isNotEmpty) Text(unit, style: context.text.bodySmall),
        ],
      ),
    );
    final stepper = Container(
      decoration: BoxDecoration(
        color: Hue.plaster,
        borderRadius: Radii.input,
        border: Border.all(
          color: focused ? Hue.carbon : Hue.plaster,
          width: 1.5,
        ),
      ),
      child: Row(children: children),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (context.largeText) ...[
          label,
          const SizedBox(height: Gap.x7),
          stepper,
        ] else
          Row(
            spacing: Gap.x13,
            children: [
              if (icon != null && context.wide) Icon(icon),
              Expanded(child: label),
              SizedBox(width: 190, child: stepper),
            ],
          ),
        if (problem != null)
          Padding(
            padding: const EdgeInsets.only(top: Gap.x7),
            child: Semantics(
              liveRegion: true,
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: SignedLine(
                  AppIcons.warning,
                  problem!,
                  small: true,
                  fill: false,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
