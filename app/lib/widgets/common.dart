import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';

import '../core/motion.dart';
import '../core/state.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'controls.dart';
import 'surfaces.dart';

/// Page padding that also keeps lines readable on tablets.
class PageBody extends StatelessWidget {
  const PageBody({
    required this.children,
    super.key,
    this.controller,
    this.top = 8,
  });

  final List<Widget> children;
  final ScrollController? controller;
  final double top;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: ListView(
        controller: controller,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(
          Gap.page,
          top,
          Gap.page,
          Gap.x31 + MediaQuery.paddingOf(context).bottom,
        ),
        children: children,
      ),
    ),
  );
}

/// A screen above the tabs: a round back button, a title, and the main action
/// always in reach at the bottom, above the keyboard too.
class AppPage extends StatelessWidget {
  const AppPage({
    required this.title,
    super.key,
    this.children = const [],
    this.body,
    this.actions = const [],
    this.action,
    this.note,
  });

  final String title;
  final List<Widget> children;

  /// Used in place of [children] when the page scrolls by itself.
  final Widget? body;
  final List<Widget> actions;

  /// The main button.
  final Widget? action;

  /// A short line under the main button.
  final String? note;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      automaticallyImplyLeading: false,
      leadingWidth: Gap.page + 48,
      leading: Navigator.canPop(context)
          ? const Padding(
              padding: EdgeInsets.only(left: Gap.x13),
              child: Center(child: BackCircle()),
            )
          : null,
      title: Text(title),
      actions: [
        ...actions,
        const SizedBox(width: Gap.x13),
      ],
    ),
    body: action == null
        ? NavShade(child: body ?? PageBody(children: children))
        : body ?? PageBody(children: children),
    bottomNavigationBar: action == null
        ? null
        : BottomAction(note: note, child: action!),
  );
}

/// Ends a page above the phone's own navigation buttons.
class NavShade extends StatelessWidget {
  const NavShade({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      child,
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        height: MediaQuery.paddingOf(context).bottom,
        child: const IgnorePointer(child: ColoredBox(color: Hue.paper)),
      ),
    ],
  );
}

class BackCircle extends StatelessWidget {
  const BackCircle({super.key});

  @override
  Widget build(BuildContext context) => CircleButton(
    icon: AppIcons.back,
    label: MaterialLocalizations.of(context).backButtonTooltip,
    onTap: () => Navigator.maybePop(context),
  );
}

/// The place for the main button. It moves up with the keyboard.
class BottomAction extends StatelessWidget {
  const BottomAction({required this.child, super.key, this.note});

  final Widget child;
  final String? note;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: ColoredBox(
      color: Hue.paper,
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                Gap.page,
                Gap.x9,
                Gap.page,
                Gap.x13,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  child,
                  if (note != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        note!,
                        textAlign: TextAlign.center,
                        style: context.text.bodySmall,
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
}

/// Keeps the label's place while the button is busy.
class BusyLabel extends StatelessWidget {
  const BusyLabel(this.label, {required this.busy, super.key});

  final String label;
  final bool busy;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: 10,
    children: [
      if (busy)
        SizedBox.square(
          dimension: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: Hue.ash),
        ),
      Flexible(child: Text(label, textAlign: TextAlign.center)),
    ],
  );
}

/// Shows its child only while numbers are visible.
class WithNumbers extends ConsumerWidget {
  const WithNumbers({required this.child, super.key, this.instead});

  final Widget child;
  final Widget? instead;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(settingsProvider.select((s) => s.hideNumbers))
      ? instead ?? const SizedBox.shrink()
      : child;
}

/// A number that counts to its new value. Screen readers get the end value.
class CountTo extends StatelessWidget {
  const CountTo(this.value, {required this.format, super.key, this.style});

  final double value;
  final String Function(double) format;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Semantics(
    label: format(value),
    excludeSemantics: true,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: Motion.of(context, Motion.count),
      curve: Motion.curve,
      builder: (_, v, _) => Text(
        format(v),
        maxLines: 1,
        style: (style ?? context.text.titleMedium)?.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ),
  );
}

/// The small text above a display number or headline. It says what the big
/// thing means.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.align = TextAlign.center});

  final String text;
  final TextAlign align;

  @override
  Widget build(BuildContext context) =>
      Text(text, textAlign: align, style: context.text.titleMedium);
}

/// The one giant thing on a page. It fills the width of the phone, up to
/// 153 px, and never breaks a line. For a counting number pass [value].
class Display extends StatelessWidget {
  const Display(this.text, {super.key, this.alignment = Alignment.center})
    : value = null,
      format = null;

  const Display.number(
    double this.value, {
    required String Function(double) this.format,
    super.key,
    this.alignment = Alignment.center,
  }) : text = '';

  final String text;
  final double? value;
  final String Function(double)? format;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: alignment,
        child: value == null
            ? Text(text, maxLines: 1, style: context.text.displayLarge)
            : CountTo(
                value!,
                format: format!,
                style: context.text.displayLarge,
              ),
      ),
    ),
  );
}

/// The name of a tab, at the top of its page.
class LargeTitle extends StatelessWidget {
  const LargeTitle(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(0, Gap.x18, 0, Gap.x18),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: context.text.displaySmall),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// The name of a group of rows or cards.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.action, this.top = Gap.x42});

  final String title;
  final Widget? action;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(0, top, 0, Gap.x13),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: context.text.headlineSmall),
          ),
        ),
        ?action,
      ],
    ),
  );
}

/// Something the app says in between: a question to answer (yellow), a
/// problem (pink) or something good to know (blue).
class AskBox extends StatelessWidget {
  const AskBox({required this.child, super.key, this.color = Hue.ask});

  /// A problem, with a sign in front so that colour is not the only hint.
  AskBox.problem(String text, {super.key})
    : color = Hue.problem,
      child = _Signed(AppIcons.warning, text);

  AskBox.info(String text, {super.key})
    : color = Hue.info,
      child = _Signed(AppIcons.info, text);

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Sticker(
      color: color,
      padding: const EdgeInsets.all(Gap.x18),
      child: DefaultTextStyle.merge(
        style: context.text.bodyMedium,
        child: child,
      ),
    ),
  );
}

class _Signed extends StatelessWidget {
  const _Signed(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: Gap.x11,
    children: [
      Icon(icon, size: 21),
      Expanded(child: Text(text)),
    ],
  );
}

/// Protein, carbs and fat as three glasses that fill towards the goal. Without
/// a goal they show how the energy is shared between the three.
class MacroRow extends StatelessWidget {
  const MacroRow(this.n, {super.key, this.goal});

  final Nutrients n;

  /// Protein, carbs and fat targets in grams.
  final (double, double, double)? goal;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final energy = n.protein * 4 + n.carbs * 4 + n.fat * 9;
    // The three stay equally tall, whatever their numbers.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x9,
        children: [
          for (final (name, value, target, perGram, color) in [
            (l.protein, n.protein, goal?.$1, 4, Hue.protein),
            (l.carbs, n.carbs, goal?.$2, 4, Hue.carbs),
            (l.fatName, n.fat, goal?.$3, 9, Hue.fat),
          ])
            Expanded(
              child: LevelSticker(
                name: name,
                value: value,
                goal: target,
                level: target != null && target > 0
                    ? value / target
                    : energy <= 0
                    ? 0
                    : value * perGram / energy,
                color: color,
              ),
            ),
        ],
      ),
    );
  }
}

/// A card that fills from the bottom, like a glass.
class LevelSticker extends StatelessWidget {
  const LevelSticker({
    required this.name,
    required this.value,
    required this.level,
    required this.color,
    super.key,
    this.goal,
  });

  final String name;

  /// Grams.
  final double value;
  final double? goal;

  /// How full, from 0 to 1. More than 1 is full.
  final double level;
  final Color color;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      constraints: const BoxConstraints(minHeight: 105),
      foregroundDecoration: const BoxDecoration(
        borderRadius: Radii.card,
        border: Border.fromBorderSide(hairline),
      ),
      decoration: const BoxDecoration(
        color: Hue.white,
        borderRadius: Radii.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: level.clamp(0, 1).toDouble()),
              duration: Motion.of(context, Motion.count),
              curve: Motion.curve,
              builder: (_, v, _) => FractionallySizedBox(
                alignment: Alignment.bottomCenter,
                heightFactor: v,
                child: ColoredBox(color: color),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Gap.x13),
            child: SizedBox(
              width: double.infinity,
              // Three share the width, so their text grows only a little.
              child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(name, style: context.text.labelMedium),
                    ),
                    const SizedBox(height: Gap.x18),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: CountTo(
                        value,
                        format: (v) => '${fmtGrams(v)} g',
                        style: context.text.headlineSmall,
                      ),
                    ),
                    if (goal != null)
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l.ofGrams(fmt(goal!)),
                          style: context.text.bodySmall?.copyWith(
                            color: Hue.obsidian,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// A thick outlined track that fills to [value]. Black, so that green stays
/// free for the one action.
class Bar extends StatelessWidget {
  const Bar({
    required this.value,
    super.key,
    this.color = Hue.carbon,
    this.height = 18,
  });

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    clipBehavior: Clip.antiAlias,
    decoration: const BoxDecoration(
      color: Hue.white,
      borderRadius: Radii.button,
    ),
    foregroundDecoration: const BoxDecoration(
      borderRadius: Radii.button,
      border: Border.fromBorderSide(hairline),
    ),
    alignment: Alignment.centerLeft,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value.clamp(0, 1).toDouble()),
      duration: Motion.of(context, Motion.count),
      curve: Motion.curve,
      builder: (_, v, _) => FractionallySizedBox(
        widthFactor: v,
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(color: color, borderRadius: Radii.button),
        ),
      ),
    ),
  );
}

void showMessage(BuildContext context, String text, {SnackBarAction? action}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text),
        action: action,
        persist: false,
        // Longer when there is something to decide.
        duration: Duration(seconds: action == null ? 4 : 7),
      ),
    );
}

Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(c.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;
