import 'dart:ui' show lerpDouble;

import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme.dart';

/// Body fat of the five drawings, as shares, the leanest first.
List<double> drawnBodyFat(BodySex sex) => switch (sex) {
  BodySex.male => const [0.10, 0.15, 0.20, 0.25, 0.32],
  BodySex.female => const [0.20, 0.25, 0.30, 0.35, 0.42],
  BodySex.unspecified => const [0.15, 0.20, 0.25, 0.30, 0.37],
};

/// The outline of a body from the neck to the thighs. [index] is the place in
/// [drawnBodyFat].
class BodyOutline extends StatelessWidget {
  const BodyOutline(this.sex, this.index, {super.key});

  final BodySex sex;
  final int index;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 0.78,
    child: CustomPaint(painter: _Outline(sex, index / 4)),
  );
}

class _Outline extends CustomPainter {
  _Outline(this.sex, this.t);

  final BodySex sex;

  /// 0 for the leanest, 1 for the most fat.
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height, mid = size.width / 2;
    double by(double lean, double soft) => lerpDouble(lean, soft, t)! * h;
    // Half of each width, as parts of the height.
    final female = switch (sex) {
      BodySex.male => 0.0,
      BodySex.female => 1.0,
      BodySex.unspecified => 0.5,
    };
    double mix(double man, double woman) => man + (woman - man) * female;
    final neck = by(mix(0.075, 0.058), mix(0.095, 0.075));
    final shoulder = by(mix(0.30, 0.245), mix(0.32, 0.275));
    final chest = by(mix(0.235, 0.195), mix(0.285, 0.255));
    final waist = by(mix(0.165, 0.14), mix(0.315, 0.27));
    final hip = by(mix(0.175, 0.205), mix(0.285, 0.325));
    final thigh = by(mix(0.165, 0.18), mix(0.265, 0.30));

    Path side(double s) {
      double x(double half) => mid + s * half;
      return Path()
        ..moveTo(x(neck), h * 0.02)
        ..cubicTo(
          x(neck),
          h * 0.10,
          x(neck * 1.2),
          h * 0.12,
          x(shoulder * 0.82),
          h * 0.155,
        )
        ..cubicTo(
          x(shoulder),
          h * 0.175,
          x(shoulder * 1.02),
          h * 0.24,
          x(shoulder * 0.98),
          h * 0.29,
        )
        ..cubicTo(
          x(shoulder * 0.93),
          h * 0.31,
          x(chest * 1.03),
          h * 0.31,
          x(chest),
          h * 0.36,
        )
        ..cubicTo(
          x(chest * 0.98),
          h * 0.45,
          x(waist),
          h * 0.47,
          x(waist),
          h * 0.56,
        )
        ..cubicTo(x(waist), h * 0.65, x(hip), h * 0.66, x(hip), h * 0.76)
        ..cubicTo(
          x(hip),
          h * 0.85,
          x(thigh * 1.06),
          h * 0.90,
          x(thigh),
          h * 0.98,
        );
    }

    final right = side(1), left = side(-1);
    final line = Paint()
      ..color = Hue.carbon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawPath(right, line)
      ..drawPath(left, line)
      // Between the legs.
      ..drawPath(
        Path()
          ..moveTo(mid - h * 0.012, h * 0.98)
          ..quadraticBezierTo(mid - h * 0.01, h * 0.88, mid, h * 0.855)
          ..quadraticBezierTo(
            mid + h * 0.01,
            h * 0.88,
            mid + h * 0.012,
            h * 0.98,
          ),
        line,
      )
      ..drawCircle(Offset(mid, h * 0.63), 1.4, Paint()..color = Hue.carbon);
    // Muscles that show, or the fold of a belly.
    if (t < 0.4) {
      final faint = Paint()
        ..color = Hue.carbon.withValues(alpha: 1 - t * 2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(Offset(mid, h * 0.40), Offset(mid, h * 0.59), faint);
      if (t < 0.2) {
        for (final y in const [0.45, 0.515]) {
          canvas.drawLine(
            Offset(mid - h * 0.055, h * y),
            Offset(mid + h * 0.055, h * y),
            faint,
          );
        }
      }
    } else if (t > 0.6) {
      final w = waist * 0.72;
      canvas.drawPath(
        Path()
          ..moveTo(mid - w, h * 0.685)
          ..quadraticBezierTo(mid, h * (0.70 + 0.05 * t), mid + w, h * 0.685),
        line,
      );
    }
  }

  @override
  bool shouldRepaint(_Outline old) => old.sex != sex || old.t != t;
}
