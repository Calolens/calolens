import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/diary.dart';
import '../core/text.dart';
import '../core/theme.dart';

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
      final size = math.min(box.maxWidth, 320.0);
      final katori = size * 0.235, orbit = size * 0.315;
      return Center(
        child: SizedBox.square(
          dimension: size,
          child: CustomPaint(
            painter: _Plate(
              steel: context.palette.steel,
              edge: context.palette.steelEdge,
              fill: context.colors.primary,
              progress: progress,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(width: size * 0.42, child: center),
                for (final (i, slot) in MealSlot.values.indexed)
                  Transform.translate(
                    // Clockwise from the top left, in the order of the day.
                    offset: Offset.fromDirection(
                      math.pi * (1.25 + 0.5 * i),
                      orbit * 1.06,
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
    final full = kcal != null, l = context.l;
    final ink = full ? context.colors.onPrimary : context.colors.onSurface;
    return Semantics(
      button: true,
      label: full
          ? (showNumber
                ? l.katoriFull(l.slot(slot), fmt(kcal!))
                : l.katoriLogged(l.slot(slot)))
          : l.katoriEmpty(l.slot(slot)),
      excludeSemantics: true,
      child: Material(
        color: full ? context.colors.primary : context.colors.surface,
        shape: CircleBorder(
          side: BorderSide(color: context.palette.steelEdge, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: size,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(slotIcon(slot), size: size * 0.3, color: ink),
                const SizedBox(height: 2),
                if (full && !showNumber)
                  Icon(Icons.check, size: size * 0.22, color: ink)
                else
                  Text(
                    full ? fmt(kcal!) : '+',
                    textScaler: TextScaler.noScaling,
                    style: context.text.labelLarge?.copyWith(
                      color: ink,
                      height: 1.1,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Plate extends CustomPainter {
  const _Plate({
    required this.steel,
    required this.edge,
    required this.fill,
    required this.progress,
  });

  final Color steel;
  final Color edge;
  final Color fill;
  final double? progress;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero), r = size.width / 2;
    const rim = 10.0;
    canvas
      ..drawCircle(c, r - rim / 2, Paint()..color = steel)
      ..drawCircle(
        c,
        r - rim / 2,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rim
          ..color = edge,
      )
      ..drawCircle(
        c,
        r - rim - 6,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = edge,
      );
    final p = progress;
    if (p != null && p > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r - rim / 2),
        -math.pi / 2,
        2 * math.pi * math.min(p, 1),
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = rim
          ..strokeCap = StrokeCap.round
          ..color = fill,
      );
    }
  }

  @override
  bool shouldRepaint(_Plate old) =>
      old.progress != progress || old.steel != steel || old.fill != fill;
}
