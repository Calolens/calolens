import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/theme.dart';
import 'controls.dart';
import 'surfaces.dart';

/// A bone row that shows the chosen one of many. A tap opens them in a sheet.
class ChoiceRow<T> extends StatelessWidget {
  const ChoiceRow({
    required this.title,
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.icon,
  });

  final String title;
  final IconData? icon;
  final List<(T, String)> options;
  final T value;
  final void Function(T) onChanged;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: RowTile(
      icon: icon,
      title: title,
      note: options.firstWhere((o) => o.$1 == value).$2,
      trailing: const Icon(AppIcons.expand, size: 21),
      onTap: () async {
        final picked = await chooseOne(
          context,
          title: title,
          options: [for (final (v, name) in options) (v, name, null)],
          value: value,
        );
        if (picked != null && picked.$1 != value) onChanged(picked.$1);
      },
    ),
  );
}

/// A sheet with one row for each choice. It opens at the chosen one. Null when
/// it is closed without a choice.
Future<(T,)?> chooseOne<T>(
  BuildContext context, {
  required String title,
  required List<(T, String, IconData?)> options,
  required T value,
}) {
  final chosen = GlobalKey();
  // The sheet is there in the next frame. A long one may start above it.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (chosen.currentContext case final row?) {
      Scrollable.ensureVisible(row, alignment: 0.5);
    }
  });
  return showAppSheet<(T,)>(
    context,
    title: title,
    builder: (sheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (v, name, icon) in options)
          Semantics(
            key: v == value ? chosen : null,
            button: true,
            selected: v == value,
            inMutuallyExclusiveGroup: true,
            child: Pressable(
              borderRadius: Radii.card,
              color: v == value ? Hue.bone : Colors.transparent,
              onTap: () {
                Feel.select();
                Navigator.pop(sheet, (v,));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Gap.x18,
                  vertical: Gap.x13,
                ),
                child: Row(
                  spacing: Gap.x13,
                  children: [
                    if (icon != null) Icon(icon),
                    Expanded(child: Text(name, style: sheet.text.labelLarge)),
                    if (v == value) const Icon(AppIcons.check, size: 22),
                  ],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
