import 'dart:async';

import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'common.dart';

/// Chooses a time of the day by spinning wheels: the hour, the minutes in
/// steps of five, and the half of the day where people write it.
///
/// [onChanged] gets the time in minutes as soon as the wheels rest, so there
/// is nothing to save. [onTurned] hears of each number that passes, for a
/// page that closes while a wheel still turns.
class TimeWheels extends StatefulWidget {
  const TimeWheels({
    required this.minutes,
    required this.onChanged,
    super.key,
    this.onTurned,
  });

  final int minutes;
  final void Function(int minutes) onChanged;
  final void Function(int minutes)? onTurned;

  @override
  State<TimeWheels> createState() => _TimeWheelsState();
}

class _TimeWheelsState extends State<TimeWheels> {
  static const _step = 5;
  late int _hour = widget.minutes ~/ 60;
  late int _minute = widget.minutes % 60;

  /// A time between two steps stays on its wheel until it is changed.
  late final List<int> _minutes = {
    for (var m = 0; m < 60; m += _step) m,
    _minute,
  }.toList()..sort();
  late int _told = widget.minutes;
  Timer? _rest;

  @override
  void dispose() {
    _rest?.cancel();
    super.dispose();
  }

  int get _now => _hour * 60 + _minute;

  void _moved(VoidCallback change) {
    setState(change);
    widget.onTurned?.call(_now);
    _rest?.cancel();
    _rest = Timer(const Duration(milliseconds: 350), () {
      if (_now == _told) return;
      _told = _now;
      widget.onChanged(_now);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    // "h a" or "a h" where the day has two halves, "HH" elsewhere.
    final pattern = clock24
        ? 'HH:mm'
        : DateFormat.jm(l.localeName).pattern ?? 'HH:mm';
    final halves = !pattern.contains('H');
    final halfFirst = halves && pattern.indexOf('a') < pattern.indexOf('h');
    String write(String skeleton, int hour, int minute) => DateFormat(
      skeleton,
      l.localeName,
    ).format(DateTime(2000, 1, 1, hour, minute));

    final half = !halves
        ? null
        : _Wheel(
            name: l.timeHalf,
            count: 2,
            at: _hour ~/ 12,
            text: (i) => write('a', i * 12, 0),
            onChanged: (i) => _moved(() => _hour = _hour % 12 + i * 12),
          );
    final hour = _Wheel(
      name: l.timeHour,
      count: halves ? 12 : 24,
      loops: true,
      at: halves ? _hour % 12 : _hour,
      text: (i) => write(halves ? 'h' : 'HH', i, 0),
      onChanged: (i) => _moved(() => _hour = halves ? _hour ~/ 12 * 12 + i : i),
    );
    final minute = _Wheel(
      name: l.timeMinutes,
      count: _minutes.length,
      loops: true,
      at: _minutes.indexOf(_minute),
      text: (i) => write('mm', 0, _minutes[i]),
      onChanged: (i) => _moved(() => _minute = _minutes[i]),
    );
    final tall = _Wheel.rowOf(context);
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: tall,
          decoration: const BoxDecoration(
            color: Hue.plaster,
            borderRadius: Radii.input,
          ),
        ),
        // The hour stands before the minutes in every language.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (half != null && halfFirst) Expanded(child: half),
            Expanded(
              flex: 2,
              child: Row(
                textDirection: TextDirection.ltr,
                children: [
                  Expanded(child: hour),
                  ExcludeSemantics(
                    child: Text(':', style: context.text.headlineSmall),
                  ),
                  Expanded(child: minute),
                ],
              ),
            ),
            if (half != null && !halfFirst) Expanded(child: half),
          ],
        ),
      ],
    );
  }
}

/// One wheel. A finger spins it, and a tap on a number brings it to the
/// middle.
class _Wheel extends StatefulWidget {
  const _Wheel({
    required this.name,
    required this.count,
    required this.at,
    required this.text,
    required this.onChanged,
    this.loops = false,
  });

  /// Read by screen readers.
  final String name;
  final int count;
  final int at;
  final String Function(int) text;
  final void Function(int) onChanged;

  /// Goes round: after the last number comes the first.
  final bool loops;

  static double rowOf(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(Gap.x42).clamp(48, 84);

  @override
  State<_Wheel> createState() => _WheelState();
}

class _WheelState extends State<_Wheel> {
  late final _scroll = FixedExtentScrollController(initialItem: widget.at);

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _to(int item) => MediaQuery.disableAnimationsOf(context)
      ? _scroll.jumpToItem(item)
      : _scroll.animateToItem(
          item,
          duration: Motion.quick,
          curve: Motion.curve,
        );

  void _by(int steps) {
    final to = _scroll.selectedItem + steps;
    if (widget.loops || to >= 0 && to < widget.count) _to(to);
  }

  @override
  Widget build(BuildContext context) {
    final w = widget, row = _Wheel.rowOf(context);
    final style = CountTo.figures(context.text.headlineSmall);
    String text(int i) => w.text(i % w.count);
    final up = w.loops || w.at < w.count - 1, down = w.loops || w.at > 0;
    return Semantics(
      container: true,
      slider: true,
      label: w.name,
      value: text(w.at),
      increasedValue: up ? text(w.at + 1) : null,
      decreasedValue: down ? text(w.at - 1 + w.count) : null,
      onIncrease: up ? () => _by(1) : null,
      onDecrease: down ? () => _by(-1) : null,
      child: ExcludeSemantics(
        child: SizedBox(
          height: row * 3,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (d) => _by((d.localPosition.dy / row).floor() - 1),
            child: ListWheelScrollView.useDelegate(
              controller: _scroll,
              itemExtent: row,
              physics: const FixedExtentScrollPhysics(),
              // Nearly flat, like everything else in the app.
              diameterRatio: 8,
              perspective: 0.0001,
              overAndUnderCenterOpacity: 0.4,
              onSelectedItemChanged: (i) {
                Feel.spin();
                w.onChanged(i % w.count);
              },
              childDelegate: w.loops
                  ? ListWheelChildLoopingListDelegate(
                      children: [
                        for (var i = 0; i < w.count; i++) _row(text(i), style),
                      ],
                    )
                  : ListWheelChildListDelegate(
                      children: [
                        for (var i = 0; i < w.count; i++) _row(text(i), style),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String text, TextStyle? style) => Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.x4),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(text, maxLines: 1, style: style),
      ),
    ),
  );
}
