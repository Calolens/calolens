import 'dart:math' as math;

import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/surfaces.dart';

/// A bar for each day. A touch or a slide along the chart picks a day, a
/// second touch lets it go. The last day is today, drawn with stripes because
/// it is not over.
class DayBars extends StatelessWidget {
  const DayBars({
    required this.days,
    required this.values,
    required this.words,
    required this.valueWords,
    required this.picked,
    required this.onPick,
    super.key,
    this.line,
  });

  final List<DateTime> days;

  /// Null for a day without entries.
  final List<double?> values;

  /// The whole chart in words.
  final String words;
  final String Function(int) valueWords;
  final int? picked;
  final ValueChanged<int?> onPick;

  /// A dashed line to compare with: its name and its amount.
  final (String, double)? line;

  static const _height = 180.0;

  /// Room for the upper half of a label beside the highest point.
  static const _head = 18.0;

  @override
  Widget build(BuildContext context) => _FixedText(
    builder: (context) => LayoutBuilder(
      builder: (context, box) {
        final l = context.l, small = context.text.bodySmall!, n = days.length;
        final week = n <= 7;
        final now = _widthOf(context, l.today, small);
        final side = line == null
            ? 0.0
            : Gap.x7 +
                  math.max(
                    _widthOf(context, line!.$1, small),
                    _widthOf(context, fmt(line!.$2), small),
                  );
        // Today is a long word and never runs into the day before.
        final plot = week
            ? math.min(box.maxWidth - side, (box.maxWidth - now) / (n - 1) * n)
            : box.maxWidth - side;
        final cell = plot / n;
        final top = [
          for (final v in values) v ?? 0,
          line?.$2 ?? 0,
          1.0,
        ].reduce(math.max);
        double y(double v) => _height - (_height - _head) * v / top;

        // Short names, or single letters where three do not fit.
        final names = DateFormat.E(l.localeName);
        final roomy = days
            .take(7)
            .every((d) => _widthOf(context, names.format(d), small) <= cell);
        final weekday = roomy ? names : DateFormat.EEEEE(l.localeName);
        final date = DateFormat('d MMM', l.localeName);
        String name(int i) => !week
            ? date.format(days[i])
            : i == n - 1 && i != picked
            ? l.today
            : weekday.format(days[i]);
        final long = _widthOf(context, date.format(days.first), small);
        final every = week
            ? 1
            : cell * 7 < long + Gap.x9
            ? 14
            : 7;

        return _Touch(
          words: words,
          count: n,
          picked: picked,
          valueWords: valueWords,
          at: (dx) => (dx / cell).floor().clamp(0, n - 1),
          level: (i) => (values[i] ?? 0) / top,
          onPick: onPick,
          child: SizedBox(
            height: _height + 31,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                PositionedDirectional(
                  start: 0,
                  top: 0,
                  width: plot,
                  height: _height,
                  child: _Grow(
                    // The bars grow again when the period changes.
                    key: ValueKey(n),
                    builder: (t) => Turned(
                      child: CustomPaint(
                        painter: _BarsPainter(
                          values: values,
                          top: top,
                          head: _head,
                          line: line?.$2,
                          picked: picked,
                          grow: t,
                          thick: week,
                        ),
                      ),
                    ),
                  ),
                ),
                if (line case (final name, final value))
                  PositionedDirectional(
                    end: 0,
                    top: y(value),
                    child: FractionalTranslation(
                      translation: const Offset(0, -0.5),
                      child: Text(
                        '$name\n${fmt(value)}',
                        textAlign: TextAlign.end,
                        style: small.copyWith(
                          color: Hue.obsidian,
                          // The hanging letters of Urdu need their line.
                          height: small.height! > 1.5 ? null : 1.15,
                        ),
                      ),
                    ),
                  ),
                for (var i = n - 1; i >= 0; i -= every)
                  if (i != picked &&
                      (week ||
                          // Room for the whole date, also beside the picked.
                          cell * (i + 0.5) >= long / 2 &&
                              ((picked ?? n * 2) - i).abs() * cell >
                                  long + Gap.x9))
                    _label(
                      // Today is a long word. It moves away from its neighbour.
                      week && i == n - 1
                          ? math.max(cell * (i + 0.5), cell * i + now / 2)
                          : cell * (i + 0.5),
                      box.maxWidth,
                      Text(
                        !week && i == n - 1 ? l.today : name(i),
                        style: small,
                      ),
                    ),
                if (picked case final int i)
                  _label(
                    cell * (i + 0.5),
                    box.maxWidth,
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Gap.x4,
                        vertical: 2,
                      ),
                      constraints: const BoxConstraints(minWidth: 24),
                      decoration: const BoxDecoration(
                        color: Hue.carbon,
                        borderRadius: Radii.nav,
                      ),
                      child: Text(
                        name(i),
                        textAlign: TextAlign.center,
                        style: small.copyWith(color: Hue.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );

  /// Centred under its bar, but never outside the chart.
  Widget _label(double x, double width, Widget child) => PositionedDirectional(
    start: 0,
    top: _height + Gap.x7,
    width: width,
    height: 24,
    child: Builder(
      builder: (context) => CustomSingleChildLayout(
        delegate: _Centred(
          Directionality.of(context) == TextDirection.rtl ? width - x : x,
        ),
        child: child,
      ),
    ),
  );
}

class _Centred extends SingleChildLayoutDelegate {
  const _Centred(this.x);

  final double x;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints c) => c.loosen();

  @override
  Offset getPositionForChild(Size size, Size child) => Offset(
    (x - child.width / 2).clamp(0, math.max(0, size.width - child.width)),
    (size.height - child.height) / 2,
  );

  @override
  bool shouldRelayout(_Centred old) => old.x != x;
}

class _BarsPainter extends CustomPainter {
  const _BarsPainter({
    required this.values,
    required this.top,
    required this.head,
    required this.line,
    required this.picked,
    required this.grow,
    required this.thick,
  });

  final List<double?> values;
  final double top;
  final double head;
  final double? line;
  final int? picked;

  /// 0 to 1 while the bars grow.
  final double grow;
  final bool thick;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / values.length;
    final wide = thick ? math.min(cell - Gap.x7, Gap.x31) : cell * 0.66;
    final base = size.height - 0.5;
    final reach = base - head;
    final solid = Path();
    final thin = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (final (i, v) in values.indexed) {
      final ink = picked == null || picked == i ? Hue.carbon : Hue.slate;
      final x = cell * (i + 0.5);
      if (v == null) {
        final r = math.min(wide, Gap.x18) / 2;
        canvas.drawCircle(
          Offset(x, base - r - Gap.x4),
          r - 0.5,
          thin..color = ink,
        );
        continue;
      }
      final high = math.max(wide / 2, reach * v / top * grow);
      final corner = Radius.circular(math.min(Radii.nav.topLeft.x, wide / 2));
      final bar = RRect.fromLTRBAndCorners(
        x - wide / 2,
        base - high,
        x + wide / 2,
        base,
        topLeft: corner,
        topRight: corner,
      );
      if (i < values.length - 1) {
        canvas.drawRRect(bar, Paint()..color = ink);
        solid.addRRect(bar);
        continue;
      }
      _striped(canvas, bar, ink, thick: thick);
    }
    canvas.drawLine(
      Offset(0, base),
      Offset(size.width, base),
      thin..color = Hue.carbon,
    );
    if (line case final double v) {
      final y = base - reach * v / top;
      _dashes(canvas, y, size.width, Hue.carbon);
      // White where it crosses a bar, so that it is seen all the way.
      canvas
        ..save()
        ..clipPath(solid);
      _dashes(canvas, y, size.width, Hue.white);
      canvas.restore();
    }
  }

  void _dashes(Canvas canvas, double y, double width, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    for (var x = 0.0; x < width; x += Gap.x9) {
      canvas.drawLine(Offset(x, y), Offset(math.min(x + 5, width), y), paint);
    }
  }

  @override
  bool shouldRepaint(_BarsPainter old) =>
      old.values != values ||
      old.picked != picked ||
      old.grow != grow ||
      old.line != line ||
      old.top != top;
}

/// White with a line around it and slanted lines inside.
void _striped(Canvas canvas, RRect shape, Color ink, {required bool thick}) {
  canvas
    ..drawRRect(shape, Paint()..color = Hue.white)
    ..save()
    ..clipRRect(shape);
  final stripe = Paint()
    ..color = ink
    ..strokeWidth = thick ? 2 : 1;
  for (
    var y = shape.bottom + shape.width;
    y > shape.top;
    y -= thick ? Gap.x7 : Gap.x4
  ) {
    canvas.drawLine(
      Offset(shape.left, y),
      Offset(shape.right, y - shape.width),
      stripe,
    );
  }
  canvas
    ..restore()
    ..drawRRect(
      shape.deflate(0.5),
      Paint()
        ..color = ink
        ..style = PaintingStyle.stroke,
    );
}

/// A small mark that explains the chart: stripes for today, or an empty
/// circle for a day without entries.
class KeyMark extends StatelessWidget {
  const KeyMark({required this.striped, super.key});

  final bool striped;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: const Size.square(13), painter: _KeyPainter(striped));
}

class _KeyPainter extends CustomPainter {
  const _KeyPainter(this.striped);

  final bool striped;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Offset.zero & size;
    if (striped) {
      final corner = Radius.circular(size.width / 3);
      _striped(
        canvas,
        RRect.fromRectAndRadius(box, corner),
        Hue.carbon,
        thick: false,
      );
    } else {
      canvas.drawCircle(
        box.center,
        size.width / 2 - 0.5,
        Paint()
          ..color = Hue.carbon
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(_KeyPainter old) => old.striped != striped;
}

/// A line through the weights, with a dot on the last one.
class WeightLine extends StatelessWidget {
  const WeightLine({
    required this.points,
    required this.from,
    required this.length,
    required this.words,
    required this.valueWords,
    required this.picked,
    required this.onPick,
    super.key,
    this.least = 1.5,
  });

  /// At least two, in the order of time, in the units they are shown in.
  final List<(DateTime, double)> points;
  final DateTime from;

  /// Days from left to right.
  final int length;
  final String words;
  final String Function(int) valueWords;
  final int? picked;
  final ValueChanged<int?> onPick;

  /// The least there is from bottom to top.
  final double least;

  static const _height = 105.0;

  @override
  Widget build(BuildContext context) => _FixedText(
    builder: (context) => LayoutBuilder(
      builder: (context, box) {
        final l = context.l, small = context.text.bodySmall!;
        final all = [for (final p in points) p.$2];
        final low = all.reduce(math.min), high = all.reduce(math.max);
        // So that small changes look small.
        final span = math.max(least, high - low);
        final floor = (low + high - span) / 2;
        final side =
            Gap.x9 +
            math.max(
              _widthOf(context, high.toStringAsFixed(1), small),
              _widthOf(context, low.toStringAsFixed(1), small),
            );
        const edge = Gap.x9;
        final wide = box.maxWidth - side - 2 * edge;
        Offset place((DateTime, double) p) => Offset(
          // Hours, because a day can have 23 or 25 of them.
          edge +
              wide *
                  (p.$1.difference(from).inHours / 24).round() /
                  (length - 1),
          edge + (_height - 2 * edge) * (1 - (p.$2 - floor) / span),
        );
        final at = [for (final p in points) place(p)];
        Widget mark(double kg) => PositionedDirectional(
          end: 0,
          top: place((from, kg)).dy,
          child: FractionalTranslation(
            translation: const Offset(0, -0.5),
            child: Text(
              kg.toStringAsFixed(1),
              style: small.copyWith(color: Hue.obsidian),
            ),
          ),
        );

        return _Touch(
          words: words,
          count: points.length,
          picked: picked,
          valueWords: valueWords,
          at: (dx) {
            var best = 0;
            for (var i = 1; i < at.length; i++) {
              if ((at[i].dx - dx).abs() < (at[best].dx - dx).abs()) best = i;
            }
            return best;
          },
          level: (i) => (all[i] - floor) / span,
          onPick: onPick,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: _height,
                child: Stack(
                  children: [
                    PositionedDirectional(
                      start: 0,
                      end: side,
                      top: 0,
                      bottom: 0,
                      child: _Grow(
                        key: ValueKey(length),
                        builder: (t) => Turned(
                          child: CustomPaint(
                            painter: _LinePainter(at, picked, t),
                          ),
                        ),
                      ),
                    ),
                    mark(high),
                    if (high - low >= 0.5) mark(low),
                  ],
                ),
              ),
              const SizedBox(height: Gap.x7),
              Padding(
                padding: EdgeInsetsDirectional.only(end: side),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateFormat('d MMM', l.localeName).format(from),
                      style: small,
                    ),
                    Text(l.today, style: small),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

class _LinePainter extends CustomPainter {
  const _LinePainter(this.at, this.picked, this.grow);

  final List<Offset> at;
  final int? picked;
  final double grow;

  @override
  void paint(Canvas canvas, Size size) {
    final base = size.height - 0.5;
    final thin = Paint()
      ..color = Hue.carbon
      ..strokeWidth = 1;
    canvas
      ..drawLine(Offset(0, base), Offset(size.width, base), thin)
      ..save()
      ..clipRect(Rect.fromLTWH(0, 0, size.width * grow, size.height));
    if (picked case final int i) {
      canvas.drawLine(at[i], Offset(at[i].dx, base), thin);
    }
    canvas.drawPath(
      Path()..addPolygon(at, false),
      Paint()
        ..color = Hue.carbon
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    final black = Paint()..color = Hue.carbon;
    canvas.drawCircle(at.last, 4.5, black);
    if (picked case final int i) {
      canvas
        ..drawCircle(at[i], 8, black)
        ..drawCircle(at[i], 5, Paint()..color = Hue.white);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      old.at != at || old.picked != picked || old.grow != grow;
}

/// Turns a finger, or a screen reader's up and down, into a picked entry.
class _Touch extends StatefulWidget {
  const _Touch({
    required this.words,
    required this.count,
    required this.picked,
    required this.valueWords,
    required this.at,
    required this.level,
    required this.onPick,
    required this.child,
  });

  final String words;
  final int count;
  final int? picked;
  final String Function(int) valueWords;

  /// The entry under a distance from the start.
  final int Function(double) at;

  /// How high an entry stands, from 0 to 1. A finger feels it.
  final double Function(int) level;
  final ValueChanged<int?> onPick;
  final Widget child;

  @override
  State<_Touch> createState() => _TouchState();
}

class _TouchState extends State<_Touch> {
  /// A finger can move several times before the page is drawn again.
  late int? _last = widget.picked;

  @override
  void didUpdateWidget(_Touch old) {
    super.didUpdateWidget(old);
    _last = widget.picked;
  }

  void _to(int? i) {
    if (i == _last) return;
    _last = i;
    i == null ? Feel.select() : Feel.level(widget.level(i));
    widget.onPick(i);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.picked, count = widget.count;
    // Time runs the way the text does.
    int at(double dx) => widget.at(
      Directionality.of(context) == TextDirection.rtl
          ? context.size!.width - dx
          : dx,
    );
    final up = p == null ? count - 1 : p + 1, down = (p ?? count) - 1;
    return Semantics(
      container: true,
      label: widget.words,
      value: p == null ? null : widget.valueWords(p),
      increasedValue: p == null || up >= count ? null : widget.valueWords(up),
      decreasedValue: p == null || down < 0 ? null : widget.valueWords(down),
      onIncrease: up < count ? () => _to(up) : null,
      onDecrease: down >= 0 ? () => _to(down) : null,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTapUp: (d) {
          final i = at(d.localPosition.dx);
          _to(i == p ? null : i);
        },
        onHorizontalDragStart: (d) => _to(at(d.localPosition.dx)),
        onHorizontalDragUpdate: (d) => _to(at(d.localPosition.dx)),
        child: widget.child,
      ),
    );
  }
}

/// Runs from 0 to 1 once.
class _Grow extends StatelessWidget {
  const _Grow({required this.builder, super.key});

  final Widget Function(double) builder;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Motion.of(context, Motion.count),
    curve: Motion.curve,
    builder: (_, t, _) => builder(t),
  );
}

/// Chart labels have fixed room, so they grow only a little.
class _FixedText extends StatelessWidget {
  const _FixedText({required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.15,
    child: Builder(builder: builder),
  );
}

double _widthOf(BuildContext context, String text, TextStyle style) {
  final p = TextPainter(
    text: TextSpan(text: text, style: style),
    locale: Localizations.maybeLocaleOf(context),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
  )..layout();
  final w = p.width;
  p.dispose();
  return w;
}
