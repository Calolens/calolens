import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// Draws the four thin corners that frame a photo or a barcode. On live video
/// they get a white edge, to be seen on any package. Long enough an [arm]
/// closes them into a border.
void paintFinder(
  Canvas canvas,
  Rect box, {
  required double arm,
  bool onVideo = false,
}) {
  final bend = Radii.card.topLeft;
  final across = math.max(bend.x, math.min(arm, box.width / 2));
  final down = math.max(bend.y, math.min(arm, box.height / 2));
  final path = Path();
  for (final (p, x, y) in [
    (box.topLeft, 1.0, 1.0),
    (box.topRight, -1.0, 1.0),
    (box.bottomRight, -1.0, -1.0),
    (box.bottomLeft, 1.0, -1.0),
  ]) {
    path
      ..moveTo(p.dx, p.dy + down * y)
      ..lineTo(p.dx, p.dy + bend.y * y)
      ..arcToPoint(
        Offset(p.dx + bend.x * x, p.dy),
        radius: bend,
        clockwise: x == y,
      )
      ..lineTo(p.dx + across * x, p.dy);
  }
  void line(Color color, double width) => canvas.drawPath(
    path,
    Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = width,
  );
  if (onVideo) line(Hue.white, 4.5);
  line(Hue.carbon, 1.5);
}
