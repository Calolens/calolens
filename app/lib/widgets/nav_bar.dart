import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'whole_words.dart';

/// The three tabs in a bone bar with thin dividers, and the green pill that
/// logs a meal beside it.
class NavBar extends StatelessWidget {
  const NavBar({
    required this.items,
    required this.index,
    required this.onSelect,
    required this.onAdd,
    required this.around,
    super.key,
  });

  final List<(IconData, String)> items;
  final int index;
  final void Function(int) onSelect;
  final VoidCallback onAdd;

  /// Wraps the green pill, for what happens when it is held, and says what it
  /// is to a screen reader.
  final Widget Function(Widget pill) around;

  static const height = 58.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => _bar(
      context,
      large: context.largeText,
      plus: !context.largeText && _roomForPlus(context, box.maxWidth),
    ),
  );

  /// Whether the names of the tabs stay readable beside a button with a sign.
  /// The words are long in some languages.
  bool _roomForPlus(BuildContext context, double width) {
    double wide(String s, TextStyle style) => textSize(context, s, style).width;
    final button =
        wide(context.l.log, context.text.titleMedium!) + 2 * Gap.x18 + 32;
    final free =
        math.min(width, 480) - 2 * Gap.page - Gap.x9 - button - items.length;
    final names = [
      for (final (_, n) in items) wide(n, context.text.labelMedium!),
    ].reduce((a, b) => a + b);
    return (free - items.length * 2 * Gap.x7) / names > 0.85;
  }

  Widget _bar(
    BuildContext context, {
    required bool large,
    required bool plus,
  }) => ColoredBox(
    color: Hue.paper,
    child: SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: Gap.x13),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.2,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(Gap.page, Gap.x9, Gap.page, 0),
              child: Row(
                spacing: Gap.x9,
                children: [
                  Expanded(child: _tabs(context, signs: !large)),
                  around(
                    FilledButton.icon(
                      style: limePill(context).copyWith(
                        padding: const WidgetStatePropertyAll(
                          EdgeInsets.symmetric(horizontal: Gap.x18),
                        ),
                      ),
                      onPressed: onAdd,
                      // Large and long words need the room of the sign.
                      icon: plus ? const Icon(AppIcons.add) : null,
                      label: Text(context.l.log),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _tabs(BuildContext context, {required bool signs}) => LayoutBuilder(
    builder: (context, box) {
      final style = context.text.labelMedium!;
      // Each tab is as wide as its name needs, with the same room around it.
      final names = [
        for (final (_, n) in items) textSize(context, n, style).width,
      ];
      final all = names.reduce((a, b) => a + b), n = items.length;
      final free = box.maxWidth - n;
      final fit = math.min(1.0, (free - n * 2 * Gap.x7) / all);
      final room = (free - all * fit) / n;
      return Container(
        height: height,
        decoration: const BoxDecoration(
          color: Hue.bone,
          borderRadius: Radii.nav,
        ),
        child: Row(
          children: [
            for (final (i, (icon, name)) in items.indexed) ...[
              if (i > 0)
                AnimatedOpacity(
                  // The chosen cell is black and needs no line beside it.
                  opacity: i == index || i == index + 1 ? 0 : 1,
                  duration: Motion.of(context, Motion.quick),
                  child: const SizedBox(
                    width: 1,
                    height: 18,
                    child: ColoredBox(color: Hue.carbon),
                  ),
                ),
              Expanded(
                flex: ((names[i] * fit + room) * 100).round(),
                child: Semantics(
                  button: true,
                  selected: i == index,
                  child: InkWell(
                    borderRadius: Radii.nav,
                    onTap: () => onSelect(i),
                    child: AnimatedContainer(
                      duration: Motion.of(context, Motion.quick),
                      height: height,
                      decoration: BoxDecoration(
                        color: i == index
                            ? Hue.carbon
                            : Hue.bone.withValues(alpha: 0),
                        borderRadius: Radii.nav,
                      ),
                      alignment: Alignment.center,
                      child: AnimatedDefaultTextStyle(
                        duration: Motion.of(context, Motion.quick),
                        style: style.copyWith(
                          fontSize: style.fontSize! * fit,
                          color: i == index ? Hue.white : Hue.obsidian,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (signs)
                              Icon(
                                icon,
                                size: 21,
                                color: i == index ? Hue.white : Hue.obsidian,
                              ),
                            Text(name, maxLines: 1, softWrap: false),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    },
  );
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
