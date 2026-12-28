import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../../core/theme.dart';
import 'gear.dart' as gear;
import 'move.dart';
import 'skeleton.dart';

/// Looks at the figure from the side, the front or anywhere between.
class _Camera {
  _Camera(double degrees) : _a = degrees * math.pi / 180;

  final double _a;
  static const _tilt = 0.12;

  /// Up is negative, as on the screen.
  Offset call(V3 p) {
    final near = p.x * math.sin(_a) + p.z * math.cos(_a);
    return Offset(
      p.x * math.cos(_a) - p.z * math.sin(_a),
      -(p.y * math.cos(_tilt) - near * math.sin(_tilt)),
    );
  }

  /// 1 for a side that looks straight at the viewer, -1 for the far one.
  double facing(V3 n) => near(n);

  /// How much nearer to the viewer.
  double near(V3 n) => n.x * math.sin(_a) + n.z * math.cos(_a);
}

/// The room that a whole move takes, with everything used for it.
Rect boundsOf(Move move) => _bounds[move] ??= _room(move, [
  for (var i = 0; i <= 24; i++) move.at(i / 24),
]);
final _bounds = Expando<Rect>();

/// The room of the small picture.
Rect stillBoundsOf(Move move) =>
    _stillBounds[move] ??= _room(move, [move.stillPose]);
final _stillBounds = Expando<Rect>();

Rect _room(Move move, List<Pose> poses) {
  final camera = _Camera(move.turn);
  Rect? all;
  void add(V3 p, double r) {
    final o = Rect.fromCircle(center: camera(p), radius: r);
    all = all?.expandToInclude(o) ?? o;
  }

  for (final pose in poses) {
    final b = Body(pose);
    add(b.head, Bones.head);
    add(b.hip, _Parts.torso);
    add(b.waist, _Parts.torso);
    for (final l in [b.rightArm, b.leftArm, b.rightLeg, b.leftLeg]) {
      add(l.root, _Parts.leg);
      add(l.joint, _Parts.leg);
      add(l.end, _Parts.arm);
    }
    for (final f in [b.rightFoot, b.leftFoot]) {
      add(f.heel, Bones.footRadius);
      add(f.toes, Bones.footRadius);
    }
    for (final s in move.gear(b)) {
      for (final p in s.points) {
        add(p, s.radius);
      }
    }
  }
  return all!;
}

/// Half of the thickness of each part.
abstract final class _Parts {
  static const arm = 2.9;
  static const thigh = 4.6;
  static const leg = 3.7;
  static const torso = 5.6;
  static const neck = 2.5;
}

/// Draws one position of [move]: a carbon outline, white inside. The muscle
/// the exercise is for is yellow, and those that help are blue.
class FigurePainter extends CustomPainter {
  FigurePainter({
    required this.move,
    required this.pose,
    required this.main,
    required this.helping,
    this.line = 1.5,
    Rect? room,
  }) : room = room ?? boundsOf(move);

  final Move move;
  final Pose pose;
  final Muscle? main;
  final List<Muscle> helping;
  final double line;

  /// The part of the space that has to fit into the picture.
  final Rect room;

  @override
  void paint(Canvas canvas, Size size) {
    final inner = (Offset.zero & size).deflate(line);
    final k = math.min(inner.width / room.width, inner.height / room.height);
    canvas
      ..save()
      ..translate(
        inner.center.dx - room.center.dx * k,
        // Small things stand on the ground, not in the air.
        inner.bottom - room.bottom * k - (inner.height - room.height * k) / 2,
      )
      ..scale(k);
    _Drawing(
      canvas,
      _Camera(move.turn),
      line / k,
      main,
      helping,
    ).body(Body(pose), move);
    canvas.restore();
  }

  @override
  bool shouldRepaint(FigurePainter old) =>
      old.move != move ||
      old.pose != pose ||
      old.main != main ||
      old.line != line;
}

class _Drawing {
  _Drawing(this.canvas, this.camera, this.line, this.main, this.helping);

  final Canvas canvas;
  final _Camera camera;

  /// The outline, in units of the figure.
  final double line;
  final Muscle? main;
  final List<Muscle> helping;

  Color? _color(Muscle m) => m == main
      ? Hue.yellow
      : helping.contains(m)
      ? Hue.blue
      : null;

  void body(Body b, Move move) {
    final things = move.gear(b);
    void gearIn(gear.Layer layer) {
      for (final s in things) {
        if (s.layer == layer) _thing(s);
      }
    }

    // From the front both sides are as near.
    final front = camera.facing(V3.ahead).abs() > 0.8;
    gearIn(gear.Layer.behind);
    if (front) {
      // Someone who sits has the legs before the body.
      final still = Body(move.stillPose);
      final ahead = camera.near(still.rightLeg.joint - still.hip) > 8;
      if (ahead) _torso(b, move);
      _leg(b, b.leftLeg, b.leftFoot, rests: move.oneSided);
      _leg(b, b.rightLeg, b.rightFoot);
      if (!ahead) _torso(b, move);
      gearIn(gear.Layer.body);
      gearIn(gear.Layer.farHand);
      _arm(b, b.leftArm, rests: move.oneSided);
      gearIn(gear.Layer.nearHand);
      _arm(b, b.rightArm);
    } else {
      gearIn(gear.Layer.farHand);
      _arm(b, b.leftArm, rests: move.oneSided);
      _leg(b, b.leftLeg, b.leftFoot, rests: move.oneSided);
      _torso(b, move);
      _leg(b, b.rightLeg, b.rightFoot);
      gearIn(gear.Layer.body);
      gearIn(gear.Layer.nearHand);
      _arm(b, b.rightArm);
    }
    gearIn(gear.Layer.front);
  }

  Paint _stroke(double width, Color color) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = width
    ..color = color;

  /// Rounded pieces that grow together: first the outline of all, then the
  /// white inside of all.
  void _grown(List<(Path, double)> pieces, {bool filled = false}) {
    for (final (path, r) in pieces) {
      canvas.drawPath(path, _stroke(r * 2 + line, Hue.carbon));
    }
    for (final (path, r) in pieces) {
      canvas.drawPath(path, _stroke(r * 2 - line, Hue.white));
      if (filled) canvas.drawPath(path, Paint()..color = Hue.white);
    }
  }

  Path _path(List<V3> points, {bool close = false}) =>
      Path()..addPolygon([for (final p in points) camera(p)], close);

  /// [side] is where the muscle sits. On the far side it is not seen.
  void _muscle(Muscle m, V3 a, V3 b, double r, V3 side, {bool rests = false}) {
    final color = _color(m);
    if (rests || color == null || camera.facing(side) < -0.6) return;
    canvas.drawPath(_path([a, b]), _stroke(r * 2, color));
  }

  void _arm(Body b, Limb a, {bool rests = false}) {
    _grown([
      (_path([a.root, a.joint, a.end]), _Parts.arm),
    ]);
    // The side to which the elbow bends.
    final up = a.first;
    final fold = a.second - up * a.second.dot(up);
    final rest = b.chestSide.cross(up).unit;
    final front = (fold * 3 + rest).unit;
    const off = _Parts.arm * 0.34, r = _Parts.arm * 0.52;
    V3 at(double t) => a.root + up * (Bones.upperArm * t);
    _muscle(
      Muscle.triceps,
      at(0.3) - front * off,
      at(0.86) - front * off,
      r,
      -front,
      rests: rests,
    );
    _muscle(
      Muscle.biceps,
      at(0.36) + front * off,
      at(0.84) + front * off,
      r,
      front,
      rests: rests,
    );
    _muscle(
      Muscle.shoulders,
      at(0),
      at(0.2),
      _Parts.arm * 0.74,
      V3.up,
      rests: rests,
    );
  }

  void _leg(Body b, Limb l, Foot f, {bool rests = false}) {
    _grown([
      (_path([l.root, l.joint]), _Parts.thigh),
      (_path([l.joint, l.end]), _Parts.leg),
      (_path([f.ankle, f.heel, f.toes]), Bones.footRadius),
    ]);
    final thigh = l.first, shin = l.second;
    final front = b.hipSide.cross(thigh).unit;
    final calf = -b.hipSide.cross(shin).unit;
    final out = b.hipSide * ((l.root - b.hip).dot(b.hipSide).sign * 2);
    V3 at(double t) => l.root + thigh * (Bones.thigh * t);
    const off = _Parts.thigh * 0.36, r = _Parts.thigh * 0.5;
    _muscle(
      Muscle.quads,
      at(0.2) + front * off,
      at(0.86) + front * off,
      r,
      front,
      rests: rests,
    );
    _muscle(
      Muscle.hamstrings,
      at(0.28) - front * off,
      at(0.86) - front * off,
      r,
      -front,
      rests: rests,
    );
    _muscle(
      Muscle.calves,
      l.joint + shin * (Bones.shin * 0.2) + calf * (_Parts.leg * 0.3),
      l.joint + shin * (Bones.shin * 0.5) + calf * (_Parts.leg * 0.3),
      _Parts.leg * 0.54,
      calf,
      rests: rests,
    );
    _muscle(
      Muscle.glutes,
      l.root + out - b.hipFront * 1.4 + b.low * 1.2,
      l.root + out - b.hipFront * 1.4 - b.low * 1.2,
      _Parts.thigh * 0.58,
      // They reach round the side of the hip.
      const V3(0, 0),
      rests: rests,
    );
  }

  void _torso(Body b, Move move) {
    final up = b.high, side = b.chestSide;
    final wide = side * (Bones.shoulder - 3.2);
    final lift = (b.rightArm.root + b.leftArm.root) * 0.5 - b.neck;
    final top = b.neck + lift - up * 2.4, mid = b.waist;
    final waist = b.hipSide * 2.6, hip = b.hipSide * (Bones.hip - 1);
    final low = b.hip + b.low * 0.8;
    _grown([
      (_path([b.neck - up, b.head]), _Parts.neck),
      (
        _path([
          top + wide,
          mid + waist,
          low + hip,
          low - hip,
          mid - waist,
          top - wide,
        ], close: true),
        _Parts.torso,
      ),
    ], filled: true);
    final front = b.chestFront;
    for (final s in const [1.0, -1.0]) {
      final out = side * s;
      // A chest or a back that is seen from its front is broad.
      _muscle(
        Muscle.chest,
        b.neck - up * 5.2 + front * 2.9 + out * 2.2,
        b.neck - up * 4.6 + front * 2.9 + out * 6,
        2.7,
        front,
      );
      final (from, to) = switch (move.back) {
        BackPart.wide => (
          b.neck - up * 4 + out * 6,
          b.neck - up * 14 + out * 2.6,
        ),
        BackPart.high => (
          b.neck + lift + up * 0.6 + out * 1,
          b.neck + lift - up * 2 + out * 6,
        ),
        BackPart.low => (
          b.waist + up * 5 + out * 2,
          b.waist - up * 6 + out * 2,
        ),
      };
      _muscle(Muscle.back, from - front * 2.7, to - front * 2.7, 2.6, -front);
    }
    _muscle(
      Muscle.core,
      b.waist + b.high * 1 + front * 2.6,
      b.hip + b.low * 4 + b.hipFront * 2.6,
      2.7,
      front,
    );
    // The groove of the back tells it from the front.
    if (camera.facing(-front) > 0.3) {
      V3 on(V3 p) => p - front * (_Parts.torso - 1);
      canvas.drawPath(
        _path([on(b.neck - up * 6), on(b.waist), on(b.hip + b.high * 5)]),
        _stroke(line * 0.8, Hue.carbon),
      );
    }
    final head = camera(b.head);
    canvas
      ..drawCircle(head, Bones.head, Paint()..color = Hue.white)
      ..drawCircle(head, Bones.head, _stroke(line, Hue.carbon));
  }

  void _thing(gear.Shape s) {
    if (s.open) {
      final path = _path(s.points);
      if (s.stuff == gear.Stuff.line) {
        canvas.drawPath(path, _stroke(line, Hue.carbon));
        return;
      }
      canvas
        ..drawPath(path, _stroke(s.radius * 2 + line, Hue.carbon))
        ..drawPath(
          path,
          _stroke(math.max(0.1, s.radius * 2 - line), Hue.plaster),
        );
      return;
    }
    final path = Path()
      ..addPolygon(_hull([for (final p in s.points) camera(p)]), true);
    if (s.stuff == gear.Stuff.plate) {
      canvas.drawPath(path, _stroke(s.radius * 2, Hue.carbon));
      return;
    }
    if (s.stuff == gear.Stuff.ring) {
      canvas.drawPath(path, _stroke(line, Hue.carbon));
      return;
    }
    final color = switch (s.stuff) {
      gear.Stuff.weight => Hue.carbon,
      gear.Stuff.soft => Hue.plaster,
      _ => Hue.white,
    };
    canvas
      ..drawPath(path, _stroke(s.radius * 2 + line, Hue.carbon))
      ..drawPath(path, _stroke(math.max(0.1, s.radius * 2 - line), color))
      ..drawPath(path, Paint()..color = color);
  }

  /// The outline around points on the screen.
  static List<Offset> _hull(List<Offset> points) {
    final p = [...points]
      ..sort(
        (a, b) => a.dx == b.dx ? a.dy.compareTo(b.dy) : a.dx.compareTo(b.dx),
      );
    List<Offset> half(Iterable<Offset> all) {
      final h = <Offset>[];
      for (final o in all) {
        while (h.length > 1) {
          final a = h[h.length - 2], b = h.last;
          final turn =
              (b.dx - a.dx) * (o.dy - a.dy) - (b.dy - a.dy) * (o.dx - a.dx);
          if (turn > 0) break;
          h.removeLast();
        }
        h.add(o);
      }
      return h..removeLast();
    }

    return [...half(p), ...half(p.reversed)];
  }
}
