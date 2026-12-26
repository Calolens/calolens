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
    super.key,
  });

  final List<String> items;
  final int index;
  final void Function(int) onSelect;
  final VoidCallback onAdd;

  static const height = 58.0;

  @override
  Widget build(BuildContext context) => ColoredBox(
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
                  Expanded(child: _tabs(context)),
                  Semantics(
                    label: context.l.addMeal,
                    button: true,
                    excludeSemantics: true,
                    onTap: onAdd,
                    child: FilledButton.icon(
                      style: limePill.copyWith(
                        padding: const WidgetStatePropertyAll(
                          EdgeInsets.symmetric(horizontal: Gap.x18),
                        ),
                      ),
                      onPressed: onAdd,
                      icon: const Icon(AppIcons.add),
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

  Widget _tabs(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final style = context.text.labelMedium!;
      final fit = sharedFit(
        context,
        items,
        style,
        box.maxWidth / items.length - Gap.x9,
      );
      return Container(
        height: height,
        decoration: const BoxDecoration(
          color: Hue.bone,
          borderRadius: Radii.nav,
        ),
        child: Row(
          children: [
            for (final (i, name) in items.indexed) ...[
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
                child: Semantics(
                  button: true,
                  selected: i == index,
                  child: InkWell(
                    borderRadius: Radii.nav,
                    onTap: () => onSelect(i),
                    child: AnimatedContainer(
                      duration: Motion.of(context, Motion.quick),
                      height: height,
                      padding: const EdgeInsets.symmetric(horizontal: Gap.x4),
                      decoration: BoxDecoration(
                        color: i == index
                            ? Hue.carbon
                            : const Color(0x00ECEFEC),
                        borderRadius: Radii.nav,
                      ),
                      alignment: Alignment.center,
                      child: AnimatedDefaultTextStyle(
                        duration: Motion.of(context, Motion.quick),
                        style: style.copyWith(
                          fontSize: style.fontSize! * fit,
                          color: i == index ? Hue.white : Hue.obsidian,
                        ),
                        child: Text(name, maxLines: 1, softWrap: false),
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
