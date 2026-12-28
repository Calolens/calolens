import 'dart:math' as math;

import 'skeleton.dart';

/// Where a thing stands between the parts of the body, from the back to the
/// front.
enum Layer { behind, farHand, body, nearHand, front }

/// What a thing is made of. The colours are in the painter.
enum Stuff { frame, weight, line, soft, ring, plate }

/// A flat piece of equipment: the outline around [points], or a line through
/// them when [open].
class Shape {
  const Shape(
    this.points, {
    this.layer = Layer.behind,
    this.stuff = Stuff.frame,
    this.radius = 0.6,
    this.open = false,
  });

  final List<V3> points;
  final Layer layer;
  final Stuff stuff;

  /// Half the thickness of a line, or how round the corners are.
  final double radius;
  final bool open;
}

typedef Gear = List<Shape> Function(Body body);

/// A box from the corner [a] to the corner [b].
Shape box(
  V3 a,
  V3 b, {
  Layer layer = Layer.behind,
  Stuff stuff = Stuff.frame,
  double radius = 1,
}) => Shape(
  [
    for (final x in [a.x, b.x])
      for (final y in [a.y, b.y])
        for (final z in [a.z, b.z]) V3(x, y, z),
  ],
  layer: layer,
  stuff: stuff,
  radius: radius,
);

/// A bench or a back rest: a board from [a] to [b], [wide] to both sides.
Shape board(
  V3 a,
  V3 b, {
  double wide = 7,
  double thick = 1.8,
  Layer layer = Layer.behind,
  Stuff stuff = Stuff.soft,
}) => Shape(
  [
    for (final p in [a, b])
      for (final z in [-wide, wide]) V3(p.x, p.y, p.z + z),
  ],
  layer: layer,
  stuff: stuff,
  radius: thick,
);

Shape rod(
  V3 a,
  V3 b, {
  Layer layer = Layer.behind,
  double radius = 0.9,
  Stuff stuff = Stuff.frame,
}) => Shape([a, b], layer: layer, open: true, radius: radius, stuff: stuff);

/// A rope or a cable.
Shape cable(V3 a, V3 b, {Layer layer = Layer.behind}) =>
    Shape([a, b], layer: layer, open: true, radius: 0, stuff: Stuff.line);

/// A round plate or a wheel around the line from [a] to [b].
Shape disc(
  V3 a,
  V3 b,
  double r, {
  Layer layer = Layer.behind,
  Stuff stuff = Stuff.weight,
  double radius = 0.4,
}) {
  final axis = (b - a).unit;
  final u = axis.cross(axis.y.abs() < 0.9 ? V3.up : V3.ahead).unit;
  final v = axis.cross(u);
  return Shape(
    [
      for (final p in [a, b])
        for (var i = 0; i < 48; i++)
          p +
              u * (r * math.cos(i * math.pi / 24)) +
              v * (r * math.sin(i * math.pi / 24)),
    ],
    layer: layer,
    stuff: stuff,
    radius: radius,
  );
}

/// A dumbbell in a hand at [at]. [axis] runs through its handle.
List<Shape> dumbbell(V3 at, V3 axis, Layer layer) {
  final a = axis.unit;
  return [
    rod(at - a * 5, at + a * 5, layer: layer),
    disc(at - a * 6.6, at - a * 3.8, 3.7, layer: layer),
    disc(at + a * 3.8, at + a * 6.6, 3.7, layer: layer),
  ];
}

/// One in each hand.
Gear dumbbells(V3 Function(Body, Limb) axis) =>
    (b) => [
      ...dumbbell(b.leftArm.end, axis(b, b.leftArm), Layer.farHand),
      ...dumbbell(b.rightArm.end, axis(b, b.rightArm), Layer.nearHand),
    ];

/// A plate with a thick rim. What is behind it can be seen through it.
Shape _plate(V3 a, V3 b, double r, Layer layer) =>
    disc(a, b, r - 1.7, layer: layer, stuff: Stuff.plate, radius: 1.7);

/// A barbell across the body with its middle at [at].
List<Shape> barbell(
  V3 at, {
  double plate = 8.6,
  double half = 27,
  Layer near = Layer.nearHand,
  Layer far = Layer.behind,
  V3 axis = V3.right,

  /// Whether the bar is seen before the body.
  bool inFront = false,
}) {
  final a = axis.unit;
  return [
    _plate(at - a * (half - 1), at - a * (half - 4), plate, far),
    rod(at - a * (half + 2), at, layer: inFront ? Layer.body : far),
    rod(at, at + a * (half + 2), layer: near),
    _plate(
      at + a * (half - 4),
      at + a * (half - 1),
      plate,
      near == Layer.behind ? Layer.behind : Layer.front,
    ),
  ];
}

/// A backpack that hangs from the hands at [at].
List<Shape> backpack(V3 at, {Layer layer = Layer.nearHand}) => [
  cable(at, at + const V3(-3, -4), layer: layer),
  cable(at, at + const V3(3, -4), layer: layer),
  box(
    at + const V3(-4, -16, -3.5),
    at + const V3(4, -5, 3.5),
    layer: layer,
    stuff: Stuff.soft,
    radius: 2.5,
  ),
  box(
    at + const V3(1.5, -15, -2.5),
    at + const V3(5, -10.5, 3.5),
    layer: layer,
    stuff: Stuff.soft,
    radius: 1,
  ),
];

/// A flat bench from [from] to [to], with its top at [high].
List<Shape> bench(double from, double to, double high, {double wide = 7}) => [
  rod(V3(from + 5, high - 3), V3(from + 5, 1)),
  rod(V3(to - 5, high - 3), V3(to - 5, 1)),
  board(V3(from, high - 1.8), V3(to, high - 1.8), wide: wide),
];

/// A seat with a back that leans like the chest of [b].
List<Shape> seat(Body b, {double back = 30, double front = 13}) {
  final top = b.hip.y - 7.4;
  return [
    rod(V3(b.hip.x + 2, top - 2), V3(b.hip.x + 2, 1), radius: 1.4),
    board(b.onHip(-7.6, 1), b.onHip(-7.6, back)),
    board(V3(b.hip.x - 4, top), V3(b.hip.x + front, top)),
  ];
}

/// A pull-up bar at [at] that hangs from the ceiling.
List<Shape> highBar(V3 at) => [
  for (final z in const [-26.0, 26.0])
    rod(at + V3(0, 0, z), at + V3(0, 9, z), radius: 1.2),
  rod(at - V3.right * 30, at + V3.right * 30),
];

/// The tower of a cable machine, with its wheel at [at].
List<Shape> tower(V3 at, {double z = 0}) => [
  rod(V3(at.x + 5, at.y + 3, z), V3(at.x + 5, 1, z), radius: 1.6),
  disc(V3(at.x, at.y, z - 1), V3(at.x, at.y, z + 1), 2.6),
];
