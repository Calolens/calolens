import 'dart:math' as math;

import 'package:meta/meta.dart';

/// A place or a direction in the space of the figure. The figure is about 98
/// high. [x] is ahead of it, [y] is up from the floor and [z] is to its right.
@immutable
class V3 {
  const V3(this.x, this.y, [this.z = 0]);

  final double x;
  final double y;
  final double z;

  static const up = V3(0, 1), down = V3(0, -1);
  static const ahead = V3(1, 0), behind = V3(-1, 0);
  static const right = V3(0, 0, 1);

  V3 operator +(V3 o) => V3(x + o.x, y + o.y, z + o.z);
  V3 operator -(V3 o) => V3(x - o.x, y - o.y, z - o.z);
  V3 operator *(double k) => V3(x * k, y * k, z * k);
  V3 operator -() => V3(-x, -y, -z);

  double dot(V3 o) => x * o.x + y * o.y + z * o.z;
  V3 cross(V3 o) => V3(y * o.z - z * o.y, z * o.x - x * o.z, x * o.y - y * o.x);
  double get length => math.sqrt(dot(this));

  V3 get unit {
    final l = length;
    return l < 1e-9 ? this : this * (1 / l);
  }

  /// The same on the other side of the body.
  V3 get mirrored => V3(x, y, -z);

  static V3 lerp(V3 a, V3 b, double t) => a + (b - a) * t;

  @override
  bool operator ==(Object other) =>
      other is V3 && other.x == x && other.y == y && other.z == z;

  @override
  int get hashCode => Object.hash(x, y, z);

  @override
  String toString() =>
      '(${x.toStringAsFixed(1)}, ${y.toStringAsFixed(1)}, ${z.toStringAsFixed(1)})';
}

double _rad(double degrees) => degrees * math.pi / 180;
double _mix(double a, double b, double t) => a + (b - a) * t;

/// How long the parts of the body are. They never change.
abstract final class Bones {
  static const pelvis = 13.0;
  static const chest = 16.0;
  static const neck = 11.5;
  static const head = 6.4;
  static const shoulder = 9.0;
  static const hip = 4.6;
  static const upperArm = 16.0;
  static const forearm = 15.5;
  static const thigh = 24.0;
  static const shin = 23.0;

  /// From the ankle to the toes, to the heel and down to the sole.
  static const toes = 9.0;
  static const heel = 2.6;
  static const sole = 2.4;

  /// The ankle above the floor when the foot is flat on it.
  static const ankle = sole + footRadius;
  static const footRadius = 2.5;
}

/// A direction by two angles: how far it swings ahead from hanging down, and
/// how far out to the side.
@immutable
class Swing {
  const Swing(this.ahead, [this.out = 0]);

  final double ahead;
  final double out;

  V3 get direction {
    final a = _rad(ahead), o = _rad(out);
    return V3(
      math.sin(a) * math.cos(o),
      -math.cos(a) * math.cos(o),
      math.sin(o),
    );
  }

  static Swing lerp(Swing a, Swing b, double t) =>
      Swing(_mix(a.ahead, b.ahead, t), _mix(a.out, b.out, t));
}

/// Where the end of a limb is.
sealed class Reach {
  const Reach();

  static Reach lerp(Reach a, Reach b, double t) => switch ((a, b)) {
    (final ReachTo a, final ReachTo b) => ReachTo(
      V3.lerp(a.end, b.end, t),
      V3.lerp(a.joint, b.joint, t),
      onChest: a.onChest,
    ),
    (final ReachBy a, final ReachBy b) => ReachBy(
      Swing.lerp(a.first, b.first, t),
      Swing.lerp(a.second, b.second, t),
    ),
    _ => throw ArgumentError('Two kinds of reach in one move'),
  };
}

/// The hand or ankle is at [end], and the elbow or knee points to [joint].
class ReachTo extends Reach {
  const ReachTo(this.end, this.joint, {this.onChest = false});

  final V3 end;
  final V3 joint;

  /// [end] is counted from between the shoulders and moves with the chest.
  final bool onChest;
}

/// The two parts of the limb have these directions.
class ReachBy extends Reach {
  const ReachBy(this.first, this.second);

  final Swing first;
  final Swing second;
}

/// One position of the body. Of a pair, the left is a mirror of the right
/// unless it is given.
@immutable
class Pose {
  const Pose({
    required this.hip,
    required this.arm,
    required this.leg,
    this.lean = 0,
    this.curl = 0,
    this.nod = 0,
    this.shrug = 0,
    this.foot = 0,
    this.turnOut = 12,
    this.leftArm,
    this.leftLeg,
    this.leftFoot,
    this.face,
    this.phase = 0,
  });

  final V3 hip;

  /// How far the back leans ahead: 90 is face down, -90 is face up.
  final double lean;

  /// How much more the chest leans than the hips.
  final double curl;

  /// How much more the head leans than the chest.
  final double nod;

  /// How far the shoulders are lifted.
  final double shrug;
  final Reach arm;
  final Reach leg;

  /// Where the toes point: 0 is ahead, 90 is up.
  final double foot;
  final double turnOut;
  final Reach? leftArm;
  final Reach? leftLeg;
  final double? leftFoot;

  /// Where the chest looks, when it does not follow from [lean].
  final V3? face;

  /// How far a thing has turned that moves by itself, such as a rope.
  final double phase;

  /// [t] may go beyond 0 and 1.
  static Pose lerp(Pose a, Pose b, double t) {
    Reach? left(Reach? x, Reach? y, Reach ax, Reach by) =>
        x == null && y == null
        ? null
        : Reach.lerp(x ?? _mirror(ax), y ?? _mirror(by), t);
    return Pose(
      hip: V3.lerp(a.hip, b.hip, t),
      lean: _mix(a.lean, b.lean, t),
      curl: _mix(a.curl, b.curl, t),
      nod: _mix(a.nod, b.nod, t),
      shrug: _mix(a.shrug, b.shrug, t),
      arm: Reach.lerp(a.arm, b.arm, t),
      leg: Reach.lerp(a.leg, b.leg, t),
      foot: _mix(a.foot, b.foot, t),
      turnOut: _mix(a.turnOut, b.turnOut, t),
      leftArm: left(a.leftArm, b.leftArm, a.arm, b.arm),
      leftLeg: left(a.leftLeg, b.leftLeg, a.leg, b.leg),
      leftFoot: a.leftFoot == null && b.leftFoot == null
          ? null
          : _mix(a.leftFoot ?? a.foot, b.leftFoot ?? b.foot, t),
      phase: _mix(a.phase, b.phase, t),
      face: a.face == null || b.face == null
          ? a.face
          : V3.lerp(a.face!, b.face!, t),
    );
  }

  static Reach _mirror(Reach r) => switch (r) {
    ReachTo() => ReachTo(r.end.mirrored, r.joint.mirrored, onChest: r.onChest),
    ReachBy() => ReachBy(
      Swing(r.first.ahead, -r.first.out),
      Swing(r.second.ahead, -r.second.out),
    ),
  };
}

/// An arm or a leg in place.
@immutable
class Limb {
  const Limb(this.root, this.joint, this.end, this.missed);

  /// The shoulder or hip.
  final V3 root;

  /// The elbow or knee.
  final V3 joint;

  /// The hand or ankle.
  final V3 end;

  /// How far the end is from where it should be. Always 0 in a good pose.
  final double missed;

  V3 get first => (joint - root).unit;
  V3 get second => (end - joint).unit;

  /// How far the joint is bent, in degrees. 0 is straight.
  double get bend =>
      math.acos(first.dot(second).clamp(-1.0, 1.0)) * 180 / math.pi;
}

/// A foot in place.
@immutable
class Foot {
  const Foot(this.ankle, this.heel, this.toes);

  final V3 ankle;
  final V3 heel;
  final V3 toes;
}

/// Every joint of a [Pose]. Knees and elbows are worked out from where the
/// feet and hands are, so that those stay where they belong.
class Body {
  factory Body(Pose p) {
    V3 along(double lean) => V3(math.sin(_rad(lean)), math.cos(_rad(lean)));
    V3 front(double lean) => V3(math.cos(_rad(lean)), -math.sin(_rad(lean)));
    final low = along(p.lean), high = along(p.lean + p.curl);
    V3 facing(V3 spine, double lean) => p.face == null
        ? front(lean)
        : (p.face! - spine * p.face!.dot(spine)).unit;
    final hipFront = facing(low, p.lean);
    final chestFront = facing(high, p.lean + p.curl);
    final hipSide = hipFront.cross(low), side = chestFront.cross(high);
    final waist = p.hip + low * Bones.pelvis;
    final neck = waist + high * Bones.chest;
    final lift = high * p.shrug;

    V3 place(ReachTo r) => r.onChest
        ? neck + chestFront * r.end.x + high * r.end.y + side * r.end.z
        : r.end;
    Limb limb(V3 root, Reach r, double a, double b) {
      switch (r) {
        case ReachBy():
          final joint = root + r.first.direction * a;
          return Limb(root, joint, joint + r.second.direction * b, 0);
        case ReachTo():
          final want = place(r), way = want - root, unit = way.unit;
          final far = way.length;
          final d = far.clamp((a - b).abs() + 0.01, a + b - 0.001);
          final cos = ((a * a + d * d - b * b) / (2 * a * d)).clamp(-1.0, 1.0);
          final sin = math.sqrt(1 - cos * cos);
          final out = (r.joint - unit * r.joint.dot(unit)).unit;
          return Limb(
            root,
            root + unit * (a * cos) + out * (a * sin),
            root + unit * d,
            (far - d).abs(),
          );
      }
    }

    Foot foot(V3 ankle, double angle, double turn) {
      final a = _rad(angle), t = _rad(turn);
      final flat = V3(math.cos(a), math.sin(a));
      final toes = V3(flat.x * math.cos(t), flat.y, flat.x * math.sin(t)).unit;
      final sole = V3(math.sin(a), -math.cos(a)) * Bones.sole;
      return Foot(
        ankle,
        ankle - toes * Bones.heel + sole,
        ankle + toes * Bones.toes + sole,
      );
    }

    final leftArm = p.leftArm ?? Pose._mirror(p.arm);
    final leftLeg = p.leftLeg ?? Pose._mirror(p.leg);
    final rightLeg = limb(
      p.hip + hipSide * Bones.hip,
      p.leg,
      Bones.thigh,
      Bones.shin,
    );
    final left = limb(
      p.hip - hipSide * Bones.hip,
      leftLeg,
      Bones.thigh,
      Bones.shin,
    );
    return Body._(
      hip: p.hip,
      phase: p.phase,
      waist: waist,
      neck: neck,
      head:
          neck +
          along(p.lean + p.curl + p.nod) * (p.face == null ? Bones.neck : 0) +
          (p.face == null ? const V3(0, 0) : high * Bones.neck),
      hipFront: hipFront,
      hipSide: hipSide,
      chestFront: chestFront,
      chestSide: side,
      low: low,
      high: high,
      rightArm: limb(
        neck + side * Bones.shoulder + lift,
        p.arm,
        Bones.upperArm,
        Bones.forearm,
      ),
      leftArm: limb(
        neck - side * Bones.shoulder + lift,
        leftArm,
        Bones.upperArm,
        Bones.forearm,
      ),
      rightLeg: rightLeg,
      leftLeg: left,
      rightFoot: foot(rightLeg.end, p.foot, p.turnOut),
      leftFoot: foot(
        left.end,
        p.leftFoot ?? p.foot,
        // On its side, both feet point the same way.
        p.face == null ? -p.turnOut : p.turnOut,
      ),
    );
  }

  const Body._({
    required this.hip,
    required this.phase,
    required this.waist,
    required this.neck,
    required this.head,
    required this.hipFront,
    required this.hipSide,
    required this.chestFront,
    required this.chestSide,
    required this.low,
    required this.high,
    required this.rightArm,
    required this.leftArm,
    required this.rightLeg,
    required this.leftLeg,
    required this.rightFoot,
    required this.leftFoot,
  });

  final V3 hip;
  final double phase;
  final V3 waist;

  /// Between the shoulders.
  final V3 neck;
  final V3 head;

  /// Ahead, to the right and up, as the hips and the chest see it.
  final V3 hipFront;
  final V3 hipSide;
  final V3 low;
  final V3 chestFront;
  final V3 chestSide;
  final V3 high;

  final Limb rightArm;
  final Limb leftArm;
  final Limb rightLeg;
  final Limb leftLeg;
  final Foot rightFoot;
  final Foot leftFoot;

  /// Between the two hands.
  V3 get hands => (rightArm.end + leftArm.end) * 0.5;

  /// A place that moves with the chest: ahead, up and to the right of [neck].
  V3 onChest(double x, double y, [double z = 0]) =>
      neck + chestFront * x + high * y + chestSide * z;

  /// The same for the hips.
  V3 onHip(double x, double y, [double z = 0]) =>
      hip + hipFront * x + low * y + hipSide * z;
}
