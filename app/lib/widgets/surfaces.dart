import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/theme.dart';

/// A card: one flat colour, round corners, no border and no shadow. Controls
/// inside it turn white, so they still stand out.
class CloudCard extends StatelessWidget {
  const CloudCard({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Theme(
    data: buildTheme(Theme.of(context).brightness, onCard: true),
    child: Builder(
      builder: (context) => Pressable(
        onTap: onTap,
        borderRadius: Radii.card,
        color: context.palette.card,
        scale: 0.985,
        child: Padding(padding: padding, child: child),
      ),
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

/// A small icon on a round background, in front of a row or a title.
class IconDisc extends StatelessWidget {
  const IconDisc(this.icon, {super.key, this.size = 40, this.color, this.ink});

  final IconData icon;
  final double size;
  final Color? color;
  final Color? ink;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color ?? context.palette.control,
      shape: BoxShape.circle,
    ),
    child: Icon(icon, size: size * 0.5, color: ink ?? context.colors.onSurface),
  );
}

/// The morning sky behind the top of the diary and the welcome screen.
class Sky extends StatelessWidget {
  const Sky({super.key, this.height = 460});

  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    width: double.infinity,
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            context.palette.skyTop,
            context.palette.skyBottom,
            context.colors.surface,
          ],
          stops: const [0, 0.72, 1],
        ),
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
          final on = n.metrics.pixels > 8;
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
                opacity: _on ? 0.94 : 0,
                duration: Motion.of(context, Motion.quick),
                child: Container(
                  height: MediaQuery.paddingOf(context).top,
                  color: context.colors.surface,
                ),
              ),
            ),
          ],
        ),
      );
}

/// Grey lines that shimmer where text is about to appear.
class TextShimmer extends StatefulWidget {
  const TextShimmer({super.key, this.lines = 3});

  final int lines;

  @override
  State<TextShimmer> createState() => _TextShimmerState();
}

class _TextShimmerState extends State<TextShimmer>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context) ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = context.palette.track, light = context.palette.control;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          for (var i = 0; i < widget.lines; i++)
            FractionallySizedBox(
              widthFactor: i == widget.lines - 1 ? 0.6 : 1,
              child: Container(
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  gradient: LinearGradient(
                    begin: Alignment(-3 + 4 * _c.value, 0),
                    end: Alignment(-1 + 4 * _c.value, 0),
                    colors: [base, light, base],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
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
        offset: Offset(0, 14 * (1 - _in.value)),
        child: child,
      ),
      child: widget.child,
    ),
  );
}
