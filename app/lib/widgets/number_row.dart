import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'controls.dart';
import 'whole_words.dart';
import 'signed_line.dart';

/// A number the user can step or type. Until then an example stands in.
class NumberEntry {
  NumberEntry({
    required this.example,
    required this.min,
    required this.max,
    this.step = 1,
    double? initial,
  }) : _last = initial ?? example {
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

  final text = TextEditingController();
  final focus = FocusNode();
  double _last;

  bool get missing => text.text.isEmpty;

  double? get typed => readNumber(text.text, thousands: max > 1000);

  /// The user's own number, if it can be used.
  double? get own {
    final v = typed;
    return v == null || v < min || v > max ? null : v;
  }

  /// The number to calculate with. Half a number changes nothing yet.
  double get value => missing ? example : _last = own ?? _last;

  static String show(double v) =>
      v == v.roundToDouble() ? '${v.round()}' : '$v';

  void set(double v) => text.text = show(v);

  /// False at the last step, and when a step would go the wrong way.
  bool canMove({required bool up}) {
    final v = typed ?? value;
    return missing || (up ? v < max : v > min);
  }

  bool move({required bool up}) {
    if (!canMove(up: up)) return false;
    final v = typed ?? value;
    final next = ((up ? (v / step).floor() + 1 : (v / step).ceil() - 1) * step)
        .clamp(min, max);
    set(next.toDouble());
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
          color: entry.focus.hasFocus ? Hue.carbon : Hue.plaster,
          width: 1.5,
        ),
      ),
      child: Row(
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
                keyboardType: TextInputType.numberWithOptions(
                  decimal: entry.step < 1,
                ),
                textInputAction: next == null
                    ? TextInputAction.done
                    : TextInputAction.next,
                onSubmitted: (_) => next?.focus.requestFocus(),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(entry.step < 1 ? '[0-9.,]' : '[0-9]'),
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
                      : NumberEntry.show(entry.example),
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
      ),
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
