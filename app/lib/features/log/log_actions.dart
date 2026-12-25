import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import 'draft.dart';

/// The ways to log a meal. Names are also route names.
enum LogWay { speak, photo, search, barcode }

/// Foods from recent meals, with the amount used last time.
final recentFoodsProvider = FutureProvider.autoDispose<List<RecentFood>>(
  (ref) => ref.watch(foodsProvider).recent(),
);

class LogActions extends StatelessWidget {
  const LogActions({required this.onChoose, super.key});

  final void Function(LogWay) onChoose;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final large = MediaQuery.textScalerOf(context).scale(1) > 1.15;
    return Row(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (way, icon, label) in [
          (LogWay.speak, Icons.mic_none_rounded, l.logSpeak),
          (LogWay.photo, Icons.photo_camera_outlined, l.logPhoto),
          (LogWay.search, Icons.search_rounded, l.logSearch),
          (LogWay.barcode, Icons.qr_code_scanner_rounded, l.logBarcode),
        ])
          Expanded(
            child: MergeSemantics(
              child: Semantics(
                button: true,
                child: Pressable(
                  borderRadius: Radii.field,
                  onTap: () => onChoose(way),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      spacing: 8,
                      children: [
                        IconDisc(icon, size: 56),
                        // Large text goes on two lines, so the four names keep
                        // one size.
                        if (large)
                          MediaQuery.withClampedTextScaling(
                            maxScaleFactor: 1.5,
                            child: Text(
                              label,
                              textAlign: TextAlign.center,
                              style: context.text.labelMedium,
                            ),
                          )
                        else
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(label, style: context.text.labelMedium),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Every way to add to a meal: speak, photo, search, scan, or one tap on a
/// food eaten before.
Future<void> showLogActions(
  BuildContext context,
  WidgetRef ref, [
  MealSlot? slot,
]) async {
  var to = slot ?? MealSlot.at(DateTime.now());
  final picked = await showModalBottomSheet<Object>(
    context: context,
    // Above the floating navigation bar.
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setState) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  sheet.l.logTo(sheet.l.slot(to)),
                  style: sheet.text.headlineSmall,
                ),
              ),
              const SizedBox(height: 16),
              SlotPicker(value: to, onChanged: (s) => setState(() => to = s)),
              const SizedBox(height: 20),
              LogActions(onChoose: (w) => Navigator.pop(sheet, w)),
              _AddAgain(onPick: (r) => Navigator.pop(sheet, r)),
            ],
          ),
        ),
      ),
    ),
  );
  if (picked == null || !context.mounted) return;
  if (picked is LogWay) return startLog(context, ref, to, picked);
  final r = picked as RecentFood;
  await _saveNow(context, ref, to, [
    DraftItem.pick(r.food, r.portion, Origin.search, fat: r.fat),
  ]);
}

/// Breakfast, lunch, snack or dinner.
class SlotPicker extends StatelessWidget {
  const SlotPicker({required this.value, required this.onChanged, super.key});

  final MealSlot value;
  final void Function(MealSlot) onChanged;

  @override
  Widget build(BuildContext context) => Segments<MealSlot>(
    options: [for (final s in MealSlot.values) (s, context.l.slot(s))],
    value: value,
    onChanged: onChanged,
  );
}

class _AddAgain extends ConsumerWidget {
  const _AddAgain({required this.onPick});

  final void Function(RecentFood) onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final recent = ref.watch(recentFoodsProvider).value ?? const [];
    if (recent.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l.addAgain),
        for (final r in recent.take(4))
          Semantics(
            button: true,
            child: Pressable(
              borderRadius: Radii.field,
              scale: 0.985,
              onTap: () => onPick(r),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 2,
                        children: [
                          Text(r.food.title, style: context.text.labelLarge),
                          Text(
                            l.portion(
                              r.portion.quantity,
                              r.portion.unit,
                              r.portion.grams,
                            ),
                            style: context.text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const IconDisc(Icons.add_rounded, size: 38),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Opens the screen for [way]. Picked foods are saved at once, with undo.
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
  final items = await context.push<List<DraftItem>>(
    '/${way.name}?slot=${slot.name}',
  );
  if (items == null || items.isEmpty || !context.mounted) return;
  await _saveNow(context, ref, slot, items);
}

Future<void> _saveNow(
  BuildContext context,
  WidgetRef ref,
  MealSlot slot,
  List<DraftItem> items,
) async {
  final diary = ref.read(diaryProvider), l = context.l;
  final draft = MealDraft.empty(
    ref.read(selectedDayProvider),
    slot,
  ).copyWith(items: items);
  await diary.save(draft.toMeal());
  Feel.success();
  if (!context.mounted) return;
  showMessage(
    context,
    items.length == 1
        ? l.added(items.single.food!.title)
        : l.addedMany(items.length),
    action: SnackBarAction(
      label: l.undo,
      onPressed: () => diary.delete(draft.id),
    ),
  );
}
