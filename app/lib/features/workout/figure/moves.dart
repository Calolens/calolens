import 'dart:math' as math;

import 'gear.dart';
import 'move.dart';
import 'skeleton.dart';

/// The picture of an exercise, or null for one that the user made.
Move? moveOf(String id) => _moves[id];

/// For the tests.
Iterable<String> get drawnMoves => _moves.keys;

/// Standing upright.
const _tall = V3(0, 51.6);
const _knee = V3(1, 0.1, 0.35);

/// The hand of an arm that is not at anything.
const _hand = 2.9;

/// A foot flat on the ground at [x], [wide] from the middle.
ReachTo _flat([double x = 0, double wide = 7]) =>
    ReachTo(V3(x, Bones.ankle, wide), _knee);

/// An arm that swings by the shoulder and the elbow.
ReachBy _swing(double upper, double fore, [double out = 0, double? foreOut]) =>
    ReachBy(Swing(upper, out), Swing(fore, foreOut ?? out));

/// A place [far] from [from], [up] degrees above the way ahead.
V3 _from(V3 from, double far, double up) {
  final a = up * math.pi / 180;
  return from + V3(math.cos(a) * far, math.sin(a) * far);
}

/// The ankle of a foot that stands on its toes at [toes] and tips by [angle].
V3 _onToes(V3 toes, double angle) {
  final a = angle * math.pi / 180;
  return toes -
      V3(math.cos(a), math.sin(a)) * Bones.toes -
      V3(math.sin(a), -math.cos(a)) * Bones.sole;
}

/// There and back along [way], with a stop only at its two ends.
List<Key> _through(List<Pose> way, {int each = 550}) {
  final between = way.sublist(1, way.length - 1);
  return [
    Key(way.first, move: each),
    for (final p in between) Key(p, move: each, hold: 0),
    Key(way.last, move: each),
    for (final p in between.reversed) Key(p, move: each, hold: 0),
  ];
}

/// Places on the bow that a nearly straight arm draws around [root].
List<V3> _bow(V3 root, V3 from, V3 to, {double arm = 30.2}) {
  final a = (from - root).unit, b = (to - root).unit;
  final wide = math.acos(a.dot(b));
  return [
    for (var i = 0; i <= 4; i++)
      root +
          (a * math.sin(wide * (1 - i / 4)) + b * math.sin(wide * i / 4)) *
              (arm / math.sin(wide)),
  ];
}

const _spine = Bones.pelvis + Bones.chest;
const _leg = Bones.thigh + Bones.shin - 0.1;

// Push-ups and planks

/// Face down in one line from the ankles, [up] degrees above the floor.
Pose _line(V3 ankle, double up, Reach arm, {double nod = -12}) => Pose(
  hip: _from(V3(ankle.x, ankle.y), _leg, up),
  lean: 90 - up,
  nod: nod,
  arm: arm,
  leg: ReachTo(ankle, const V3(0.2, -1)),
  foot: -76,
  turnOut: 0,
);

Move _pushUp() {
  const arm = ReachTo(V3(35, _hand, 13), V3(-1, 0.4, 0.6));
  const ankle = V3(-41, 12, 4);
  return Move(
    [Key(_line(ankle, 16.6, arm)), Key(_line(ankle, 1.2, arm))],
    still: 0,
    turn: 40,
  );
}

Move _kneePushUp() {
  Pose at(double up) => Pose(
    hip: _from(const V3(-26, 4.7), Bones.thigh, up),
    lean: 90 - up,
    nod: -12,
    arm: const ReachTo(V3(20, _hand, 13), V3(-1, 0.4, 0.6)),
    leg: const ReachTo(V3(-46, 16, 4), V3(0.2, -1)),
    foot: -130,
    turnOut: 0,
  );
  return Move([Key(at(32)), Key(at(9))], still: 0, turn: 40);
}

Move _hinduPushUp() {
  const arm = ReachTo(V3(33, _hand, 11), V3(-1, 0.3, 0.5));
  const leg = ReachTo(V3(-36, 12, 4), V3(0.2, -1));
  Pose at(V3 hip, double lean, double curl, double nod) => Pose(
    hip: hip,
    lean: lean,
    curl: curl,
    nod: nod,
    arm: arm,
    leg: leg,
    foot: -70,
    turnOut: 0,
  );
  return Move([
    Key(at(const V3(-6, 48), 138, 0, 0), move: 1100),
    Key(at(const V3(9.8, 22), 105, 0, -20), move: 700, hold: 0),
    Key(at(const V3(10.5, 14.5), 64, -32, -20), move: 1200),
  ], still: 2);
}

Move _pikePushUp() {
  Pose at(V3 hip, double lean) => Pose(
    hip: hip,
    lean: lean,
    arm: const ReachTo(V3(45, _hand, 14), V3(-1, 0.6, 0.7)),
    leg: const ReachTo(V3(-18, 14, 4), V3(0.6, -1)),
    foot: -72,
    turnOut: 0,
  );
  return Move([
    Key(at(const V3(9, 50.5), 144)),
    Key(at(const V3(19, 40), 142)),
  ], turn: 20);
}

Move _plank() {
  Pose at(V3 hip, double lean) => Pose(
    hip: hip,
    lean: lean,
    nod: -8,
    arm: const ReachTo(V3(47, _hand, 7), V3(0, -1)),
    leg: const ReachTo(V3(-42, 11.6, 4), V3(0.2, -1)),
    foot: -78,
    turnOut: 0,
  );
  return Move([
    Key(at(const V3(3.1, 11.2), 75), hold: 500, move: 1200),
    Key(at(const V3(4.2, 19), 84)),
  ], once: true);
}

Move _sidePlank() {
  const face = V3(0, 0, 1);
  Pose at(V3 hip, double lean, double leg) => Pose(
    hip: hip,
    lean: lean,
    face: face,
    arm: _swing(0, -90, 0, 45),
    leftArm: _swing(180, 180),
    leg: _swing(leg, leg),
    leftLeg: _swing(leg, leg),
    turnOut: 80,
  );
  return Move(
    [
      Key(at(const V3(-5.6, 11.4), -56, 87), hold: 500, move: 1200),
      Key(at(const V3(-1.6, 20.4), -76, 76)),
    ],
    turn: 0,
    once: true,
  );
}

// Lying on a bench

/// Face up on a flat bench.
Pose _lying(Reach arm) => Pose(
  hip: const V3(9, 27),
  lean: -90,
  arm: arm,
  leg: const ReachTo(V3(27, Bones.ankle, 11), V3(0.4, 1)),
);

const _press = V3(0.7, -1, 0.7);

Move _benchPress({required bool bar}) => Move(
  [
    Key(_lying(ReachTo(V3(-20, bar ? 57.8 : 58.2, bar ? 14 : 10), _press))),
    Key(_lying(ReachTo(V3(-12, 36.5, bar ? 16 : 18), _press))),
  ],
  turn: 42,
  gear: (b) => [
    ...bench(-32, 12, 21.3),
    if (bar)
      ...barbell(b.hands, inFront: true)
    else
      ...dumbbells((_, _) => V3.right)(b),
  ],
);

Move _inclinePress({required bool bar}) {
  Pose at(V3 hand) => Pose(
    hip: const V3(4, 27),
    lean: -52,
    arm: ReachTo(hand, const V3(0.7, -1, 0.7)),
    leg: const ReachTo(V3(24, Bones.ankle, 9), V3(0.4, 1)),
  );
  return Move(
    [Key(at(V3(-16, 74.6, bar ? 14 : 10))), Key(at(V3(-9, 53, bar ? 16 : 18)))],
    turn: 42,
    gear: (b) => [
      ...seat(b, back: 36),
      if (bar)
        ...barbell(b.hands, inFront: true)
      else
        ...dumbbells((_, _) => V3.right)(b),
    ],
  );
}

Move _skullCrusher() => Move(
  [Key(_lying(_swing(188, 184))), Key(_lying(_swing(192, 290)))],
  turn: 34,
  gear: (b) => [
    ...bench(-32, 12, 21.3),
    ...barbell(b.hands, plate: 6.5, half: 20, inFront: true),
  ],
);

// Sitting in a machine

/// Sitting upright with the feet on the floor.
Pose _sitting(Reach arm, {double lean = -6, double knees = 7}) => Pose(
  hip: const V3(0, 28),
  lean: lean,
  arm: arm,
  leg: ReachTo(V3(23, Bones.ankle, knees), const V3(0.5, 1)),
);

/// A machine whose arms turn around [pivot], beside the body, and have a
/// handle for each hand.
Gear _levers(V3 pivot) => (b) {
  const post = -18.0;
  return [
    rod(V3(post, pivot.y + 2), const V3(post, 1), radius: 1.6),
    rod(V3(post, pivot.y), V3(pivot.x, pivot.y), radius: 1.2),
    rod(pivot.mirrored, pivot, radius: 1.2),
    ...seat(b),
    for (final (p, a, layer, inward) in [
      (pivot.mirrored, b.leftArm, Layer.farHand, 4.0),
      (pivot, b.rightArm, Layer.nearHand, -4.0),
    ]) ...[
      rod(p, V3(a.end.x, a.end.y, p.z), layer: layer),
      rod(V3(a.end.x, a.end.y, p.z), a.end + V3.right * inward, layer: layer),
    ],
  ];
};

Move _chestPress() {
  const pole = V3(-0.6, -0.5, 1);
  return Move(
    [
      Key(_sitting(const ReachTo(V3(9, 50, 17), pole))),
      Key(_sitting(const ReachTo(V3(26, 52, 13), pole))),
    ],
    turn: 38,
    still: 0,
    gear: _levers(const V3(-2, 88, 27)),
  );
}

Move _shoulderPressMachine() {
  const pole = V3(0.5, -1, 0.6);
  return Move(
    [
      Key(_sitting(const ReachTo(V3(8, 62, 17), pole))),
      Key(_sitting(const ReachTo(V3(3, 86, 15), pole))),
    ],
    turn: 38,
    still: 0,
    gear: _levers(const V3(-20, 64, 27)),
  );
}

Move _pecDeck() {
  Pose at(V3 hand, V3 pole) => _sitting(ReachTo(hand, pole), lean: -3);
  const out = V3(-1, -0.3, 0.2), ahead = V3(0, -0.3, 1);
  final bow = _bow(
    const V3(-1.5, 57, 9),
    const V3(7, 52, 37),
    const V3(26, 51, 4),
  );
  return Move(
    _through([
      for (final (i, hand) in bow.indexed) at(hand, V3.lerp(out, ahead, i / 4)),
    ], each: 300),
    turn: 70,
    flows: true,
    still: 0,
    gear: (b) => [
      rod(const V3(-14, 92), const V3(-14, 1), radius: 1.6),
      ...seat(b),
      rod(const V3(-14, 88), const V3(0, 88), radius: 1.2),
      rod(const V3(0, 88, -5.4), const V3(0, 88, 5.4), radius: 1.2),
      for (final (a, layer) in [
        (b.leftArm, Layer.farHand),
        (b.rightArm, Layer.nearHand),
      ]) ...[
        rod(
          V3(0, 88, a.root.z * 0.6),
          V3(a.end.x, 88, a.end.z),
          layer: Layer.behind,
        ),
        rod(
          V3(a.end.x, 88, a.end.z),
          V3(a.end.x, a.end.y - 7, a.end.z),
          layer: layer,
          radius: 1.3,
        ),
      ],
    ],
  );
}

Move _latPulldown() {
  Pose at(V3 hand, double lean) =>
      _sitting(ReachTo(hand, const V3(-0.3, -1, 0.7)), lean: lean);
  return Move(
    [Key(at(const V3(5, 84, 22), -4)), Key(at(const V3(5, 59, 20), -14))],
    turn: -60,
    gear: (b) => [
      rod(const V3(2, 18), const V3(2, 1), radius: 1.4),
      board(const V3(-7, 20.6), const V3(9, 20.6)),
      rod(const V3(5, 101, -4), const V3(5, 101, 4), radius: 1.6),
      cable(const V3(5, 99), b.hands),
      rod(b.hands - V3.right * 27, b.hands + V3.right * 27),
    ],
  );
}

Move _cableRow() {
  Pose at(V3 hand, double lean) => Pose(
    hip: const V3(-10, 24),
    lean: lean,
    arm: ReachTo(hand, const V3(-1, -0.4, 0.4)),
    leg: const ReachTo(V3(32, 17, 7), V3(0, 1)),
    foot: 80,
    turnOut: 0,
  );
  return Move(
    [Key(at(const V3(27.3, 46, 4), 14)), Key(at(const V3(-2.5, 38, 7), -5))],
    turn: -24,
    gear: (b) => [
      ...bench(-24, 14, 16.6),
      board(const V3(37, 10), const V3(40, 30), wide: 12),
      ...tower(const V3(50, 42)),
      cable(const V3(50, 42), b.hands),
      rod(b.leftArm.end, b.rightArm.end),
    ],
  );
}

Move _legPress() {
  const way = 40.0;
  Pose at(double far) => Pose(
    hip: const V3(0, 24),
    lean: -48,
    nod: 14,
    arm: const ReachTo(V3(1, 22, 14), V3(-0.4, -0.6, 1)),
    leg: ReachTo(
      _from(const V3(0, 24), far, way) + V3.right * 7,
      const V3(-0.4, 1),
    ),
    foot: way + 90,
    turnOut: 0,
  );
  return Move(
    [Key(at(44.5)), Key(at(32))],
    turn: 24,
    gear: (b) {
      final feet = (b.leftFoot.heel + b.rightFoot.heel) * 0.5;
      final out = _from(const V3(0, 0), 1, way);
      final along = _from(const V3(0, 0), 1, way + 90);
      final sled = feet + out * 4.6;
      final f = b.onHip(-7.6, 0);
      return [
        rod(const V3(12, 14), _from(const V3(12, 14), 58, way), radius: 1.4),
        rod(const V3(52, 47), const V3(52, 1), radius: 1.4),
        rod(const V3(4, 12), const V3(56, 1.6), radius: 1.4),
        disc(sled + out * 6 - V3.right * 15, sled + out * 6 - V3.right * 12, 8),
        rod(sled + out * 6 - V3.right * 15, sled + out * 6 + V3.right * 15),
        rod(f, V3(f.x, 1), radius: 1.4),
        board(f, b.onHip(-7.6, 36)),
        board(f, f + const V3(9, -3)),
        board(sled - along * 6, sled + along * 16, wide: 12),
        disc(
          sled + out * 6 + V3.right * 12,
          sled + out * 6 + V3.right * 15,
          8,
          layer: Layer.front,
        ),
      ];
    },
  );
}

Move _legExtension() {
  Pose at(double shin) => Pose(
    hip: const V3(0, 37),
    lean: -8,
    arm: const ReachTo(V3(2, 36.4, 12), V3(-1, 0, 0.4)),
    leg: _swing(90, shin),
    foot: shin,
    turnOut: 0,
  );
  return Move(
    [Key(at(-6)), Key(at(80))],
    turn: 24,
    gear: (b) {
      final l = b.rightLeg, k = (l.joint + b.leftLeg.joint) * 0.5;
      final shin = (l.end + b.leftLeg.end) * 0.5 - l.second * 3;
      final front = V3.right.cross(l.second);
      return [
        ...seat(b, front: 17),
        rod(k, shin + front * 6),
        disc(
          shin + front * 6 - V3.right * 11,
          shin + front * 6 + V3.right * 11,
          2.6,
          layer: Layer.front,
          stuff: Stuff.soft,
        ),
      ];
    },
  );
}

Move _legCurl() {
  Pose at(double shin) => Pose(
    hip: const V3(-2, 31),
    lean: 90,
    nod: -14,
    arm: const ReachTo(V3(38, 20, 10), V3(-0.6, -0.4, 1)),
    leg: _swing(-90, shin),
    foot: shin - 10,
    turnOut: 0,
  );
  return Move(
    [Key(at(-88)), Key(at(-196))],
    turn: -14,
    gear: (b) {
      final l = b.rightLeg, k = (l.joint + b.leftLeg.joint) * 0.5;
      final shin = (l.end + b.leftLeg.end) * 0.5 - l.second * 2;
      final behind = -V3.right.cross(l.second);
      return [
        ...bench(-20, 34, 25.3),
        rod(k + const V3(0, -5), shin + behind * 6),
        disc(
          shin + behind * 6 - V3.right * 11,
          shin + behind * 6 + V3.right * 11,
          2.6,
          stuff: Stuff.soft,
        ),
      ];
    },
  );
}

Move _hipAbduction() {
  Pose at(double out) => Pose(
    hip: const V3(0, 32),
    lean: -10,
    arm: const ReachTo(V3(3, 32, 15), V3(-1, 0, 0.6)),
    leg: ReachBy(Swing(88, out), const Swing(4, 0)),
    turnOut: 0,
  );
  return Move(
    [Key(at(2)), Key(at(40))],
    turn: 56,
    gear: (b) => [
      ...seat(b),
      for (final (l, s) in [(b.leftLeg, -1.0), (b.rightLeg, 1.0)]) ...[
        box(
          V3(l.end.x - 3, 0.6, l.end.z - 4),
          V3(l.end.x + 11, l.end.y - 5.6, l.end.z + 4),
        ),
        board(
          l.joint - l.first * 9 + V3(0, 1, s * 6.2),
          l.joint - l.first * 1 + V3(0, 1, s * 6.2),
          wide: 0.4,
          thick: 2.4,
          layer: Layer.front,
        ),
      ],
    ],
  );
}

// Standing with weights

Pose _standing(Reach arm, {double lean = 0, double shrug = 0}) =>
    Pose(hip: _tall, lean: lean, shrug: shrug, arm: arm, leg: _flat());

/// The handle runs across, as with the palms up.
V3 _across(Body b, Limb a) => a.second.cross(V3.right).cross(a.second);

/// The handle points up and down, as with the thumbs up.
V3 _upright(Body b, Limb a) => a.second.cross(V3.right);

Move _curl(Gear gear, {double out = 4, double turn = 35, double top = 138}) {
  Pose at(double fore) => _standing(_swing(fore / 14, fore, out));
  return Move([Key(at(10)), Key(at(top))], turn: turn, gear: gear);
}

Move _lateralRaise() {
  Pose at(double out) =>
      _standing(ReachBy(Swing(4, out), Swing(12, out * 0.82)));
  return Move(
    [Key(at(8)), Key(at(84))],
    turn: 90,
    gear: dumbbells((_, a) => V3.ahead + a.second.cross(V3.ahead) * 0.35),
  );
}

Move _shrug() {
  Pose at(double up) => _standing(_swing(2, 4, 6), shrug: up);
  return Move(
    [Key(at(0)), Key(at(5.5))],
    turn: -74,
    back: BackPart.high,
    gear: dumbbells((_, _) => V3.ahead),
  );
}

Move _overheadPress() {
  Pose at(V3 hand, V3 pole, {double lean = 0, double nod = 0}) => Pose(
    hip: _tall,
    lean: lean,
    nod: nod,
    arm: ReachTo(hand, pole),
    leg: _flat(),
  );
  return Move(
    _through([
      at(const V3(6, 81.6, 12), const V3(0.1, -1, 0.1), nod: -4),
      // The head makes way for the bar.
      at(const V3(6.6, 95, 13), const V3(0.6, -1, 0.3), lean: -4, nod: -22),
      at(const V3(1, 111.7, 13), const V3(0.7, -1, 0.3)),
    ]),
    turn: 46,
    still: 2,
    flows: true,
    gear: (b) => barbell(b.hands, plate: 8.5, inFront: true),
  );
}

Move _dumbbellShoulderPress() {
  const pole = V3(0.1, -1, 0.4);
  return Move(
    [
      Key(_sitting(const ReachTo(V3(1, 67, 23), pole))),
      Key(_sitting(const ReachTo(V3(-1, 87.9, 12), pole))),
    ],
    turn: 68,
    still: 0,
    gear: (b) => [...seat(b), ...dumbbells((_, _) => V3.right)(b)],
  );
}

Move _cableFly() {
  Pose at(V3 hand, V3 pole) => Pose(
    hip: const V3(-3, 50.6),
    lean: 12,
    nod: -8,
    arm: ReachTo(hand, pole),
    leg: _flat(8, 5),
    leftLeg: const ReachTo(V3(-14, 9, -6), _knee),
    leftFoot: -28,
  );
  const out = V3(-1, -0.4, 0.3), ahead = V3(0, -0.4, 1);
  final bow = _bow(
    const V3(3, 79, 9),
    const V3(16, 80, 35),
    const V3(28, 62, 4),
  );
  return Move(
    _through([
      for (final (i, hand) in bow.indexed) at(hand, V3.lerp(out, ahead, i / 4)),
    ], each: 300),
    turn: 62,
    still: 4,
    flows: true,
    gear: (b) => [
      for (final z in const [-48.0, 48.0]) ...tower(V3(-8, 98, z), z: z),
      cable(const V3(-8, 98, -48), b.leftArm.end, layer: Layer.front),
      cable(const V3(-8, 98, 48), b.rightArm.end, layer: Layer.front),
    ],
  );
}

Move _facePull() {
  Pose at(V3 hand, V3 pole) => Pose(
    hip: const V3(-2, 51),
    lean: -5,
    arm: ReachTo(hand, pole),
    leg: _flat(3),
  );
  return Move(
    [
      Key(at(const V3(25, 84, 4), const V3(0, -0.7, 1))),
      Key(at(const V3(-2, 90, 17), const V3(-0.2, 0.1, 1))),
    ],
    turn: 56,
    gear: (b) => [
      ...tower(const V3(56, 90)),
      cable(const V3(56, 90), b.hands + const V3(9, 0)),
      cable(b.hands + const V3(9, 0), b.leftArm.end),
      cable(b.hands + const V3(9, 0), b.rightArm.end, layer: Layer.nearHand),
    ],
  );
}

Move _pushdown() {
  Pose at(double fore) => _standing(_swing(6, fore, -4), lean: 10);
  return Move(
    [Key(at(112)), Key(at(14))],
    turn: 18,
    gear: (b) => [
      ...tower(const V3(25, 108)),
      cable(const V3(25, 108), b.hands),
      rod(
        b.leftArm.end - V3.right * 3,
        b.rightArm.end + V3.right * 3,
        layer: Layer.nearHand,
      ),
    ],
  );
}

Move _overheadTriceps() {
  Pose at(double fore) => _standing(_swing(176, fore, -9, -17));
  return Move(
    [Key(at(290)), Key(at(182))],
    turn: 22,
    still: 0,
    gear: (b) =>
        dumbbell(b.hands + const V3(-1, -1), b.rightArm.second, Layer.nearHand),
  );
}

// Bent over

Pose _bent(Reach arm, {double lean = 62, double nod = -20}) =>
    Pose(hip: const V3(-10, 44), lean: lean, nod: nod, arm: arm, leg: _flat());

const _pulled = V3(-0.7, 1, 0.5);

Move _barbellRow() => Move(
  [
    Key(_bent(const ReachTo(V3(14, 27.6, 12), _pulled))),
    Key(_bent(const ReachTo(V3(2.5, 42, 13), _pulled))),
  ],
  turn: -42,
  gear: (b) => barbell(b.hands, near: Layer.body),
);

Move _backpackRow() => Move(
  [
    Key(_bent(const ReachTo(V3(14, 28.4, 3), _pulled))),
    Key(_bent(const ReachTo(V3(4, 43, 3), _pulled))),
  ],
  turn: -26,
  gear: (b) => backpack(b.hands, layer: Layer.body),
);

Move _rearDeltFly() {
  Pose at(double out) =>
      _bent(ReachBy(Swing(4, out), Swing(8, out * 0.82)), lean: 70);
  return Move(
    [Key(at(-6)), Key(at(76))],
    turn: -62,
    gear: dumbbells((_, _) => V3.ahead),
  );
}

Move _oneArmRow() {
  Pose at(V3 hand) => Pose(
    hip: const V3(-8, 46),
    lean: 72,
    nod: -16,
    arm: ReachTo(hand, const V3(-0.6, 1, 0.2)),
    leftArm: const ReachTo(V3(24, 24.2, -9), V3(-1, 0)),
    leg: const ReachTo(V3(-13, Bones.ankle, 9), _knee),
    leftLeg: const ReachTo(V3(-17, 25.8, -6), V3(1, -0.6)),
    leftFoot: 180,
  );
  return Move(
    [Key(at(const V3(20, 24, 10))), Key(at(const V3(5, 40.5, 11)))],
    turn: -18,
    oneSided: true,
    gear: (b) => [
      for (final s in bench(-24, 40, 21.3))
        Shape(
          [for (final p in s.points) p + const V3(0, 0, -8)],
          stuff: s.stuff,
          radius: s.radius,
          open: s.open,
        ),
      ...dumbbell(b.rightArm.end, V3.ahead, Layer.nearHand),
    ],
  );
}

Move _chestSupportedRow() {
  Pose at(V3 hand) => Pose(
    hip: const V3(-6, 42),
    lean: 50,
    nod: -14,
    arm: ReachTo(hand, const V3(-0.6, 0.8, 0.7)),
    leg: const ReachTo(V3(-40.4, 12, 6), V3(0.6, -1)),
    foot: -42,
    turnOut: 0,
  );
  // The lever turns at the feet and carries the plate just past the hands.
  const pivot = V3(-26, 4);
  return Move(
    [Key(at(const V3(22, 30, 10))), Key(at(const V3(9, 46, 12)))],
    turn: -26,
    gear: (b) {
      final along = (b.hands - pivot).unit;
      final end = b.hands + V3(along.y, -along.x) * 12;
      final way = (end - pivot).unit;
      final under = (b.rightFoot.toes - b.rightFoot.heel).cross(V3.right).unit;
      V3 plate(V3 Function(Foot) of) =>
          (of(b.rightFoot) + of(b.leftFoot)) * 0.5 + under * 3.6;
      return [
        rod(const V3(20, 50, -7), const V3(20, 1, -7), radius: 1.4),
        rod(const V3(-42, 1.6), const V3(34, 1.6), radius: 1.4),
        board(plate((f) => f.heel), plate((f) => f.toes), wide: 10),
        board(b.onHip(8.4, 8), b.onHip(8.4, 30), wide: 7, thick: 2.2),
        rod(pivot, end + way * 7, radius: 1.1),
        disc(end + way * 2, end + way * 5, 7),
        for (final hand in [b.leftArm.end, b.rightArm.end])
          rod(end, hand, radius: 0.9),
      ];
    },
  );
}

/// A hinge with straight arms that hold a weight just in front of the legs.
Pose _hinge(V3 hip, double lean, double out, {double near = 6}) {
  Pose at(double arms) => Pose(
    hip: hip,
    lean: lean,
    nod: -lean * 0.3,
    arm: _swing(arms, arms, out),
    leg: _flat(0, 6),
  );
  var arms = 30.0;
  while (arms > -30 && fromLegs(Body(at(arms))) > near) {
    arms -= 0.5;
  }
  return at(arms);
}

/// How far the hands are from the legs, seen from the side.
double fromLegs(Body b) {
  V3 flat(V3 p) => V3(p.x, p.y);
  final hand = flat(b.hands), l = b.rightLeg;
  double from(V3 a, V3 c) {
    final way = c - a;
    final t = ((hand - a).dot(way) / way.dot(way)).clamp(0.0, 1.0);
    return (hand - a - way * t).length;
  }

  return math.min(
    from(flat(l.root), flat(l.joint)),
    from(flat(l.joint), flat(l.end)),
  );
}

Move _romanian({required bool bar}) {
  final out = bar ? 6.0 : 2.0;
  return Move(
    _through([
      _hinge(_tall, 0, out),
      _hinge(const V3(-5, 50.8), 20, out),
      _hinge(const V3(-10, 49.4), 43, out),
      _hinge(const V3(-14, 47.6), 68, out),
    ], each: 400),
    turn: -42,
    still: 3,
    flows: true,
    gear: bar
        ? (b) => barbell(b.hands, near: Layer.body)
        : dumbbells((_, _) => V3.right),
  );
}

/// The knees go back first and make way for the bar. Then the hips come ahead.
Move _deadlift() => Move(
  _through([
    _hinge(const V3(-20, 35.5), 73, 6, near: 5),
    _hinge(const V3(-17.5, 41.5), 67, 6, near: 5),
    _hinge(const V3(-12.5, 46.6), 54, 6),
    _hinge(const V3(-6, 50.2), 26, 6),
    _hinge(_tall, 0, 6),
  ], each: 320),
  turn: -38,
  still: 0,
  flows: true,
  gear: (b) => barbell(b.hands, plate: 12, near: Layer.body),
);

// Squats

Move _squat(
  Reach top, {
  Reach? low,
  Gear? gear,
  double lean = 24,
  double turn = 38,
  V3 deep = const V3(-14, 27.5),
  double stand = -1,
}) {
  return Move(
    [
      Key(Pose(hip: V3(stand, 51), lean: 4, arm: top, leg: _flat(0, 9))),
      Key(
        Pose(
          hip: deep,
          lean: lean,
          nod: -lean * 0.6,
          arm: low ?? top,
          leg: _flat(0, 9),
        ),
      ),
    ],
    turn: turn,
    gear: gear ?? (_) => const [],
  );
}

Move _hinduSquat() {
  const toes = V3(8.9, Bones.footRadius);
  Pose at(double hipX, double hipY, double lean, double tip, double arm) =>
      Pose(
        hip: V3(hipX, hipY),
        lean: lean,
        arm: _swing(arm, arm + 6, 3),
        leg: ReachTo(_onToes(toes, tip) + V3.right * 6, _knee),
        foot: tip,
        turnOut: 0,
      );
  return Move([
    Key(at(0, 51.5, 0, 0, 84)),
    Key(at(-6, 23.5, 12, -42, -6), hold: 100),
  ], turn: 26);
}

Move _wallSit() {
  Pose at(V3 hip, V3 hand) => Pose(
    hip: hip,
    arm: ReachTo(hand, const V3(-1, 0, 0.6)),
    leg: _flat(12, 6),
  );
  return Move(
    [
      Key(at(const V3(-12, 44), const V3(-1, 45, 9)), hold: 500, move: 1300),
      Key(at(const V3(-12, 28.4), const V3(5, 36, 7))),
    ],
    turn: 26,
    once: true,
    gear: (b) => [box(const V3(-23, 1, -20), const V3(-19, 88, 20))],
  );
}

Move _splitSquat() {
  Pose at(V3 hip) => Pose(
    hip: hip,
    lean: 10,
    arm: _swing(0, 2, 4),
    leg: _flat(9, 5),
    leftLeg: const ReachTo(V3(-36, 24.4, -5), V3(0.4, -1)),
    leftFoot: 190,
    turnOut: 0,
  );
  return Move(
    [Key(at(const V3(-3, 48))), Key(at(const V3(-7, 29)))],
    turn: 22,
    oneSided: true,
    gear: (b) => [
      box(const V3(-52, 1, -14), const V3(-37, 18.4, 6), stuff: Stuff.soft),
      ...dumbbells((_, _) => V3.ahead)(b),
    ],
  );
}

/// The body stays in the middle of the picture, and the ground goes back below
/// it, as in walking.
Move _lunge() {
  // Down on the front foot, with the other on its toes behind.
  const front = ReachTo(V3(20, Bones.ankle, 5), _knee);
  final behind = ReachTo(
    _onToes(const V3(-21, Bones.footRadius), -62) + V3.right * 5,
    const V3(0.4, -1),
  );
  // On one leg, while the other passes on its way to the next step.
  const stands = ReachTo(V3(0, Bones.ankle, 5), _knee);
  const passes = ReachTo(V3(2, 19, 5), _knee);
  Pose at(
    double hip,
    (ReachTo, double) one,
    (ReachTo, double) other,
    bool right,
  ) {
    final (near, far) = right ? (one, other) : (other, one);
    return Pose(
      hip: V3(0, hip),
      lean: 4,
      arm: _swing(4, 10, 4),
      leg: near.$1,
      leftLeg: ReachTo(far.$1.end.mirrored, far.$1.joint.mirrored),
      foot: near.$2,
      leftFoot: far.$2,
      turnOut: 0,
    );
  }

  return Move(
    [
      for (final right in const [true, false]) ...[
        Key(at(51, (passes, -16), (stands, 0), right), move: 800, hold: 0),
        Key(at(29, (front, 0), (behind, -62), right), move: 800, hold: 200),
      ],
    ],
    turn: 20,
    flows: true,
  );
}

Move _stepUp() {
  const high = 14.0;
  Pose at(V3 hip, double lean, V3 left, double leftFoot) => Pose(
    hip: hip,
    lean: lean,
    arm: _swing(lean, lean + 14, 4),
    leg: const ReachTo(V3(22, high + Bones.ankle, 5), _knee),
    leftLeg: ReachTo(left, _knee.mirrored),
    leftFoot: leftFoot,
  );
  Key half() => Key(
    at(const V3(13, 58), 10, const V3(1, 22, -5), -34),
    move: 650,
    hold: 0,
  );
  return Move(
    [
      Key(at(const V3(3, 50), 12, const V3(0, Bones.ankle, -5), 0), move: 650),
      half(),
      Key(
        at(const V3(21, 65), 0, const V3(22, high + Bones.ankle, -5), 0),
        move: 650,
      ),
      half(),
    ],
    still: 0,
    turn: 22,
    oneSided: true,
    flows: true,
    gear: (_) => [
      box(const V3(14, 1, -12), const V3(38, high - 1, 12), stuff: Stuff.soft),
    ],
  );
}

// Calves

const _block = 8.0;

Move _standingCalfRaise() {
  Pose at(double tip) {
    final ankle = _onToes(const V3(9, _block + Bones.footRadius), tip);
    return Pose(
      hip: ankle + const V3(0, 46.7),
      arm: const ReachTo(V3(9, 1, 13), V3(0.6, -1, 0.3), onChest: true),
      leg: ReachTo(ankle + V3.right * 5, _knee),
      foot: tip,
      turnOut: 0,
    );
  }

  return Move(
    [Key(at(14)), Key(at(-40))],
    turn: -56,
    gear: (b) => [
      box(const V3(4, 1, -13), const V3(22, _block - 1, 13)),
      rod(const V3(32, 118), const V3(32, 1), radius: 1.8),
      for (final z in const [-11.0, 11.0]) ...[
        rod(V3(32, b.neck.y + 6, z), b.neck + V3(2, 6, z)),
        board(
          b.neck + V3(-4, 5.4, z),
          b.neck + V3(5, 5.4, z),
          wide: 2.4,
          layer: z < 0 ? Layer.behind : Layer.body,
        ),
      ],
    ],
  );
}

Move _seatedCalfRaise() {
  Pose at(double tip) {
    final ankle = _onToes(const V3(31, _block + Bones.footRadius), tip);
    return Pose(
      hip: const V3(0, 31),
      arm: const ReachTo(V3(15, 45, 6), V3(-0.6, -1, 0.6)),
      leg: ReachTo(ankle + V3.right * 6, const V3(0.3, 1)),
      foot: tip,
      turnOut: 0,
    );
  }

  return Move(
    [Key(at(14)), Key(at(-36))],
    turn: 16,
    gear: (b) {
      final k = (b.rightLeg.joint + b.leftLeg.joint) * 0.5 + const V3(-4, 7.4);
      return [
        box(const V3(27, 1, -13), const V3(44, _block - 1, 13)),
        rod(const V3(2, 22), const V3(2, 1), radius: 1.4),
        board(const V3(-7, 23.6), const V3(9, 23.6)),
        rod(k, k + const V3(30, 2)),
        rod(k + const V3(30, 4), V3(k.x + 30, 1), radius: 1.4),
        disc(
          k + const V3(20, 1.6, -3),
          k + const V3(20, 1.6, 3),
          7,
          layer: Layer.body,
        ),
        board(
          k + const V3(-4, 0),
          k + const V3(4, 0.6),
          wide: 11,
          layer: Layer.body,
        ),
      ];
    },
  );
}

Move _singleLegCalfRaise() {
  Pose at(double tip) {
    final ankle = _onToes(const V3(9, _block + Bones.footRadius), tip);
    return Pose(
      hip: ankle + const V3(0, 46.8),
      arm: _swing(0, 6, 4),
      leftArm: ReachTo(V3(25, ankle.y + 68, -10), const V3(0, -1, -0.4)),
      leg: ReachTo(ankle + V3.right * 3, _knee),
      leftLeg: _swing(8, -78),
      foot: tip,
      leftFoot: -90,
      turnOut: 0,
    );
  }

  return Move(
    [Key(at(14)), Key(at(-42))],
    turn: -26,
    oneSided: true,
    gear: (_) => [
      box(const V3(4, 1, -13), const V3(27, _block - 1, 13)),
      box(const V3(28, 1, -20), const V3(31, 112, 16)),
    ],
  );
}

// Hanging and holding the own weight

/// The height of a pull-up bar.
const _bar = 118.0;

/// Hanging from a bar, [below] it, with the knees a little back.
Pose _hanging(
  V3 hand,
  double below, {
  V3 pole = const V3(0, -1, 1),
  double lean = 0,
  double x = 0,
  double thigh = 6,
  double shin = -52,
}) => Pose(
  hip: V3(x, _bar - below - _spine),
  lean: lean,
  nod: -lean,
  arm: ReachTo(hand, pole),
  leg: _swing(thigh, shin),
  foot: shin - 20,
  turnOut: 0,
);

Move _pullUp() {
  const hand = V3(3, _bar, 19);
  return Move(
    [Key(_hanging(hand, 29.4)), Key(_hanging(hand, 4, lean: -8, x: 1))],
    turn: -72,
    gear: (_) => highBar(const V3(3, _bar)),
  );
}

Move _chinUp() {
  const hand = V3(4, _bar, 8), pole = V3(1, -0.8, 0.2);
  return Move(
    [
      Key(_hanging(hand, 30.6, pole: pole)),
      Key(_hanging(hand, 4, lean: -10, x: -1, pole: pole)),
    ],
    turn: -38,
    gear: (_) => highBar(const V3(4, _bar)),
  );
}

Move _hangingLegRaise() {
  const hand = V3(0, _bar, 12);
  Pose at(double legs, double lean) => _hanging(
    hand,
    30.7,
    lean: lean,
    x: -lean * 0.5,
    thigh: legs,
    shin: legs - 8,
  );
  return Move(
    [Key(at(4, 0)), Key(at(94, -14))],
    turn: 26,
    gear: (_) => highBar(const V3(0, _bar)),
  );
}

Move _dip() {
  Pose at(double y, double x, double lean) => Pose(
    hip: V3(x, y),
    lean: lean,
    nod: -lean * 0.5,
    arm: const ReachTo(V3(3, 58, 13), V3(-1, 0.1, 0.25)),
    leg: _swing(8, -62),
    foot: -84,
    turnOut: 0,
  );
  return Move(
    [Key(at(60, 0, 6)), Key(at(46, 1, 20))],
    turn: 24,
    gear: (_) => [
      for (final (z, layer) in const [
        (-13.0, Layer.behind),
        (13.0, Layer.nearHand),
      ]) ...[
        rod(V3(20, 54, z), V3(20, 1, z), layer: layer),
        rod(V3(-14, 54, z), V3(20, 54, z), layer: layer),
      ],
    ],
  );
}

Move _chairDip() {
  Pose at(V3 hip) => Pose(
    hip: hip,
    lean: -4,
    arm: const ReachTo(V3(-8, 31, 10), V3(-1, 0.1, 0.1)),
    leg: const ReachTo(V3(38, 6, 6), V3(0.2, 1)),
    foot: 24,
  );
  return Move(
    [Key(at(const V3(1, 32))), Key(at(const V3(3, 21)))],
    turn: 22,
    gear: (_) => [
      for (final x in const [-9.0, -27.0])
        for (final z in const [-12.0, 12.0])
          rod(V3(x, 25, z), V3(x, 1, z), radius: 1.1),
      box(const V3(-34, 1, -22), const V3(-30.5, 88, 22)),
      box(const V3(-28.5, 28, -13), const V3(-27, 58, 13)),
      board(const V3(-28, 26), const V3(-8, 26), wide: 13),
    ],
  );
}

Move _invertedRow() {
  const ankle = V3(42, 6, 5);
  Pose at(double up) {
    final a = up * math.pi / 180;
    return Pose(
      hip: V3(ankle.x - math.cos(a) * _leg, ankle.y + math.sin(a) * _leg),
      lean: up - 90,
      nod: 6,
      arm: const ReachTo(V3(-17, 46, 15), V3(0.3, -1, 0.7)),
      leg: const ReachTo(ankle, V3(0, 1)),
      foot: 84,
      turnOut: 0,
    );
  }

  return Move(
    [Key(at(11)), Key(at(27.5))],
    turn: 20,
    gear: (_) => [
      for (final z in const [-28.0, 28.0])
        rod(V3(-17, 57, z), V3(-17, 1, z), radius: 1.2),
      rod(const V3(-17, 46, -28), const V3(-17, 46, 0)),
      rod(const V3(-17, 46), const V3(-17, 46, 28), layer: Layer.nearHand),
    ],
  );
}

// On the floor

/// Between the shoulders of someone who lies on their back.
const _floor = V3(-27, 6.6);

/// Face up with the shoulders at [at] and the hips [up] degrees higher.
Pose _bridge(
  double up,
  Reach leg, {
  V3 at = _floor,
  Reach arm = const ReachTo(V3(2, 4, 13), V3(0, 0, 1)),
  Reach? leftLeg,
  double foot = 0,
  double? leftFoot,
  double nod = 0,
}) => Pose(
  hip: _from(at, _spine, up),
  lean: -90 - up,
  nod: nod == 0 ? up : nod,
  arm: arm,
  leg: leg,
  leftLeg: leftLeg,
  foot: foot,
  leftFoot: leftFoot,
  turnOut: 0,
);

const _raised = V3(0.3, 1);

Move _gluteBridge() {
  const leg = ReachTo(V3(23, Bones.ankle, 6), _raised);
  return Move([Key(_bridge(2, leg)), Key(_bridge(26, leg))], turn: 16);
}

Move _singleLegBridge() {
  const leg = ReachTo(V3(23, Bones.ankle, 5), _raised);
  Pose at(double up, double left) =>
      _bridge(up, leg, leftLeg: _swing(left, left), leftFoot: left);
  return Move([Key(at(2, 130)), Key(at(26, 122))], turn: 14, oneSided: true);
}

Move _towelLegCurl() {
  Pose at(double up, double x) =>
      _bridge(up, ReachTo(V3(x, 7, 5), const V3(0.2, 1)), foot: 62);
  return Move(
    [Key(at(24, 23)), Key(at(18, 46))],
    turn: 14,
    still: 0,
    gear: (b) => [
      board(
        V3(b.rightFoot.heel.x - 6, 1.6),
        V3(b.rightFoot.heel.x + 7, 1.6),
        wide: 10,
        thick: 1,
      ),
    ],
  );
}

Move _hipThrust() {
  const back = V3(-18, 28);
  Pose at(double up, V3 hand) => _bridge(
    up,
    const ReachTo(V3(31, Bones.ankle, 8), _raised),
    at: back,
    arm: ReachTo(hand, const V3(-0.2, -0.4, 1)),
    nod: up + 14,
  );
  return Move(
    [
      Key(at(-28, const V3(9.4, 22.3, 13))),
      Key(at(-1, const V3(8.9, 35.4, 13))),
    ],
    turn: 34,
    gear: (b) => [
      box(const V3(-37, 1, -20), const V3(-16.5, 20, 14), stuff: Stuff.soft),
      ...barbell(b.onHip(8, 2), inFront: true),
      // A thick pad around the bar.
      disc(
        b.onHip(8, 2) - V3.right * 9,
        b.onHip(8, 2) + V3.right * 9,
        3,
        layer: Layer.front,
        stuff: Stuff.soft,
      ),
    ],
  );
}

Move _crunch() {
  Pose at(double curl) => Pose(
    hip: const V3(2, 6.6),
    lean: -90,
    curl: curl,
    nod: curl * 0.35,
    arm: const ReachTo(V3(-2, 10, 7), V3(-0.4, 0.1, 1), onChest: true),
    leg: const ReachTo(V3(25, Bones.ankle, 6), _raised),
  );
  return Move([Key(at(2)), Key(at(25))], turn: 18);
}

Move _deadBug() {
  Pose at({bool right = false, bool left = false}) => Pose(
    hip: const V3(2, 6.6),
    lean: -90,
    // An arm and the leg of the other side reach away together.
    arm: right ? _swing(267, 268, 4) : _swing(180, 180),
    leftArm: left ? _swing(267, 268, -4) : _swing(180, 180),
    leg: left ? _swing(97, 94) : _swing(174, 92),
    leftLeg: right ? _swing(97, 94) : _swing(174, 92),
    foot: 96,
    leftFoot: 96,
    turnOut: 0,
  );
  return Move([
    Key(at()),
    Key(at(right: true)),
    Key(at()),
    Key(at(left: true)),
  ], turn: 12);
}

Move _superman() {
  Pose at(double up) => Pose(
    hip: const V3(0, 6.6),
    lean: 90,
    curl: -up,
    nod: -up * 0.3,
    arm: _swing(90 + up * 1.4, 90 + up * 1.4, 16),
    leg: _swing(-88 - up * 0.7, -88 - up * 0.7, 6),
    foot: 196 - up * 0.7,
    turnOut: 0,
  );
  return Move(
    [Key(at(0)), Key(at(11), hold: 700)],
    turn: 24,
    back: BackPart.low,
  );
}

Move _cableCrunch() {
  const knee = V3(-2, 4.8);
  Pose at(double thigh, double lean, double curl) => Pose(
    hip: _from(knee, Bones.thigh, 90 + thigh),
    lean: lean,
    curl: curl,
    nod: curl * 0.3,
    arm: const ReachTo(V3(7, 9, 7), V3(0.6, -1, 0.5), onChest: true),
    leg: const ReachTo(V3(-24.8, 7, 5), V3(1, -0.6)),
    foot: 176,
    turnOut: 0,
  );
  return Move(
    [Key(at(14, 6, 6)), Key(at(16, 36, 56))],
    turn: 18,
    gear: (b) => [
      ...tower(const V3(38, 104)),
      cable(const V3(38, 104), b.hands + b.high * 5),
      cable(b.hands + b.high * 5, b.leftArm.end),
      cable(b.hands + b.high * 5, b.rightArm.end, layer: Layer.nearHand),
    ],
  );
}

// Cardio

Move _walk() {
  Pose at(ReachTo near, double foot, ReachTo far, double farFoot, double arm) =>
      Pose(
        hip: V3(0, near.end.x == 0 || far.end.x == 0 ? 51.4 : 49.4),
        lean: 3,
        arm: _swing(arm, arm + 24, 4),
        leftArm: _swing(-arm, -arm + 24, -4),
        leg: near,
        leftLeg: ReachTo(far.end.mirrored, far.joint.mirrored),
        foot: foot,
        leftFoot: farFoot,
      );
  const ahead = ReachTo(V3(16, 6.4, 5), _knee);
  const under = ReachTo(V3(0, Bones.ankle, 5), _knee);
  const behind = ReachTo(V3(-17, 10.6, 5), _knee);
  const through = ReachTo(V3(-3, 14, 5), _knee);
  Key key(Pose p) => Key(p, move: 300, hold: 0);
  return Move(
    [
      key(at(ahead, 18, behind, -38, -26)),
      key(at(under, 0, through, -30, 0)),
      key(at(behind, -38, ahead, 18, 26)),
      key(at(through, -30, under, 0, 0)),
    ],
    still: 0,
    turn: 14,
    flows: true,
  );
}

Move _run() {
  Pose at(
    double hip,
    (double, double) near,
    (double, double) far,
    double arm,
  ) => Pose(
    hip: V3(0, hip),
    lean: 9,
    nod: -6,
    arm: _swing(arm, arm + 88, 6),
    leftArm: _swing(-arm, -arm + 88, -6),
    leg: _swing(near.$1, near.$2),
    leftLeg: _swing(far.$1, far.$2),
    foot: near.$2 * 0.8,
    leftFoot: far.$2 * 0.8,
  );
  const push = (-20.0, -38.0), drive = (38.0, -42.0);
  const land = (20.0, -12.0), fold = (2.0, -102.0);
  Key key(Pose p) => Key(p, move: 210, hold: 0);
  return Move(
    [
      key(at(54, push, drive, 50)),
      key(at(51.8, fold, land, 0)),
      key(at(54, drive, push, -50)),
      key(at(51.8, land, fold, 0)),
    ],
    still: 0,
    turn: 12,
    flows: true,
  );
}

Move _cycle() {
  const crank = V3(12, 19), r = 8.0;
  V3 pedal(double turn) {
    final a = turn * 2 * math.pi;
    return crank + V3(math.sin(a) * r, math.cos(a) * r);
  }

  ReachTo leg(double turn, double z) =>
      ReachTo(pedal(turn) + V3(-4, 5.4, z), _knee);
  Pose at(double turn) => Pose(
    hip: const V3(-7, 59),
    lean: 42,
    nod: -24,
    arm: const ReachTo(V3(34, 64, 9), V3(-0.2, -1, 0.4)),
    leg: leg(turn, 5),
    leftLeg: leg(turn + 0.5, -5),
    turnOut: 0,
    phase: turn,
  );
  return Move(
    [
      for (var i = 0; i <= 8; i++)
        Key(at(i / 8), move: i == 8 ? 0 : 140, hold: 0),
    ],
    still: 1,
    turn: 10,
    flows: true,
    gear: (b) => [
      for (final x in const [-24.0, 50.0]) ...[
        disc(V3(x, 17, -0.6), V3(x, 17, 0.6), 16.4, stuff: Stuff.ring),
        disc(V3(x, 17, -0.6), V3(x, 17, 0.6), 1.4),
      ],
      rod(crank, crank + (pedal(b.phase + 0.5) - crank) + const V3(0, 0, -5)),
      rod(const V3(-24, 17), crank),
      rod(const V3(-24, 17), const V3(-7, 45)),
      rod(crank, const V3(-8, 50)),
      rod(const V3(-6, 44), const V3(33, 50)),
      rod(crank, const V3(33, 47)),
      rod(const V3(50, 17), const V3(32, 60)),
      rod(const V3(33, 61, -10), const V3(33, 61, 10)),
      board(const V3(-13, 50.6), const V3(0, 50.6), wide: 3),
      disc(crank - V3.right, crank + V3.right, 4.4, stuff: Stuff.soft),
      rod(crank + const V3(0, 0, 3), pedal(b.phase) + const V3(0, 0, 3)),
      rod(
        pedal(b.phase) + const V3(-3, 0, 5),
        pedal(b.phase) + const V3(4, 0, 5),
      ),
    ],
  );
}

Move _swim() {
  Pose at(double turn) {
    // The right arm goes round from ahead, down, back and over the water.
    double arm(double t) => 90 - 360 * t;
    final kick = math.sin(turn * 4 * math.pi) * 11;
    // The elbow leads on the way over the water.
    double bend(double t) =>
        34 * math.max(0, math.sin((t - 0.5) * 2 * math.pi));
    return Pose(
      hip: const V3(0, 34),
      lean: 88,
      nod: -8,
      arm: _swing(arm(turn), arm(turn) + bend(turn), 5),
      leftArm: _swing(arm(turn + 0.5), arm(turn + 0.5) + bend(turn + 0.5), -5),
      leg: _swing(-88 + kick, -90 + kick * 1.4),
      leftLeg: _swing(-88 - kick, -90 - kick * 1.4),
      foot: -164,
      turnOut: 0,
    );
  }

  return Move(
    [
      for (var i = 0; i <= 12; i++)
        Key(at(i / 12), move: i == 12 ? 0 : 190, hold: 0),
    ],
    still: 9,
    turn: 10,
    flows: true,
    gear: (_) => [
      Shape(
        [
          for (var x = -66.0; x <= 70; x += 2)
            V3(x, 38 + math.sin(x / 4.5) * 1.2),
        ],
        layer: Layer.body,
        stuff: Stuff.line,
        open: true,
        radius: 0,
      ),
    ],
  );
}

Move _skip() {
  Pose at(double turn) {
    // In the air while the rope is below.
    final high = math.max(0.0, math.cos(turn * 2 * math.pi)) * 4;
    final tip = -10 - high * 5;
    return Pose(
      hip: V3(0, 50 + high),
      arm: const ReachTo(V3(9, -23, 21), V3(-1, -0.4, 0.5), onChest: true),
      leg: ReachTo(
        _onToes(V3(8.6, Bones.footRadius + high * 1.1), tip) + V3.right * 4,
        _knee,
      ),
      foot: tip,
      turnOut: 0,
      phase: turn,
    );
  }

  return Move(
    [
      for (var i = 0; i <= 8; i++)
        Key(at(i / 8), move: i == 8 ? 0 : 90, hold: 0),
    ],
    still: 4,
    turn: 84,
    flows: true,
    gear: (b) {
      final a = b.phase * 2 * math.pi, round = math.cos(a);
      final way = V3(-math.sin(a), -round);
      final rope = [
        for (var i = 0; i <= 24; i++)
          V3.lerp(b.leftArm.end, b.rightArm.end, i / 24) +
              V3.right * (math.sin(i / 12 * math.pi) * -7) +
              way * (math.sin(i / 24 * math.pi) * 58),
      ];
      return [
        Shape(
          rope,
          layer: math.sin(a) < 0 ? Layer.front : Layer.behind,
          stuff: Stuff.line,
          open: true,
          radius: 0,
        ),
      ];
    },
  );
}

Move _suryaNamaskar() {
  const pole = V3(-1, 0.2, 0.5);
  const down = V3(9, _hand, 10);
  const near = ReachTo(V3(0, Bones.ankle, 5), _knee);
  const back = ReachTo(V3(-64, 12, 4), V3(0.2, -1));
  Pose standing(V3 hand, {double lean = 0}) => Pose(
    hip: V3(-lean / 4, 51.4),
    lean: lean,
    curl: lean,
    arm: ReachTo(hand, const V3(0, -0.4, 1)),
    leg: near,
    turnOut: 0,
  );
  const fold = Pose(
    hip: V3(-6, 50),
    lean: 150,
    curl: 14,
    arm: ReachTo(down, pole),
    leg: near,
    turnOut: 0,
  );
  Pose lunge({required bool right}) => Pose(
    hip: const V3(-20, 21),
    lean: 68,
    nod: -34,
    arm: const ReachTo(down, pole),
    leg: right ? back : near,
    leftLeg: ReachTo(
      (right ? near : back).end.mirrored,
      (right ? near : back).joint.mirrored,
    ),
    foot: right ? -70 : 0,
    leftFoot: right ? 0 : -70,
    turnOut: 0,
  );
  Pose floor(V3 hip, double lean, double curl, double nod) => Pose(
    hip: hip,
    lean: lean,
    curl: curl,
    nod: nod,
    arm: const ReachTo(down, pole),
    leg: back,
    foot: -72,
    turnOut: 0,
  );
  final prayer = standing(const V3(9, 72, 1.4));
  final reach = standing(const V3(-10, 107, 7), lean: -8);
  Key key(Pose p, [int move = 900]) => Key(p, move: move, hold: 450);
  return Move(
    [
      key(prayer),
      key(reach, 1500),
      key(fold),
      key(lunge(right: true)),
      // The other foot steps back over the floor, not through it.
      Key(
        Pose(
          hip: const V3(-20.6, 28),
          lean: 81,
          nod: -24,
          arm: const ReachTo(down, pole),
          leg: back,
          leftLeg: const ReachTo(V3(-32, 16, -5), V3(0.4, -0.8, -0.2)),
          foot: -70,
          leftFoot: -40,
          turnOut: 0,
        ),
        move: 450,
        hold: 0,
      ),
      key(floor(const V3(-19.2, 25.4), 73, 0, -12)),
      key(floor(const V3(-19, 17), 99, 0, -20)),
      key(floor(const V3(-17.4, 14.6), 64, -32, -20)),
      key(floor(const V3(-31.4, 45.4), 135, 0, 0)),
      key(lunge(right: false)),
      key(fold, 1500),
      key(reach),
    ],
    still: 7,
    turn: 14,
  );
}

Move _sport() {
  Pose at(double upper, double fore, double lean, double x) => Pose(
    hip: V3(x, 47),
    lean: lean,
    arm: _swing(upper, fore, 14),
    leftArm: _swing(70 - lean * 2, 100 - lean * 2, -16),
    leg: const ReachTo(V3(-12, 6.4, 7), _knee),
    leftLeg: const ReachTo(V3(14, Bones.ankle, -7), V3(1, 0.1, -0.35)),
    foot: -12,
    leftFoot: 0,
  );
  return Move(
    [
      Key(at(196, 300, -8, -3), move: 700, hold: 350),
      Key(at(150, 128, 12, 3), move: 900, hold: 250),
    ],
    still: 0,
    turn: 30,
    gear: (b) {
      final a = b.rightArm, tip = a.end + a.second * 13;
      final head = tip + a.second * 7.6;
      final across = a.second.cross(V3.right).unit;
      return [
        rod(a.end - a.second * 2, tip, layer: Layer.nearHand, radius: 0.7),
        Shape(
          [
            for (var i = 0; i < 24; i++)
              head +
                  a.second * (7.6 * math.cos(i * math.pi / 12)) +
                  across * (5.8 * math.sin(i * math.pi / 12)),
          ],
          layer: Layer.nearHand,
          stuff: Stuff.ring,
        ),
        for (final k in const [-3.0, 0.0, 3.0])
          cable(
            head + across * k - a.second * 6,
            head + across * k + a.second * 6,
            layer: Layer.nearHand,
          ),
      ];
    },
  );
}

const _front = ReachTo(V3(3.6, 2, 15), V3(1, 0.4), onChest: true);
const _goblet = ReachTo(V3(9, -7, 3), V3(-0.2, -1, 0.5), onChest: true);
const _onBack = ReachTo(V3(-3, 0, 17), V3(-0.6, -1, 0.3), onChest: true);

final Map<String, Move> _moves = {
  // Chest
  'bench_press': _benchPress(bar: true),
  'db_bench_press': _benchPress(bar: false),
  'incline_db_press': _inclinePress(bar: false),
  'incline_bench_press': _inclinePress(bar: true),
  'chest_press_machine': _chestPress(),
  'cable_fly': _cableFly(),
  'pec_deck': _pecDeck(),
  'push_up': _pushUp(),
  'knee_push_up': _kneePushUp(),
  'hindu_push_up': _hinduPushUp(),
  // Back
  'lat_pulldown': _latPulldown(),
  'pull_up': _pullUp(),
  'chin_up': _chinUp(),
  'barbell_row': _barbellRow(),
  'db_row': _oneArmRow(),
  'cable_row': _cableRow(),
  'chest_supported_row': _chestSupportedRow(),
  'inverted_row': _invertedRow(),
  'backpack_row': _backpackRow(),
  'superman': _superman(),
  'shrug': _shrug(),
  // Shoulders
  'overhead_press': _overheadPress(),
  'db_shoulder_press': _dumbbellShoulderPress(),
  'shoulder_press_machine': _shoulderPressMachine(),
  'lateral_raise': _lateralRaise(),
  'rear_delt_fly': _rearDeltFly(),
  'face_pull': _facePull(),
  'pike_push_up': _pikePushUp(),
  // Biceps
  'db_curl': _curl(dumbbells(_across), turn: 52),
  'barbell_curl': _curl(
    (b) => barbell(b.hands, plate: 6.5, half: 22, inFront: true),
    turn: 58,
  ),
  'hammer_curl': _curl(dumbbells(_upright), turn: 12),
  'cable_curl': _curl(
    (b) => [
      ...tower(const V3(40, 6)),
      cable(const V3(40, 6), b.hands),
      rod(
        b.leftArm.end - V3.right * 3,
        b.rightArm.end + V3.right * 3,
        layer: Layer.nearHand,
      ),
    ],
    turn: 26,
  ),
  'backpack_curl': _curl((b) => backpack(b.hands), out: -11, turn: 24),
  // Triceps
  'triceps_pushdown': _pushdown(),
  'overhead_triceps': _overheadTriceps(),
  'skull_crusher': _skullCrusher(),
  'dip': _dip(),
  'chair_dip': _chairDip(),
  // Quads
  'back_squat': _squat(
    _onBack,
    lean: 36,
    turn: 48,
    deep: const V3(-10, 27.5),
    stand: 2,
    gear: (b) => barbell(b.onChest(-5.5, 0.5), near: Layer.body),
  ),
  'front_squat': _squat(
    _front,
    lean: 20,
    turn: 48,
    gear: (b) => barbell(b.onChest(4.6, 1.6), near: Layer.body, inFront: true),
  ),
  'goblet_squat': _squat(
    _goblet,
    gear: (b) => dumbbell(b.onChest(10, -8), b.high, Layer.nearHand),
  ),
  'leg_press': _legPress(),
  'leg_extension': _legExtension(),
  'split_squat': _splitSquat(),
  'lunge': _lunge(),
  'bodyweight_squat': _squat(
    _swing(4, 10, 3),
    low: _swing(86, 90, 3),
    lean: 28,
    turn: 30,
  ),
  'hindu_squat': _hinduSquat(),
  'step_up': _stepUp(),
  'wall_sit': _wallSit(),
  // Hamstrings
  'romanian_deadlift': _romanian(bar: true),
  'db_romanian_deadlift': _romanian(bar: false),
  'deadlift': _deadlift(),
  'leg_curl': _legCurl(),
  'towel_leg_curl': _towelLegCurl(),
  // Glutes
  'hip_thrust': _hipThrust(),
  'glute_bridge': _gluteBridge(),
  'single_leg_bridge': _singleLegBridge(),
  'hip_abduction': _hipAbduction(),
  // Calves
  'standing_calf_raise': _standingCalfRaise(),
  'seated_calf_raise': _seatedCalfRaise(),
  'single_leg_calf_raise': _singleLegCalfRaise(),
  // Core
  'plank': _plank(),
  'side_plank': _sidePlank(),
  'dead_bug': _deadBug(),
  'crunch': _crunch(),
  'cable_crunch': _cableCrunch(),
  'hanging_leg_raise': _hangingLegRaise(),
  // Cardio
  'walk': _walk(),
  'run': _run(),
  'cycle': _cycle(),
  'swim': _swim(),
  'skip': _skip(),
  'surya_namaskar': _suryaNamaskar(),
  'sport': _sport(),
};
