import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/theme.dart';

/// A panel of content: white with a thin black border.
class PaperCard extends StatelessWidget {
  const PaperCard({
    required this.child,
    super.key,
    this.padding = Gap.card,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    shape: const RoundedRectangleBorder(
      borderRadius: Radii.card,
      side: hairline,
    ),
    color: Hue.white,
    scale: 0.985,
    child: Padding(padding: padding, child: child),
  );
}

/// A confetti card in yellow, pink or blue. At most three in one view.
class Sticker extends StatelessWidget {
  const Sticker({
    required this.color,
    required this.child,
    super.key,
    this.padding = Gap.card,
    this.onTap,
    this.turn = 0,
  });

  final Color color;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Degrees, for stickers that are only decoration.
  final double turn;

  @override
  Widget build(BuildContext context) {
    final card = Pressable(
      onTap: onTap,
      borderRadius: Radii.card,
      color: color,
      scale: 0.97,
      child: Padding(padding: padding, child: child),
    );
    return turn == 0
        ? card
        : Transform.rotate(angle: turn * math.pi / 180, child: card);
  }
}

/// The small white pill on a sticker.
class Tag extends StatelessWidget {
  const Tag(
    this.text, {
    super.key,
    this.color = Hue.white,
    this.icon,
    this.outlined = false,
  });

  final String text;
  final Color color;
  final IconData? icon;

  /// Over a photo or the camera, which can be as white as the tag.
  final bool outlined;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: Gap.x11, vertical: Gap.x4),
    decoration: BoxDecoration(
      color: color,
      borderRadius: Radii.tag,
      border: outlined ? const Border.fromBorderSide(hairline) : null,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: Gap.x4,
      children: [
        if (icon != null) Icon(icon, size: 14),
        Flexible(
          child: Text(
            text,
            style: context.text.bodySmall?.copyWith(color: Hue.obsidian),
          ),
        ),
      ],
    ),
  );
}

/// An area that answers a touch by shrinking a little. Keyboard focus and
/// screen readers work as for any other button.
class Pressable extends StatefulWidget {
  const Pressable({
    required this.child,
    required this.onTap,
    super.key,
    this.onLongPress,
    this.color = Colors.transparent,
    this.borderRadius = BorderRadius.zero,
    this.shape,
    this.scale = 0.965,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color color;
  final BorderRadius borderRadius;
  final ShapeBorder? shape;
  final double scale;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) => PressScale(
    pressed: _down,
    scale: widget.scale,
    child: Material(
      color: widget.color,
      shape: widget.shape,
      borderRadius: widget.shape == null ? widget.borderRadius : null,
      clipBehavior: Clip.antiAlias,
      child: widget.onTap == null && widget.onLongPress == null
          ? widget.child
          : InkWell(
              onTap: widget.onTap,
              onLongPress: widget.onLongPress,
              onHighlightChanged: (v) => setState(() => _down = v),
              child: widget.child,
            ),
    ),
  );
}

/// What a [PlusMark] shows.
enum Mark { plus, minus, check }

/// The outlined circle with a plus. It turns into a minus while its row is
/// open, and into a check once a food is chosen. Draws only; the row or a
/// CircleButton around it answers the touch.
class PlusMark extends StatelessWidget {
  const PlusMark(this.mark, {super.key, this.size = 24});

  final Mark mark;
  final double size;

  @override
  Widget build(BuildContext context) {
    final on = mark == Mark.check;
    return AnimatedContainer(
      duration: Motion.of(context, Motion.quick),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: on ? Hue.carbon : Colors.transparent,
        border: const Border.fromBorderSide(hairline),
      ),
      child: AnimatedSwitcher(
        duration: Motion.of(context, Motion.quick),
        transitionBuilder: (child, a) => RotationTransition(
          turns: Tween(begin: 0.75, end: 1.0).animate(a),
          child: ScaleTransition(scale: a, child: child),
        ),
        child: Icon(
          switch (mark) {
            Mark.plus => AppIcons.add,
            Mark.minus => AppIcons.remove,
            Mark.check => AppIcons.check,
          },
          key: ValueKey(mark),
          size: size * 0.58,
          color: on ? Hue.white : Hue.obsidian,
        ),
      ),
    );
  }
}

/// A drawing from left to right, turned round where text runs the other way.
class Turned extends StatelessWidget {
  const Turned({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Transform.flip(
    flipX: Directionality.of(context) == TextDirection.rtl,
    child: child,
  );
}

/// The mark of the app: three overlapping dots.
class ConfettiDots extends StatelessWidget {
  const ConfettiDots({super.key, this.size = 14, this.place});

  final double size;

  /// From one dot to the next, in sizes.
  static const step = 0.65;

  /// How far a dot is from its place, while it moves.
  final Offset Function(int dot)? place;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      width: size * (1 + 2 * step),
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final (i, c) in [Hue.pink, Hue.yellow, Hue.blue].indexed)
            Positioned(
              left: i * size * step,
              child: Transform.translate(
                offset: place?.call(i) ?? Offset.zero,
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: const Border.fromBorderSide(hairline),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

/// Keeps scrolled content from showing behind the clock.
class ClockShade extends StatefulWidget {
  const ClockShade({required this.child, super.key});

  final Widget child;

  @override
  State<ClockShade> createState() => _ClockShadeState();
}

class _ClockShadeState extends State<ClockShade> {
  bool _on = false;

  @override
  Widget build(BuildContext context) =>
      NotificationListener<ScrollUpdateNotification>(
        onNotification: (n) {
          final on = n.metrics.pixels > Gap.x7;
          if (n.metrics.axis == Axis.vertical && on != _on) {
            setState(() => _on = on);
          }
          return false;
        },
        child: Stack(
          children: [
            widget.child,
            IgnorePointer(
              child: AnimatedOpacity(
                opacity: _on ? 1 : 0,
                duration: Motion.of(context, Motion.quick),
                child: Container(
                  height: MediaQuery.paddingOf(context).top,
                  color: Hue.paper,
                ),
              ),
            ),
          ],
        ),
      );
}

/// Quiet lines that breathe where text is about to appear.
class TextShimmer extends StatefulWidget {
  const TextShimmer({super.key, this.lines = 3, this.color = Hue.bone});

  final int lines;
  final Color color;

  @override
  State<TextShimmer> createState() => _TextShimmerState();
}

class _TextShimmerState extends State<TextShimmer>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
    value: 1,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context)
        ? _c.stop()
        : _c.repeat(min: 0.4, max: 1, reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _c,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Gap.x11,
      children: [
        for (var i = 0; i < widget.lines; i++)
          FractionallySizedBox(
            widthFactor: i == widget.lines - 1 ? 0.6 : 1,
            child: Container(
              height: 13,
              decoration: BoxDecoration(
                borderRadius: Radii.nav,
                color: widget.color,
              ),
            ),
          ),
      ],
    ),
  );
}

/// Fades and slides in once, [index] steps after the first one.
class Appear extends StatefulWidget {
  const Appear({required this.child, super.key, this.index = 0});

  final Widget child;
  final int index;

  @override
  State<Appear> createState() => _AppearState();
}

class _AppearState extends State<Appear> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: Motion.move + Duration(milliseconds: 50 * widget.index),
  );
  late final _in = CurvedAnimation(
    parent: _c,
    curve: Interval(
      50 * widget.index / _c.duration!.inMilliseconds,
      1,
      curve: Motion.curve,
    ),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
    } else if (_c.isDismissed) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _in.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _in,
    child: AnimatedBuilder(
      animation: _in,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, Gap.x13 * (1 - _in.value)),
        child: child,
      ),
      child: widget.child,
    ),
  );
}
