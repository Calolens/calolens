import 'dart:ui' as ui;

import 'package:calolens/core/theme.dart';
import 'package:calolens/features/workout/figure/gear.dart';
import 'package:calolens/features/workout/figure/move.dart';
import 'package:calolens/features/workout/figure/moves.dart';
import 'package:calolens/features/workout/figure/painter.dart';
import 'package:calolens/features/workout/figure/skeleton.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:training_core/training_core.dart';

const _steps = 60;

/// Checks that need every moment of every movement. All problems of an
/// exercise are told at once.
void _each(
  List<String> Function(String id, Move move, List<Body> bodies) look,
) {
  final wrong = <String>[];
  for (final id in drawnMoves) {
    final m = moveOf(id)!;
    final bodies = [for (var i = 0; i <= _steps; i++) Body(m.at(i / _steps))];
    final found = look(id, m, bodies);
    if (found.isNotEmpty) wrong.add('$id: ${found.take(3).join('; ')}');
  }
  expect(wrong, isEmpty, reason: wrong.join('\n'));
}

Iterable<(String, Limb)> _legs(Body b) => [
  ('right leg', b.rightLeg),
  ('left leg', b.leftLeg),
];
Iterable<(String, Limb)> _arms(Body b) => [
  ('right arm', b.rightArm),
  ('left arm', b.leftArm),
];

void main() {
  test('every exercise has a picture, and no picture is left over', () {
    expect(drawnMoves.toSet(), {for (final e in exercises) e.id});
  });

  test('hands and feet reach their place, and no limb changes its length', () {
    _each(
      (id, m, bodies) => [
        for (final (i, b) in bodies.indexed)
          for (final (name, l) in [..._arms(b), ..._legs(b)])
            if (l.missed > 0.25)
              '$name misses by ${l.missed.toStringAsFixed(1)} at $i',
      ],
    );
  });

  test('knees bend only backwards', () {
    _each(
      (id, m, bodies) => [
        for (final (i, b) in bodies.indexed)
          for (final (name, l) in _legs(b))
            if (l.bend > 6 && b.hipSide.cross(l.first).dot(l.second) > 0.05)
              '$name bends ahead at $i',
      ],
    );
  });

  test('no joint folds more than a body can', () {
    _each(
      (id, m, bodies) => [
        for (final (i, b) in bodies.indexed) ...[
          for (final (name, l) in _arms(b))
            if (l.bend > 156) '$name folds ${l.bend.round()} at $i',
          for (final (name, l) in _legs(b))
            if (l.bend > 148) '$name folds ${l.bend.round()} at $i',
        ],
      ],
    );
  });

  test('nothing goes through the floor', () {
    _each(
      (id, m, bodies) => [
        for (final (i, b) in bodies.indexed) ...[
          for (final (name, y, r) in [
            ('head', b.head.y, 6.4),
            ('hips', b.hip.y, 5.6),
            ('waist', b.waist.y, 5.6),
            for (final (n, l) in _legs(b)) ...[
              ('$n knee', l.joint.y, 4.2),
              ('$n ankle', l.end.y, 3.7),
            ],
            for (final (n, l) in _arms(b)) ...[
              ('$n elbow', l.joint.y, 2.9),
              ('$n hand', l.end.y, 2.9),
            ],
            for (final f in [b.rightFoot, b.leftFoot]) ...[
              ('heel', f.heel.y, 2.5),
              ('toes', f.toes.y, 2.5),
            ],
          ])
            if (y - r < -1.5) '$name ${(y - r).toStringAsFixed(1)} at $i',
          for (final s in m.gear(b))
            for (final p in s.points)
              if (p.y < -0.5) 'a thing at ${p.y.toStringAsFixed(1)} at $i',
        ],
      ],
    );
  });

  test('a foot or a hand on the ground does not slide', () {
    // These move along the ground as they should.
    const moving = {
      'walk',
      'run',
      'lunge',
      'cycle',
      'swim',
      'surya_namaskar',
      'towel_leg_curl',
      'side_plank',
    };
    _each(
      (id, m, bodies) => [
        if (!moving.contains(id))
          for (final (name, of, r) in <(String, V3 Function(Body), double)>[
            ('right toes', (b) => b.rightFoot.toes, 2.5),
            ('left toes', (b) => b.leftFoot.toes, 2.5),
            ('right hand', (b) => b.rightArm.end, 2.9),
            ('left hand', (b) => b.leftArm.end, 2.9),
          ])
            for (var i = 1; i < bodies.length; i++)
              if (of(bodies[i]).y < r + 0.4 &&
                  of(bodies[i - 1]).y < r + 0.4 &&
                  (of(bodies[i]) - of(bodies[i - 1])).length > 1)
                '$name slides at $i',
      ],
    );
  });

  test('a movement ends where it begins and never jumps', () {
    _each((id, m, bodies) {
      final all = <String>[];
      List<V3> joints(Body b) => [
        b.hip,
        b.head,
        for (final (_, l) in [..._arms(b), ..._legs(b)]) ...[l.joint, l.end],
      ];
      // Each step takes as long as in a slow film.
      final most = m.length.inMilliseconds / _steps * 0.16 + 1;
      for (var i = 0; i < bodies.length; i++) {
        if (i == 0 && m.once) continue;
        final a = joints(bodies[i == 0 ? bodies.length - 1 : i - 1]);
        final b = joints(bodies[i]);
        for (var k = 0; k < a.length; k++) {
          final far = (a[k] - b[k]).length;
          if (far > most) {
            all.add('joint $k by ${far.toStringAsFixed(1)} at $i');
          }
        }
      }
      return all;
    });
  });

  testWidgets('the muscle that works is seen in every small picture', (
    t,
  ) async {
    final wrong = <String>[];
    await t.runAsync(() async {
      for (final e in exercises) {
        if (e.main == null) continue;
        final m = moveOf(e.id)!, r = ui.PictureRecorder();
        FigurePainter(
          move: m,
          pose: m.stillPose,
          main: e.main,
          helping: e.helping,
          room: stillBoundsOf(m),
        ).paint(ui.Canvas(r), const ui.Size(96, 96));
        final image = await r.endRecording().toImage(96, 96);
        final bytes = (await image.toByteData())!;
        var seen = 0;
        for (var i = 0; i < bytes.lengthInBytes; i += 4) {
          if (bytes.getUint32(i) ==
              (Hue.yellow.toARGB32() << 8 | 0xFF) & 0xFFFFFFFF) {
            seen++;
          }
        }
        if (seen < 7) wrong.add('${e.id} $seen');
      }
    });
    expect(wrong, isEmpty);
  });

  test('a weight that is lifted from the hips stays close to the legs', () {
    final wrong = [
      for (final id in [
        'deadlift',
        'romanian_deadlift',
        'db_romanian_deadlift',
      ])
        for (var i = 0; i <= _steps; i++)
          if (fromLegs(Body(moveOf(id)!.at(i / _steps))) case final far)
            if (far < 4 || far > 8) '$id ${far.toStringAsFixed(1)} at $i',
    ];
    expect(wrong, isEmpty);
  });

  test('a weight on a standing body stays above the feet', () {
    const free = [
      'back_squat',
      'front_squat',
      'goblet_squat',
      'deadlift',
      'romanian_deadlift',
      'db_romanian_deadlift',
      'overhead_press',
    ];
    final wrong = [
      for (final id in free)
        for (var i = 0; i <= _steps; i++)
          if (moveOf(id)!.gear(Body(moveOf(id)!.at(i / _steps)))
              case final things)
            if (_middle(things) case final x)
              if (x < -4 || x > 11) '$id ${x.toStringAsFixed(1)} at $i',
    ];
    expect(wrong, isEmpty);
  });
}

double _middle(List<Shape> things) {
  final x = [for (final s in things) ...s.points.map((p) => p.x)];
  return x.reduce((a, b) => a + b) / x.length;
}
