import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';
import '../../core/theme.dart';
import '../../widgets/finder.dart';
import 'table_sight.dart';
import 'text_finder.dart';

/// How far the reading of a table is.
@immutable
class TableProgress {
  const TableProgress(this.now, {this.before, this.looks = 0});

  /// What the present picture shows so far.
  final TableSight now;

  /// The last picture that was read, when there was one.
  final TableSight? before;

  /// How many pictures were read before this one.
  final int looks;

  /// The rows of the earlier picture, moved along with the packet.
  List<TextPlace> get earlier {
    final old = before;
    if (old == null) return const [];
    // How far most rows went since. The frames say less about it, because the
    // table may be only half seen again.
    final dx = <double>[];
    final dy = <double>[];
    for (final r in now.rows) {
      TextPlace? near;
      var least = r.height * 4;
      for (final o in old.rows) {
        if ((o.width - r.width).abs() > r.width * 0.15) continue;
        final far = (o.x - r.x).abs() + (o.y - r.y).abs();
        if (far < least) (near, least) = (o, far);
      }
      if (near == null) continue;
      dx.add(r.x - near.x);
      dy.add(r.y - near.y);
    }
    if (dx.isEmpty) return old.rows;
    final x = (dx..sort())[dx.length ~/ 2];
    final y = (dy..sort())[dy.length ~/ 2];
    return [
      for (final r in old.rows)
        TextPlace(r.x + x, r.y + y, r.width, r.height, r.angle),
    ];
  }

  /// How strong the yellow is after [looks] pictures: more with each, so that
  /// it never goes back.
  static double strength(int looks) =>
      looks == 0 ? 0 : math.min(0.6, 0.35 + 0.125 * (looks - 1));
}

/// Draws on the live video what the scanner sees: corners at the edge, which
/// close around a nutrition table as soon as one is found, a sticker over
/// every row that was read, and one over a barcode.
class ScanMark extends StatefulWidget {
  const ScanMark({
    required this.progress,
    required this.video,
    super.key,
    this.code,
  });

  final ValueListenable<TableProgress?> progress;

  /// Where the whole camera picture is, also what is cut off. Null before the
  /// first one.
  final Rect? video;

  /// The corners of a barcode.
  final List<Offset>? code;

  @override
  State<ScanMark> createState() => _ScanMarkState();
}

class _ScanMarkState extends State<ScanMark> with TickerProviderStateMixin {
  late final _move = AnimationController(vsync: this, value: 1);
  late final _light = AnimationController(vsync: this, value: 1);

  /// Null stands for the edge of the video.
  _Frame? _from;
  _Frame? _to;
  TableProgress? _shown;

  /// How many of the rows were there before the last change.
  int _old = 0;

  @override
  void initState() {
    super.initState();
    widget.progress.addListener(_changed);
  }

  @override
  void didUpdateWidget(ScanMark old) {
    super.didUpdateWidget(old);
    if (old.progress == widget.progress) return;
    old.progress.removeListener(_changed);
    widget.progress.addListener(_changed);
  }

  @override
  void dispose() {
    widget.progress.removeListener(_changed);
    _move.dispose();
    _light.dispose();
    super.dispose();
  }

  void _changed() {
    final next = widget.progress.value;
    final size = context.size;
    if (size == null) return;
    final to = _frameOf(next);
    if (to != _to) {
      _from = _Frame.between(
        _from ?? _Frame.edge(size),
        _to ?? _Frame.edge(size),
        Motion.curve.transform(_move.value),
      );
      _to = to;
      _start(_move, Motion.move);
    }
    final same = next?.looks == _shown?.looks && next?.before == _shown?.before;
    _old = same ? _shown?.now.rows.length ?? 0 : 0;
    if ((next?.now.rows.length ?? 0) > _old) _start(_light, Motion.quick);
    setState(() => _shown = next);
  }

  void _start(AnimationController c, Duration d) {
    c.duration = Motion.of(context, d);
    c.duration == Duration.zero ? c.value = 1 : c.forward(from: 0);
  }

  _Frame? _frameOf(TableProgress? p) {
    final video = widget.video;
    if (p == null || video == null) return null;
    final k = video.width / p.now.width;
    final f = p.now.frame;
    return _Frame(
      video.topLeft + Offset(f.x, f.y) * k,
      Size(f.width, f.height) * k,
      f.angle,
      1,
    );
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.infinite,
    painter: _MarkPainter(
      move: _move,
      light: _light,
      from: _from,
      to: _to,
      shown: _shown,
      old: _old,
      video: widget.video,
      code: widget.code,
    ),
  );
}

/// A box that may lean. [closed] runs from four corners to a whole border.
@immutable
class _Frame {
  const _Frame(this.middle, this.size, this.angle, this.closed);

  _Frame.edge(Size size)
    : this(
        size.center(Offset.zero),
        Size(size.width - Gap.x13 * 2, size.height - Gap.x13 * 2),
        0,
        0,
      );

  final Offset middle;
  final Size size;
  final double angle;
  final double closed;

  static double _mix(double a, double b, double t) => a + (b - a) * t;

  static _Frame between(_Frame a, _Frame b, double t) => _Frame(
    Offset.lerp(a.middle, b.middle, t)!,
    Size.lerp(a.size, b.size, t)!,
    _mix(a.angle, b.angle, t),
    _mix(a.closed, b.closed, t),
  );

  double get arm => _mix(Gap.x31, size.longestSide / 2, closed);

  @override
  bool operator ==(Object other) =>
      other is _Frame &&
      other.middle == middle &&
      other.size == size &&
      other.angle == angle &&
      other.closed == closed;

  @override
  int get hashCode => Object.hash(middle, size, angle, closed);
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({
    required this.move,
    required this.light,
    required this.from,
    required this.to,
    required this.shown,
    required this.old,
    required this.video,
    required this.code,
  }) : super(repaint: Listenable.merge([move, light]));

  final Animation<double> move;
  final Animation<double> light;
  final _Frame? from;
  final _Frame? to;
  final TableProgress? shown;
  final int old;
  final Rect? video;
  final List<Offset>? code;

  @override
  void paint(Canvas canvas, Size size) {
    _paintRows(canvas);
    if (code != null) {
      final shape = Path()..addPolygon(code!, true);
      canvas
        ..drawPath(shape, Paint()..color = Hue.yellow.withValues(alpha: 0.6))
        ..drawPath(
          shape,
          Paint()
            ..color = Hue.carbon
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1,
        );
    }
    final edge = _Frame.edge(size);
    final f = _Frame.between(
      from ?? edge,
      to ?? edge,
      Motion.curve.transform(move.value),
    );
    canvas
      ..save()
      ..translate(f.middle.dx, f.middle.dy)
      ..rotate(f.angle);
    paintFinder(
      canvas,
      Rect.fromCenter(
        center: Offset.zero,
        width: f.size.width,
        height: f.size.height,
      ),
      arm: f.arm,
      onVideo: true,
    );
    canvas.restore();
  }

  void _paintRows(Canvas canvas) {
    final p = shown;
    final area = video;
    if (p == null || area == null) return;
    final k = area.width / p.now.width;
    final weak = TableProgress.strength(p.looks);
    final strong = TableProgress.strength(p.looks + 1);
    // Painted over the weaker one, it gives the stronger one.
    final more = (strong - weak) / (1 - weak);
    void row(TextPlace r, double alpha) {
      if (alpha <= 0) return;
      canvas
        ..save()
        ..translate(area.left + r.x * k, area.top + r.y * k)
        ..rotate(r.angle)
        ..drawRRect(
          Radii.nav.toRRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: r.width * k,
              height: r.height * k,
            ),
          ),
          Paint()..color = Hue.yellow.withValues(alpha: alpha),
        )
        ..restore();
    }

    for (final r in p.earlier) {
      row(r, weak);
    }
    for (final (i, r) in p.now.rows.indexed) {
      row(r, i < old ? more : more * light.value);
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      shown != old.shown ||
      to != old.to ||
      from != old.from ||
      video != old.video ||
      code != old.code;
}
