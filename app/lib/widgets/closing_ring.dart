import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// A small ring that closes while something is about to go on by itself, with
/// the seconds that are left inside.
class ClosingRing extends StatelessWidget {
  const ClosingRing(this.time, {super.key});

  /// Runs from 0 to 1.
  final AnimationController time;

  static const size = Gap.x26;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: AnimatedBuilder(
        animation: time,
        builder: (context, _) {
          // The colour of the button that it stands on.
          final ink = DefaultTextStyle.of(context).style.color ?? Hue.carbon;
          final seconds = (time.duration!.inMilliseconds / 1000);
          final left = (seconds * (1 - time.value)).ceil().clamp(1, 9);
          return Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: time.value,
                strokeWidth: 2.5,
                color: ink,
                backgroundColor: ink.withValues(alpha: 0.25),
              ),
              Text(
                '$left',
                textScaler: TextScaler.noScaling,
                style: context.text.labelMedium?.copyWith(color: ink),
              ),
            ],
          );
        },
      ),
    ),
  );
}
