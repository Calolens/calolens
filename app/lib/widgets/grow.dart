import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';

/// Moves the things below when its child gets taller or shorter. A person who
/// turned animations off sees the new size at once.
class Grow extends StatelessWidget {
  const Grow({
    required this.child,
    super.key,
    this.duration = Motion.move,
    this.alignment = Alignment.topCenter,
    this.clip = Clip.hardEdge,
  });

  final Widget child;
  final Duration duration;
  final Alignment alignment;
  final Clip clip;

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? child
      : AnimatedSize(
          duration: duration,
          curve: Motion.curve,
          alignment: alignment,
          clipBehavior: clip,
          child: child,
        );
}
