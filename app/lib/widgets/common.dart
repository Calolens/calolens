import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/state.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'controls.dart';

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
          16,
          top,
          16,
          32 + MediaQuery.paddingOf(context).bottom,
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
      leadingWidth: 64,
      leading: Navigator.canPop(context)
          ? const Center(child: BackCircle())
          : null,
      title: Text(title),
      actions: [...actions, const SizedBox(width: 8)],
    ),
    body: action == null
        ? NavShade(child: body ?? PageBody(children: children))
        : body ?? PageBody(children: children),
    bottomNavigationBar: action == null
        ? null
        : BottomAction(note: note, child: action!),
  );
}

/// Fades a page out behind the phone's own navigation buttons.
class NavShade extends StatelessWidget {
  const NavShade({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.paddingOf(context).bottom;
    final c = context.colors.surface;
    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        if (height > 0)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: height + 16,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [c.withValues(alpha: 0), c.withValues(alpha: 0.96)],
                    stops: const [0, 0.5],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class BackCircle extends StatelessWidget {
  const BackCircle({super.key});

  @override
  Widget build(BuildContext context) => CircleButton(
    icon: Icons.arrow_back_rounded,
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
      color: context.colors.surface,
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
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
          dimension: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: context.colors.onSurfaceVariant,
          ),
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

/// The name of a tab, at the top of its page.
class LargeTitle extends StatelessWidget {
  const LargeTitle(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 12, 0, 16),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: context.text.headlineLarge),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 28, 0, 12),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: context.text.titleLarge),
          ),
        ),
        ?action,
      ],
    ),
  );
}

/// Something the app wants the user to notice or check.
class AskBox extends StatelessWidget {
  const AskBox({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Theme(
    data: buildTheme(Theme.of(context).brightness, onCard: true),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.palette.ask,
        borderRadius: Radii.field,
      ),
      child: DefaultTextStyle.merge(
        style: context.text.bodyMedium?.copyWith(color: context.palette.onAsk),
        child: child,
      ),
    ),
  );
}

/// Protein, carbs and fat, against the goal when there is one.
class MacroRow extends StatelessWidget {
  const MacroRow(this.n, {super.key, this.goal});

  final Nutrients n;

  /// Protein, carbs and fat targets in grams.
  final (double, double, double)? goal;

  @override
  Widget build(BuildContext context) {
    final p = context.palette, l = context.l;
    return Row(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (name, value, target, color) in [
          (l.protein, n.protein, goal?.$1, p.protein),
          (l.carbs, n.carbs, goal?.$2, p.carbs),
          (l.fatName, n.fat, goal?.$3, p.fat),
        ])
          Expanded(
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The colour is a key next to the name, never on its own.
                  Row(
                    spacing: 6,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.labelMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        CountTo(value, format: (v) => '${fmtGrams(v)} g'),
                        if (target != null)
                          Text(
                            ' / ${fmt(target)}',
                            style: context.text.bodySmall,
                          ),
                      ],
                    ),
                  ),
                  if (target != null && target > 0) ...[
                    const SizedBox(height: 8),
                    ExcludeSemantics(
                      child: Bar(value: value / target, color: color),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// A thin bar that fills to [value].
class Bar extends StatelessWidget {
  const Bar({required this.value, required this.color, super.key});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: value.clamp(0, 1).toDouble()),
    duration: Motion.of(context, Motion.count),
    curve: Motion.curve,
    builder: (_, v, _) => LinearProgressIndicator(
      minHeight: 6,
      value: v,
      color: color,
      backgroundColor: context.palette.track,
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
          TextButton(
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
