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

  Future<void> _open(BuildContext context) async {
    final chosen = GlobalKey();
    // The sheet is there in the next frame. A long one may start above it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chosen.currentContext case final row?) {
        Scrollable.ensureVisible(row, alignment: 0.5);
      }
    });
    final picked = await showAppSheet<(T,)>(
      context,
      title: title,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (v, name) in options)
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
                    spacing: Gap.x9,
                    children: [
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
    if (picked != null && picked.$1 != value) onChanged(picked.$1);
  }

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: RowTile(
      icon: icon,
      title: title,
      note: options.firstWhere((o) => o.$1 == value).$2,
      trailing: const Icon(AppIcons.expand, size: 21),
      onTap: () => _open(context),
    ),
  );
}
