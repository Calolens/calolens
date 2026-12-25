import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/state.dart';
import '../core/text.dart';
import '../core/theme.dart';

/// Page padding that also keeps lines readable on tablets.
class PageBody extends StatelessWidget {
  const PageBody({required this.children, super.key, this.controller});

  final List<Widget> children;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: children,
      ),
    ),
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

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 24, 0, 8),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: context.text.titleMedium),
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
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: context.palette.ask,
      borderRadius: BorderRadius.circular(12),
    ),
    child: DefaultTextStyle.merge(
      style: TextStyle(color: context.palette.onAsk),
      child: IconTheme.merge(
        data: IconThemeData(color: context.palette.onAsk),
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
                  Text(name, style: context.text.labelMedium),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      text: '${fmtGrams(value)} g',
                      style: context.text.titleMedium,
                      children: [
                        if (target != null)
                          TextSpan(
                            text: ' / ${fmt(target)}',
                            style: context.text.bodySmall,
                          ),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  ExcludeSemantics(
                    // Without a goal there is nothing to fill, so the bar is
                    // only a colour key.
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: target == null || target <= 0
                          ? ColoredBox(
                              color: color,
                              child: const SizedBox(width: 20, height: 6),
                            )
                          : LinearProgressIndicator(
                              minHeight: 6,
                              value: (value / target).clamp(0, 1),
                              color: color,
                              backgroundColor: p.steel,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

void showMessage(BuildContext context, String text, {SnackBarAction? action}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(text), action: action, persist: false),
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
