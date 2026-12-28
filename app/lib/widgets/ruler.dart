import 'dart:math' as math;

import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import '../core/units.dart';
import 'controls.dart';
import 'number_row.dart';

/// A number that is pulled along a scale. A tap on the number types it. It
/// stands on an example in gray until it is touched. See Onboarding in
/// DESIGN.md.
class Ruler extends StatefulWidget {
  const Ruler(
    this.entry, {
    required this.name,
    required this.unit,
    required this.onChanged,
    super.key,
    this.long = 10,
    this.middle = 5,
  });

  final NumberEntry entry;
  final String name, unit;
  final VoidCallback onChanged;

  /// After how many steps a line is long or a little longer.
  final int long, middle;

  @override
  State<Ruler> createState() => _RulerState();
}

class _RulerState extends State<Ruler> with SingleTickerProviderStateMixin {
  static const _gap = 11.0;

  NumberEntry get _e => widget.entry;

  /// The place under the needle, in steps from zero.
  late final _at = AnimationController.unbounded(vsync: this, value: _now)
    ..addListener(_passed);
  late int _step = _now.round();
  bool _pulls = false;

  double get _least => _e.shownMin / _e.shownStep;
  double get _most => _e.shownMax / _e.shownStep;
  double get _now => (_shown / _e.shownStep).clamp(_least, _most);

  bool get _feet => _e.measure == Measure.length && _e.units == Units.us;

  /// The number in the units of the user.
  double get _shown => switch (_e.own) {
    null => _e.shownExample,
    final v => switch (_e.measure) {
      final m? => _e.units.show(m, v),
      null => v,
    },
  };

  String _text(double v) => _feet
      ? '${v.round() ~/ 12} ft ${v.round() % 12} in'
      : _e.shownStep < 1
      ? v.toStringAsFixed(1)
      : fmt(v);

  @override
  void initState() {
    super.initState();
    _e.text.addListener(_typed);
  }

  @override
  void didUpdateWidget(Ruler old) {
    super.didUpdateWidget(old);
    if (old.entry != _e) {
      old.entry.text.removeListener(_typed);
      _e.text.addListener(_typed);
    }
    // Other units, or an answer that was filled in.
    if (!_pulls && !_at.isAnimating) _jump();
  }

  @override
  void dispose() {
    _e.text.removeListener(_typed);
    _at.dispose();
    super.dispose();
  }

  void _typed() {
    if (!_pulls) _jump();
  }

  void _jump() {
    if (!mounted || (_at.value - _now).abs() < 1e-6) return;
    _pulls = true;
    _step = _now.round();
    _at.value = _now;
    _pulls = false;
  }

  /// Every line that passes the needle is the new number.
  void _passed() {
    final s = _at.value.clamp(_least, _most).round();
    if (s == _step) return;
    _step = s;
    if (_pulls) _take();
  }

  void _take() {
    final v = _step * _e.shownStep;
    _e.set(switch (_e.measure) {
      final m? => _e.units.read(m, v),
      null => v,
    });
    Feel.notch((_step - _least) / (_most - _least));
    widget.onChanged();
  }

  void _pull(DragUpdateDetails d) {
    _pulls = true;
    var by = -d.delta.dx / _gap;
    // It gives a little at the ends.
    if (_at.value < _least && by < 0 || _at.value > _most && by > 0) by /= 4;
    _at.value += by;
  }

  Future<void> _let(DragEndDetails d) async {
    final speed = -(d.primaryVelocity ?? 0) / _gap;
    final far = FrictionSimulation(0.05, _at.value, speed).finalX;
    final to = far.clamp(_least, _most).roundToDouble();
    final off = (to - _at.value).abs();
    if (off > 0) {
      await _at.animateTo(
        to,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : Duration(milliseconds: (180 + 260 * math.log(1 + off)).round()),
        curve: Curves.easeOutQuart,
      );
    }
    if (!mounted || _at.isAnimating) return;
    // The number under the needle is also one that was only touched.
    if (_e.missing) _take();
    _pulls = false;
  }

  void _by(int steps) {
    if (!_e.move(up: steps > 0)) return Feel.end();
    Feel.step(up: steps > 0);
    widget.onChanged();
    _jump();
  }

  Future<void> _type() async {
    Feel.select();
    await showAppSheet<void>(
      context,
      title: widget.name,
      builder: (sheet) => _Typing(
        _e,
        name: widget.name,
        unit: widget.unit,
        feet: _feet,
        onChanged: widget.onChanged,
      ),
    );
  }

  /// The number pulls as well as the scale below it.
  Widget _pulling({required Widget child, GestureTapUpCallback? onTapUp}) =>
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: onTapUp == null,
        onHorizontalDragDown: (_) => _at.stop(),
        onHorizontalDragUpdate: _pull,
        onHorizontalDragEnd: _let,
        onTapUp: onTapUp,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l, shown = _text(_shown);
    final said = _feet ? shown : '$shown ${widget.unit}';
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _pulling(
          child: SizedBox(
            width: double.infinity,
            child: Center(
              heightFactor: 1,
              child: Semantics(
                button: true,
                label: '${widget.name}, $said',
                hint: l.typeNumber,
                excludeSemantics: true,
                onTap: _type,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _type,
                  child: MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.3,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        // A number and its unit, in every language.
                        textDirection: TextDirection.ltr,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        spacing: Gap.x7,
                        children: [
                          Text(
                            shown,
                            style: CountStyle.of(context, gray: _e.own == null),
                          ),
                          if (!_feet)
                            Text(widget.unit, style: context.text.titleMedium),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: Gap.x9),
        Semantics(
          slider: true,
          label: widget.name,
          value: said,
          increasedValue: _text(_shown + _e.shownStep),
          decreasedValue: _text(_shown - _e.shownStep),
          onIncrease: () => _by(1),
          onDecrease: () => _by(-1),
          child: _pulling(
            onTapUp: (d) =>
                _by(d.localPosition.dx > context.size!.width / 2 ? 1 : -1),
            child: RepaintBoundary(
              child: CustomPaint(
                size: const Size(double.infinity, 76),
                painter: _Scale(
                  _at,
                  least: _least,
                  most: _most,
                  long: widget.long,
                  middle: widget.middle,
                  name: (s) => _feet
                      ? '${s ~/ 12} ft'
                      : fmt((s * _e.shownStep).roundToDouble()),
                  style: context.text.bodySmall!.copyWith(fontSize: 13),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The large number above a scale.
abstract final class CountStyle {
  static TextStyle of(BuildContext context, {required bool gray}) =>
      numberText.displaySmall!.copyWith(
        color: gray ? Hue.ash : Hue.obsidian,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

class _Scale extends CustomPainter {
  _Scale(
    this.at, {
    required this.least,
    required this.most,
    required this.long,
    required this.middle,
    required this.name,
    required this.style,
  }) : super(repaint: at);

  final Animation<double> at;
  final double least, most;
  final int long, middle;
  final String Function(int) name;
  final TextStyle style;

  @override
  void paint(Canvas canvas, Size size) {
    const gap = _RulerState._gap;
    final x = size.width / 2, half = (x / gap).ceil() + long;
    final line = Paint()
      ..color = Hue.carbon
      ..strokeWidth = 1;
    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    final now = at.value;
    final from = math.max(least.ceil(), now.floor() - half);
    final to = math.min(most.floor(), now.ceil() + half);
    for (var s = from; s <= to; s++) {
      final dx = x + (s - now) * gap;
      final big = s % long == 0;
      canvas.drawLine(
        Offset(dx, 0),
        Offset(dx, big ? 34 : (s % middle == 0 ? 24 : 14)),
        line,
      );
      if (!big) continue;
      final text = TextPainter(
        text: TextSpan(text: name(s), style: style),
        textDirection: TextDirection.ltr,
      )..layout();
      text
        ..paint(canvas, Offset(dx - text.width / 2, 44))
        ..dispose();
    }
    canvas
      ..restore()
      ..drawLine(
        Offset(x, -4),
        Offset(x, 40),
        Paint()
          ..color = Hue.carbon
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 4,
      );
  }

  @override
  bool shouldRepaint(_Scale old) =>
      old.least != least || old.most != most || old.name != name;
}

/// The number as text, for those who rather type.
class _Typing extends StatefulWidget {
  const _Typing(
    this.entry, {
    required this.name,
    required this.unit,
    required this.feet,
    required this.onChanged,
  });

  final NumberEntry entry;
  final String name, unit;
  final bool feet;
  final VoidCallback onChanged;

  @override
  State<_Typing> createState() => _TypingState();
}

class _TypingState extends State<_Typing> {
  NumberEntry get _e => widget.entry;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _e.focus.requestFocus();
    });
  }

  void _changed() {
    setState(() {});
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    String limit(double v) =>
        widget.feet ? '${v.round() ~/ 12} ft ${v.round() % 12} in' : fmt(v);
    final wrong = !_e.missing && _e.own == null
        ? l.typeBetween(limit(_e.shownMin), limit(_e.shownMax))
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.feet)
          FeetRow(_e, name: widget.name, problem: wrong, onChanged: _changed)
        else
          NumberRow(
            _e,
            name: widget.name,
            unit: widget.unit,
            problem: wrong,
            onChanged: _changed,
          ),
        const SizedBox(height: Gap.x18),
        FilledButton(
          onPressed: wrong == null ? () => Navigator.pop(context) : null,
          child: Text(l.done),
        ),
      ],
    );
  }
}
