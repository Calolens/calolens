import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/theme.dart';

/// A card that a swipe towards the start deletes. It slides over one black card, so
/// the corners of both stay round.
class SwipeAway extends StatefulWidget {
  const SwipeAway({
    required Key super.key,
    required this.onGone,
    required this.child,
  });

  final VoidCallback onGone;
  final Widget child;

  @override
  State<SwipeAway> createState() => _SwipeAwayState();
}

class _SwipeAwayState extends State<SwipeAway> {
  bool _moving = false;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      if (_moving)
        Positioned.fill(
          child: Container(
            alignment: AlignmentDirectional.centerEnd,
            padding: const EdgeInsetsDirectional.only(end: Gap.x26),
            decoration: const BoxDecoration(
              color: Hue.carbon,
              borderRadius: Radii.card,
            ),
            child: const Icon(AppIcons.delete, color: Hue.white),
          ),
        ),
      Dismissible(
        key: widget.key!,
        direction: DismissDirection.endToStart,
        onUpdate: (d) {
          // On the way back it is silent: nothing will happen.
          if (d.reached && !d.previousReached) Feel.armed();
          final moving = d.progress > 0;
          if (moving != _moving) setState(() => _moving = moving);
        },
        onDismissed: (_) => widget.onGone(),
        child: widget.child,
      ),
    ],
  );
}
