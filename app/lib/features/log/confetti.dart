import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/motion.dart';
import '../../core/theme.dart';

/// Paper pieces that fall once and come to rest above and below the number.
/// None when the phone asks for less motion.
class Confetti extends StatelessWidget {
  const Confetti({required this.on, required this.child, super.key});

  final bool on;
  final Widget child;

  /// Where a piece lands (-1 to 1), its width and height, colour and turn.
  static const _pieces = [
    (-0.94, -0.9, 31.0, 13.0, Hue.pink, -24.0),
    (0.72, -1.0, 26.0, 26.0, Hue.yellow, 0.0),
    (-0.5, 0.96, 18.0, 18.0, Hue.blue, 0.0),
    (0.42, -0.92, 13.0, 13.0, Hue.pink, 0.0),
    (-0.66, -1.0, 18.0, 18.0, Hue.blue, 0.0),
    (0.9, 0.98, 31.0, 13.0, Hue.pink, 18.0),
    (-0.92, 1.0, 26.0, 26.0, Hue.yellow, 0.0),
    (0.98, -0.84, 13.0, 13.0, Hue.blue, 0.0),
    (0.52, 0.9, 13.0, 13.0, Hue.yellow, 0.0),
    (0.04, 1.0, 31.0, 13.0, Hue.blue, -12.0),
  ];

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: Gap.x31),
        child: child,
      ),
      if (on && !MediaQuery.disableAnimationsOf(context))
        Positioned.fill(
          child: IgnorePointer(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: Motion.count,
              builder: (_, t, _) => Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final (i, piece) in _pieces.indexed)
                    _piece(context, piece, ((t - 0.04 * i) / (1 - 0.04 * i))),
                ],
              ),
            ),
          ),
        ),
    ],
  );

  /// [t] is how far it has fallen. All start above the page.
  Widget _piece(
    BuildContext context,
    (double, double, double, double, Color, double) piece,
    double t,
  ) {
    final (x, y, width, height, color, turn) = piece;
    final left = 1 - Motion.curve.transform(t.clamp(0, 1));
    return Align(
      alignment: Alignment(x, y),
      child: Transform.translate(
        offset: Offset(0, -left * MediaQuery.sizeOf(context).height / 2),
        child: Transform.rotate(
          angle: (turn + 180 * left) * math.pi / 180,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: Radii.button,
              border: const Border.fromBorderSide(hairline),
            ),
          ),
        ),
      ),
    );
  }
}
