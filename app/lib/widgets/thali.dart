import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/diary.dart';
import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'surfaces.dart';

/// The day as a thali: the rim fills towards the goal, and each meal is a
/// katori on the plate.
class Thali extends StatelessWidget {
  const Thali({
    required this.kcalBySlot,
    required this.center,
    required this.onTapSlot,
    super.key,
    this.progress,
    this.showNumbers = true,
  });

  /// Slots with something logged. A slot that is missing is an empty katori.
  final Map<MealSlot, double> kcalBySlot;
  final Widget center;
  final void Function(MealSlot) onTapSlot;

  /// Share of the daily goal, or null without a goal.
  final double? progress;
  final bool showNumbers;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = math.min(box.maxWidth, 296.0), p = context.palette;
      final katori = size * 0.21, orbit = size * 0.3;
      return Center(
        child: SizedBox.square(
          dimension: size,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: (progress ?? 0).clamp(0, 1).toDouble()),
            duration: Motion.of(context, Motion.count),
            curve: Motion.curve,
            builder: (_, v, child) => CustomPaint(
              painter: _Plate(
                plate: p.plate,
                track: p.track,
                fill: p.energy,
                shadow: p.shadow,
                progress: v,
              ),
              child: child,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(width: size * 0.38, child: center),
                for (final (i, slot) in MealSlot.values.indexed)
                  Transform.translate(
                    // Clockwise from the top left, in the order of the day.
                    offset: Offset.fromDirection(
                      math.pi * (1.25 + 0.5 * i),
                      orbit,
                    ),
                    child: _Katori(
                      slot: slot,
                      size: katori,
                      kcal: kcalBySlot[slot],
                      showNumber: showNumbers,
                      onTap: () => onTapSlot(slot),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _Katori extends StatelessWidget {
  const _Katori({
    required this.slot,
    required this.size,
    required this.kcal,
    required this.showNumber,
    required this.onTap,
  });

  final MealSlot slot;
  final double size;
  final double? kcal;
  final bool showNumber;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final full = kcal != null, l = context.l, c = context.colors;
    final ink = full ? c.onPrimary : c.onSurface;
    return Semantics(
      button: true,
      label: full
          ? (showNumber
                ? l.katoriFull(l.slot(slot), fmt(kcal!))
                : l.katoriLogged(l.slot(slot)))
          : l.katoriEmpty(l.slot(slot)),
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: onTap,
        shape: const CircleBorder(),
        scale: 0.92,
        child: AnimatedContainer(
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
          width: size,
          height: size,
          color: full
              ? c.primary
              : context.palette.track.withValues(alpha: 0.6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 2,
            children: [
              Icon(slotIcon(slot), size: size * 0.32, color: ink),
              if (!full)
                Icon(Icons.add_rounded, size: size * 0.24, color: ink)
              else if (!showNumber)
                Icon(Icons.check_rounded, size: size * 0.24, color: ink)
              else
                Text(
                  fmt(kcal!),
                  textScaler: TextScaler.noScaling,
                  style: context.text.labelMedium?.copyWith(
                    color: ink,
                    height: 1.2,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Plate extends CustomPainter {
  const _Plate({
    required this.plate,
    required this.track,
    required this.fill,
    required this.shadow,
    required this.progress,
  });

  final Color plate;
  final Color track;
  final Color fill;
  final Color shadow;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero), r = size.width / 2;
    const rim = 10.0, inset = 10.0;
    final ring = Rect.fromCircle(center: c, radius: r - inset - rim / 2);
    Paint stroke(Color color) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = rim
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas
      ..drawCircle(
        c + const Offset(0, 6),
        r - 6,
        Paint()
          ..color = shadow
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16),
      )
      ..drawCircle(c, r, Paint()..color = plate)
      ..drawArc(ring, 0, 2 * math.pi, false, stroke(track));
    if (progress > 0) {
      canvas.drawArc(
        ring,
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        stroke(fill),
      );
    }
  }

  @override
  bool shouldRepaint(_Plate old) =>
      old.progress != progress || old.plate != plate || old.fill != fill;
}
