import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import 'draft.dart';

/// The ways to log a meal. Names are also route names.
enum LogWay { speak, photo, search, barcode }

class LogActions extends StatelessWidget {
  const LogActions({required this.onChoose, super.key});

  final void Function(LogWay) onChoose;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return IntrinsicHeight(
      child: Row(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (way, icon, label) in [
            (LogWay.speak, Icons.mic_none, l.logSpeak),
            (LogWay.photo, Icons.photo_camera_outlined, l.logPhoto),
            (LogWay.search, Icons.search, l.logSearch),
            (LogWay.barcode, Icons.qr_code_scanner, l.logBarcode),
          ])
            Expanded(
              child: Material(
                color: context.colors.surfaceContainerLowest,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: context.colors.outlineVariant),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onChoose(way),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 4,
                    ),
                    child: Column(
                      spacing: 6,
                      children: [
                        Icon(icon, color: context.colors.primary),
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          style: context.text.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> showLogActions(
  BuildContext context,
  WidgetRef ref,
  MealSlot slot,
) async {
  final way = await showModalBottomSheet<LogWay>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text(
              sheet.l.logTo(sheet.l.slot(slot)),
              style: sheet.text.titleLarge,
            ),
            LogActions(onChoose: (w) => Navigator.pop(sheet, w)),
          ],
        ),
      ),
    ),
  );
  if (way != null && context.mounted) await startLog(context, ref, slot, way);
}

/// Opens the screen for [way]. A picked food is saved at once, with undo.
Future<void> startLog(
  BuildContext context,
  WidgetRef ref,
  MealSlot slot,
  LogWay way,
) async {
  if (way == LogWay.speak || way == LogWay.photo) {
    await context.push('/${way.name}?slot=${slot.name}');
    return;
  }
  final item = await context.push<DraftItem>('/${way.name}');
  if (item == null || !context.mounted) return;
  final diary = ref.read(diaryProvider), l = context.l;
  final draft = MealDraft.empty(
    ref.read(selectedDayProvider),
    slot,
  ).copyWith(items: [item]);
  await diary.save(draft.toMeal());
  if (!context.mounted) return;
  showMessage(
    context,
    l.added(item.food!.title),
    action: SnackBarAction(
      label: l.undo,
      onPressed: () => diary.delete(draft.id),
    ),
  );
}
