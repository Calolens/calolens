import 'dart:math' as math;

/// What the pill over the live camera says. The first is the quiet one: whether
/// the plate is whole is for the person to see.
enum CameraHint { plate, light, tilt, above }

/// How the phone is held, from the pull that its motion sensor feels. The axes
/// belong to the phone: x to its right, y to its top, z out of its screen.
class Hold {
  const Hold(this.x, this.y, this.z);

  final double x, y, z;

  double get _pull => math.sqrt(x * x + y * y + z * z);

  /// The angle in degrees between the phone and the table: 0 looks straight
  /// down, 90 looks at the food from its side. Null while it is shaken.
  double? get tilt {
    final g = _pull;
    if (g < 7 || g > 13) return null;
    return math.acos((z / g).clamp(-1, 1)) * 180 / math.pi;
  }

  /// The quarter turns clockwise that make a photo upright which was taken
  /// for a phone held straight. Null when the phone lies too flat to say.
  int? get turns {
    final t = tilt;
    if (t == null || t < 20 || t > 160) return null;
    if (y.abs() >= x.abs()) return y >= 0 ? 0 : 2;
    return x > 0 ? 3 : 1;
  }

  /// This one mixed with the last, so that a trembling hand says nothing.
  Hold after(Hold? last) => last == null
      ? this
      : Hold(
          last.x * 0.6 + x * 0.4,
          last.y * 0.6 + y * 0.4,
          last.z * 0.6 + z * 0.4,
        );
}

/// Decides which one hint is worth showing. A hint comes and goes only after
/// two looks in a row agree, so that the pill never flickers.
class HintJudge {
  /// Below this angle the height of the food is lost.
  static const fromAbove = 20.0;

  /// Above it, the food in front hides the rest.
  static const fromSide = 78.0;

  /// The mean brightness of the picture, from 0 to 255.
  static const dark = 45.0;

  CameraHint now = CameraHint.plate;
  CameraHint? _next;

  CameraHint look({double? light, double? tilt}) {
    // What is on the pill needs a little more to go away.
    final hold = now == CameraHint.light ? 8.0 : 0.0;
    final flat = now == CameraHint.tilt ? 4.0 : 0.0;
    final side = now == CameraHint.above ? 4.0 : 0.0;
    final seen = light != null && light < dark + hold
        ? CameraHint.light
        : tilt != null && tilt < fromAbove + flat
        ? CameraHint.tilt
        : tilt != null && tilt > fromSide - side
        ? CameraHint.above
        : CameraHint.plate;
    if (seen == now) {
      _next = null;
    } else if (seen == _next) {
      now = seen;
      _next = null;
    } else {
      _next = seen;
    }
    return now;
  }
}
