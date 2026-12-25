import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'surfaces.dart';

/// The floating navigation bar, with the add button beside it.
class CapsuleNav extends StatelessWidget {
  const CapsuleNav({
    required this.items,
    required this.index,
    required this.onSelect,
    required this.onAdd,
    super.key,
  });

  /// Icon, icon when selected, and name.
  final List<(IconData, IconData, String)> items;
  final int index;
  final void Function(int) onSelect;
  final VoidCallback onAdd;

  static const height = 64.0;

  @override
  Widget build(BuildContext context) {
    final p = context.palette, c = context.colors, n = items.length;
    final shadow = [
      BoxShadow(color: p.shadow, blurRadius: 16, offset: const Offset(0, 2)),
    ];
    // The page fades out behind the bar, so that no text shows through the
    // phone's own navigation buttons.
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            c.surface.withValues(alpha: 0),
            c.surface.withValues(alpha: 0.96),
          ],
          stops: const [0, 0.7],
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 12),
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: Center(
            heightFactor: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  Flexible(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: shadow,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(32),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                          child: Container(
                            height: height,
                            constraints: const BoxConstraints(maxWidth: 288),
                            color: p.bar,
                            padding: const EdgeInsets.all(6),
                            child: Stack(
                              children: [
                                AnimatedAlign(
                                  duration: Motion.of(context, Motion.move),
                                  curve: Motion.curve,
                                  alignment: Alignment(
                                    -1 + 2 * index / (n - 1),
                                    0,
                                  ),
                                  child: FractionallySizedBox(
                                    widthFactor: 1 / n,
                                    heightFactor: 1,
                                    child: DecoratedBox(
                                      decoration: ShapeDecoration(
                                        color: p.track.withValues(alpha: 0.75),
                                        shape: const StadiumBorder(),
                                      ),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    for (final (i, (icon, on, name))
                                        in items.indexed)
                                      Expanded(
                                        child: Semantics(
                                          button: true,
                                          selected: i == index,
                                          child: Pressable(
                                            shape: const StadiumBorder(),
                                            onTap: () => onSelect(i),
                                            child: SizedBox(
                                              height: height - 12,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                spacing: 2,
                                                children: [
                                                  Icon(
                                                    i == index ? on : icon,
                                                    size: 22,
                                                    color: i == index
                                                        ? c.onSurface
                                                        : c.onSurfaceVariant,
                                                  ),
                                                  Text(
                                                    name,
                                                    maxLines: 1,
                                                    style: context
                                                        .text
                                                        .labelSmall
                                                        ?.copyWith(
                                                          color: i == index
                                                              ? c.onSurface
                                                              : c.onSurfaceVariant,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: shadow,
                    ),
                    child: Semantics(
                      button: true,
                      label: context.l.addMeal,
                      child: Pressable(
                        shape: const CircleBorder(),
                        color: c.primary,
                        scale: 0.92,
                        onTap: onAdd,
                        child: SizedBox.square(
                          dimension: height,
                          child: Icon(
                            Icons.add_rounded,
                            size: 30,
                            color: c.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Keeps every tab alive and fades the chosen one in.
class FadeTabs extends StatelessWidget {
  const FadeTabs({required this.index, required this.children, super.key});

  final int index;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      for (final (i, child) in children.indexed)
        Offstage(
          offstage: i != index,
          child: TickerMode(
            enabled: i == index,
            child: AnimatedOpacity(
              opacity: i == index ? 1 : 0,
              duration: i == index
                  ? Motion.of(context, Motion.quick)
                  : Duration.zero,
              curve: Curves.easeOut,
              child: child,
            ),
          ),
        ),
    ],
  );
}
