import 'gear.dart';
import 'skeleton.dart';

/// A position on the way through an exercise.
class Key {
  const Key(this.pose, {this.move = 1100, this.hold = 250});

  final Pose pose;

  /// Milliseconds on the way to the next position, and before leaving.
  final int move;
  final int hold;
}

/// A part of the back: between shoulders and waist, below the neck or above the
/// hips.
enum BackPart { wide, high, low }

/// How an exercise is done: positions that follow each other in a circle, what
/// is used for it, and from where it is seen.
class Move {
  Move(
    this.keys, {
    this.gear = _nothing,
    this.turn = 25,
    this.still = 1,
    this.once = false,
    this.flows = false,
    this.back = BackPart.wide,
    this.oneSided = false,
  });

  final List<Key> keys;
  final Gear gear;

  /// From where the figure is seen, in degrees: 0 is its right side, 90 its
  /// front and -90 its back.
  final double turn;

  /// The position that shows best what it is.
  final int still;

  /// It goes into the last position and stays there.
  final bool once;

  /// It goes on through its positions without a stop, as in walking. Only one
  /// that is held is a stop.
  final bool flows;

  /// Where the back works, when it is coloured.
  final BackPart back;

  /// Only the right side works, so only its muscles are coloured.
  final bool oneSided;

  static List<Shape> _nothing(Body _) => const [];

  Pose get stillPose => keys[still].pose;

  late final Duration length = Duration(
    milliseconds: [
      for (final (i, k) in keys.indexed)
        k.hold + (once && i == keys.length - 1 ? 0 : k.move),
    ].fold(0, (a, b) => a + b),
  );

  /// The moments that tell the exercise without movement, from 0 to 1: its
  /// start and its end, or all positions when it is a row of them.
  List<double> get moments {
    if (once) return const [0, 1];
    final held = <double>[];
    var at = 0;
    for (final k in keys) {
      if (k.hold > 0) held.add(at / length.inMilliseconds);
      at += k.hold + k.move;
    }
    // Two sides that take turns look the same, so one of them is enough.
    return switch (held.length) {
      0 || 1 => const [0, 0.5],
      > 4 => held,
      _ => held.sublist(0, 2),
    };
  }

  /// It has a start and an end. Walking has none, nor has a row of positions.
  bool get twoEnds => once || (moments.length == 2 && keys.first.hold > 0);

  /// The position at [t], from 0 to 1 of the [length].
  Pose at(double t) {
    var left = t.clamp(0.0, 1.0) * length.inMilliseconds;
    for (final (i, k) in keys.indexed) {
      if (left <= k.hold || (once && i == keys.length - 1)) return k.pose;
      left -= k.hold;
      if (left <= k.move) {
        final s = left / k.move;
        final next = keys[(i + 1) % keys.length].pose;
        return flows
            ? _curve(i, s)
            : Pose.lerp(k.pose, next, s * s * (3 - 2 * s));
      }
      left -= k.move;
    }
    return keys.first.pose;
  }

  /// A smooth way from position [i] to the next that also looks at the ones
  /// before and after.
  Pose _curve(int i, double s) {
    final last = keys.last, n = keys.length;
    // A thing that turned all the way round ends with a copy of the start.
    final turned = last.move == 0;
    Pose key(int k) {
      if (!turned) return keys[k % n].pose;
      if (k >= 0 && k < n) return keys[k].pose;
      final whole = k < 0 ? -1 : 1, twin = keys[k < 0 ? n - 1 + k : k - n + 1];
      return _further(twin.pose, whole);
    }

    final b = key(i), c = key(i + 1);
    final a = keys[i].hold > 0 ? c : key(i - 1);
    final d = keys[(i + 1) % n].hold > 0 ? b : key(i + 2);
    final ab = Pose.lerp(a, b, s + 1),
        bc = Pose.lerp(b, c, s),
        cd = Pose.lerp(c, d, s - 1);
    return Pose.lerp(
      Pose.lerp(ab, bc, (s + 1) / 2),
      Pose.lerp(bc, cd, s / 2),
      s,
    );
  }

  /// [p] a whole turn earlier or later.
  Pose _further(Pose p, int turns) {
    final once = Pose.lerp(keys.first.pose, keys.last.pose, 1.0 * turns);
    // p + (turn - first), said with the only sum that poses have.
    final middle = Pose.lerp(p, once, 0.5);
    return Pose.lerp(keys.first.pose, middle, 2);
  }
}
