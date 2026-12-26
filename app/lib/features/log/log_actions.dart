import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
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

extension DayInText on AppLocalizations {
  /// "yesterday" or "Tue 22 Dec", inside a sentence.
  String dayInText(DateTime d) =>
      day(d) == yesterday ? yesterday.toLowerCase() : day(d);
}

/// Every way to add to a meal: speak, photo, search, scan, or one tap on a
/// food eaten before.
///
/// From the Diary it goes to the day shown there. The other pages do not show
/// a day, so from there it goes to today.
Future<void> showLogActions(
  BuildContext context,
  WidgetRef ref, [
  MealSlot? slot,
]) async {
  final l = context.l, now = DateTime.now();
  final fromDiary = GoRouter.of(context).state.uri.path == '/';
  final day = fromDiary ? ref.read(selectedDayProvider) : now;
  var to = slot ?? MealSlot.at(now);
  final picked = await showAppSheet<Object>(
    context,
    title: switch (l.day(day)) {
      final d when d == l.today => l.whatDidYouEat,
      final d when d == l.yesterday => l.whatDidYouEatYesterday,
      final d => l.whatDidYouEatOn(d),
    },
    builder: (sheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StatefulBuilder(
          builder: (_, setState) =>
              SlotPicker(value: to, onChanged: (s) => setState(() => to = s)),
        ),
        const SizedBox(height: Gap.x18),
        _Ways(onChoose: (w) => Navigator.pop(sheet, w)),
        _AddAgain(onPick: (r) => Navigator.pop(sheet, r)),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  // The screens that follow log to the chosen day.
  if (!fromDiary) ref.read(selectedDayProvider.notifier).set(now);
  if (picked is LogWay) return startLog(context, ref, to, picked);
  final r = picked as RecentFood;
  await _saveNow(context, ref, to, [
    DraftItem.pick(r.food, r.portion, Origin.search, fat: r.fat),
  ]);
}

/// The four ways, two by two. With large text they are four wide rows.
class _Ways extends StatelessWidget {
  const _Ways({required this.onChoose});

  final void Function(LogWay) onChoose;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    Widget way(LogWay w, IconData icon, String label, Color color) => WayButton(
      icon: icon,
      label: label,
      color: color,
      onTap: () => onChoose(w),
    );
    final speak = way(LogWay.speak, AppIcons.mic, l.logSpeak, Hue.yellow);
    final photo = way(LogWay.photo, AppIcons.camera, l.logPhoto, Hue.pink);
    final search = way(LogWay.search, AppIcons.search, l.logSearch, Hue.blue);
    final code = way(LogWay.barcode, AppIcons.barcode, l.logBarcode, Hue.bone);
    if (context.largeText) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x7,
        children: [speak, photo, search, code],
      );
    }
    return Column(
      spacing: Gap.x9,
      children: [
        for (final (a, b) in [(speak, photo), (search, code)])
          Row(
            spacing: Gap.x9,
            children: [
              Expanded(child: a),
              Expanded(child: b),
            ],
          ),
      ],
    );
  }
}

/// One way to log a meal: a coloured card with a thin icon and a short name.
class WayButton extends StatelessWidget {
  const WayButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final sign = Icon(icon, size: 31);
    final name = Text(label, style: context.text.titleMedium);
    return Semantics(
      button: true,
      child: Sticker(
        color: color,
        padding: const EdgeInsets.all(Gap.x18),
        onTap: onTap,
        child: context.largeText
            ? Row(
                spacing: Gap.x13,
                children: [
                  sign,
                  Expanded(child: name),
                ],
              )
            : SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Gap.x18,
                  children: [
                    sign,
                    // One line, also in the half of a narrow phone.
                    FittedBox(fit: BoxFit.scaleDown, child: name),
                  ],
                ),
              ),
      ),
    );
  }
}

/// Breakfast, lunch, snack or dinner. Two by two when the names need room.
class SlotPicker extends StatelessWidget {
  const SlotPicker({required this.value, required this.onChanged, super.key});

  final MealSlot value;
  final void Function(MealSlot) onChanged;

  @override
  Widget build(BuildContext context) {
    Widget row(List<MealSlot> slots) => Segments<MealSlot>(
      options: [for (final s in slots) (s, context.l.slot(s))],
      value: value,
      onChanged: onChanged,
    );
    if (!context.largeText) return row(MealSlot.values);
    return Column(
      spacing: Gap.x4,
      children: [
        row(MealSlot.values.sublist(0, 2)),
        row(MealSlot.values.sublist(2)),
      ],
    );
  }
}

/// What was eaten lately, with the amount of last time. One tap logs it.
class _AddAgain extends ConsumerWidget {
  const _AddAgain({required this.onPick});

  final void Function(RecentFood) onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final recent = ref.watch(recentFoodsProvider).value ?? const [];
    // As many as fit without scrolling.
    final rows = MediaQuery.sizeOf(context).height > 820 ? 4 : 3;
    // The sheet grows when the foods arrive, in place of a jump.
    return AnimatedSize(
      duration: Motion.of(context, Motion.quick),
      curve: Motion.curve,
      alignment: Alignment.topCenter,
      child: recent.isEmpty
          ? const SizedBox(width: double.infinity)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(l.addAgain, top: Gap.x26),
                for (final (i, r) in recent.take(rows).indexed)
                  Padding(
                    padding: EdgeInsets.only(top: i == 0 ? 0 : Gap.x7),
                    child: RowTile(
                      title: r.food.title,
                      note: l.portion(
                        r.portion.quantity,
                        r.portion.unit,
                        r.portion.grams,
                      ),
                      trailing: const PlusMark(Mark.plus),
                      onTap: () => onPick(r),
                    ),
                  ),
              ],
            ),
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
    '/${way.name}?slot=${slot.name}&logs=1',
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
  final day = ref.read(selectedDayProvider), isToday = l.day(day) == l.today;
  final draft = MealDraft.empty(day, slot).copyWith(items: items);
  await diary.save(draft.toMeal());
  Feel.success();
  if (!context.mounted) return;
  showMessage(
    context,
    switch (items) {
      [final i] when isToday => l.added(i.food!.title),
      [final i] => l.addedToDay(i.food!.title, l.dayInText(day)),
      _ when isToday => l.addedMany(items.length),
      _ => l.addedManyToDay(items.length, l.dayInText(day)),
    },
    action: SnackBarAction(
      label: l.undo,
      onPressed: () => diary.delete(draft.id),
    ),
  );
}
