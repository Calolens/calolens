import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import '../workout/workout_rows.dart';
import 'draft.dart';
import '../../widgets/fold.dart';
import '../food/portion_sheet.dart';
import '../pictures/food_sign.dart';

/// The ways to log a meal. Names are also route names.
enum LogWay { speak, photo, search, scan }

/// Foods from recent meals, with the amount used last time.
final recentFoodsProvider = FutureProvider.autoDispose<List<RecentFood>>(
  (ref) => ref.watch(foodsProvider).recent(),
);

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
  final l = context.l, now = ref.read(clockProvider)();
  final day = logDay(context, ref);
  final settings = ref.read(settingsProvider), opened = settings.logTip;
  final tip = slot == null && opened >= 4 && opened < 7;
  if (slot == null && opened >= 0 && opened < 7) {
    ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(logTip: opened + 1))
        .ignore();
  }
  var to = slot ?? MealSlot.at(now);
  final picked = await showAppSheet<Object>(
    context,
    title: switch (l.day(day)) {
      final d when d == l.today => l.whatDidYouEat,
      final d when d == l.yesterday => l.whatDidYouEatYesterday,
      _ => l.whatDidYouEatOn(l.dayInText(day)),
    },
    builder: (sheet) => StatefulBuilder(
      builder: (_, setState) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (tip) ...[
            SignedLine(AppIcons.info, l.logHoldTip, small: true),
            const SizedBox(height: Gap.x13),
          ],
          SlotPicker(value: to, onChanged: (s) => setState(() => to = s)),
          const SizedBox(height: Gap.x18),
          LogWays(onChoose: (w) => Navigator.pop(sheet, w)),
          _AddAgain(
            slot: day == ref.read(todayProvider) ? to : null,
            tip: tip,
            onPick: (r) => Navigator.pop(sheet, r),
          ),
          const SizedBox(height: Gap.x18),
          WorkoutWay(onChoose: (path) => Navigator.pop(sheet, path)),
        ],
      ),
    ),
  );
  if (picked == null || !context.mounted) return;
  if (picked is String) {
    toLogDay(context, ref);
    await context.push<void>(picked);
    return;
  }
  if (picked is LogWay) return logWay(context, ref, to, picked);
  if (picked is List<Meal>) return logSame(context, ref, picked);
  await logAgain(context, ref, to, picked as RecentFood);
}

/// The day that a meal goes to: the one shown in the Diary. The other pages do
/// not show a day, so from there it is today.
DateTime logDay(BuildContext context, WidgetRef ref) =>
    _inDiary(context) ? ref.read(selectedDayProvider) : ref.read(todayProvider);

bool _inDiary(BuildContext context) =>
    GoRouter.of(context).state.uri.path == '/';

/// The screens that follow log to the chosen day.
void toLogDay(BuildContext context, WidgetRef ref) {
  if (!_inDiary(context)) ref.read(selectedDayProvider.notifier).today();
}

/// Opens one of the ways to log.
Future<void> logWay(
  BuildContext context,
  WidgetRef ref,
  MealSlot slot,
  LogWay way,
) {
  toLogDay(context, ref);
  return startLog(context, ref, slot, way);
}

/// Logs a food with the amount of last time, with undo.
Future<void> logAgain(
  BuildContext context,
  WidgetRef ref,
  MealSlot slot,
  RecentFood r,
) {
  toLogDay(context, ref);
  return _saveNow(context, ref, slot, [
    DraftItem.pick(r.food, r.portion, Origin.search, fat: r.fat),
  ]);
}

/// Yesterday's meal again, for the same meal of today. One tap logs it.
class SameAgain extends ConsumerWidget {
  const SameAgain(this.meals, {required this.onTap, super.key, this.leading});

  final List<Meal> meals;
  final VoidCallback onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    return RowTile(
      leading: leading,
      icon: AppIcons.copy,
      title: l.sameAsYesterday,
      note: l.list([
        for (final m in meals)
          for (final e in m.entries) l.entry(e),
      ]),
      trailing: const PlusMark(Mark.plus),
      onTap: onTap,
    );
  }
}

/// Logs yesterday's [meals] to today with the same amounts, with undo. A photo
/// and a summary belong to the old meal and stay there.
Future<void> logSame(
  BuildContext context,
  WidgetRef ref,
  List<Meal> meals,
) async {
  final diary = ref.read(diaryProvider), db = ref.read(databaseProvider);
  final l = context.l;
  final now = ref.read(clockProvider)(), day = ref.read(todayProvider);
  toLogDay(context, ref);
  final ids = await db.transaction(() => diary.copyTo(day, meals, at: now));
  Feel.success();
  if (!context.mounted) return;
  final entries = [for (final m in meals) ...m.entries];
  showMessage(
    context,
    entries.length == 1
        ? l.added(l.entry(entries.single))
        : l.addedMany(entries.length),
    action: MessageAction(
      label: l.undo,
      onPressed: () => ids.forEach(diary.delete),
    ),
  );
}

/// The height of the phone between its system bars. A sheet cannot tell,
/// because it stands between them already.
double _roomOf(BuildContext context) {
  final view = View.of(context), bars = view.viewPadding;
  return MediaQuery.sizeOf(context).height -
      (bars.top + bars.bottom) / view.devicePixelRatio;
}

bool _round(BuildContext context) =>
    context.largeText || _roomOf(context) < 760;

/// The four ways with their signs and colours.
List<(LogWay, IconData, String, Color)> logWays(AppLocalizations l) => [
  (LogWay.speak, AppIcons.mic, l.logSpeak, Hue.yellow),
  (LogWay.photo, AppIcons.camera, l.logPhoto, Hue.pink),
  (LogWay.search, AppIcons.search, l.logSearch, Hue.blue),
  (LogWay.scan, AppIcons.barcode, l.logScan, Hue.bone),
];

/// The four ways: cards, and circles on a small phone, where cards would push
/// the foods below the edge.
class LogWays extends StatelessWidget {
  const LogWays({required this.onChoose, super.key});

  final void Function(LogWay) onChoose;

  @override
  Widget build(BuildContext context) {
    final l = context.l, large = context.largeText;
    final round = _round(context);
    final across = round && !large ? 4 : 2;
    final ways = [
      for (final (w, icon, label, color) in logWays(l))
        Expanded(
          child: WayButton(
            icon: icon,
            label: label,
            color: color,
            round: round,
            onTap: () => onChoose(w),
          ),
        ),
    ];
    return Column(
      spacing: round ? Gap.x13 : Gap.x9,
      children: [
        for (var i = 0; i < ways.length; i += across)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: round ? 0 : Gap.x9,
            children: ways.sublist(i, i + across),
          ),
      ],
    );
  }
}

/// One way to log a meal: a coloured card with a thin icon and a short name,
/// or a coloured circle with its name below.
class WayButton extends StatelessWidget {
  const WayButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    super.key,
    this.round = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool round;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: round
        ? Pressable(
            // Rounder corners would cut into the name.
            borderRadius: Radii.nav,
            onTap: onTap,
            child: Column(
              spacing: Gap.x7,
              children: [
                Container(
                  width: Gap.x55,
                  height: Gap.x55,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 26),
                ),
                DefaultTextStyle.merge(
                  textAlign: TextAlign.center,
                  child: WholeWords(
                    label,
                    style: context.text.bodySmall?.copyWith(
                      color: Hue.obsidian,
                    ),
                  ),
                ),
              ],
            ),
          )
        : Sticker(
            color: color,
            padding: const EdgeInsets.all(Gap.x18),
            onTap: onTap,
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Gap.x18,
                children: [
                  Icon(icon, size: 31),
                  Text(label, style: context.text.titleMedium),
                ],
              ),
            ),
          ),
  );
}

/// Breakfast, lunch, snack or dinner.
class SlotPicker extends StatelessWidget {
  const SlotPicker({required this.value, required this.onChanged, super.key});

  final MealSlot value;
  final void Function(MealSlot) onChanged;

  @override
  Widget build(BuildContext context) {
    return Segments<MealSlot>(
      options: [for (final s in MealSlot.values) (s, context.l.slot(s))],
      value: value,
      onChanged: onChanged,
    );
  }
}

/// What was eaten lately, with the amount of last time. One tap logs it.
class _AddAgain extends ConsumerWidget {
  const _AddAgain({
    required this.onPick,
    required this.tip,
    required this.slot,
  });

  /// The meal of today that is logged, null for another day.
  final MealSlot? slot;

  /// A line above takes the room of a food.
  final bool tip;

  /// Gets a [RecentFood], or the meals of yesterday.
  final void Function(Object) onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final same = slot == null
        ? const <Meal>[]
        : ref.watch(sameAgainProvider(slot!));
    final recent = ref.watch(recentFoodsProvider).value ?? const [];
    // As many as fit without scrolling, with the workout below them.
    final rows = switch (_roomOf(context) -
        (_round(context) ? 73 : 233) -
        (tip ? 60 : 0)) {
      > 740 => 4,
      > 660 => 3,
      > 560 => 2,
      _ => 1,
    };
    // The sheet grows when the foods arrive, in place of a jump.
    return Fold(
      child: recent.isEmpty && same.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(l.addAgain, top: Gap.x26),
                Fold(
                  child: same.isEmpty
                      ? null
                      : Padding(
                          padding: EdgeInsets.only(
                            bottom: rows > 1 ? Gap.x7 : 0,
                          ),
                          child: SameAgain(same, onTap: () => onPick(same)),
                        ),
                ),
                // It takes the place of one food.
                for (final (i, r)
                    in recent.take(rows - (same.isEmpty ? 0 : 1)).indexed)
                  Padding(
                    padding: EdgeInsets.only(top: i == 0 ? 0 : Gap.x7),
                    child: RowTile(
                      leading: context.wide
                          ? FoodSign(id: r.food.id, name: r.food.name)
                          : null,
                      title: l.food(r.food),
                      note: l.portion(
                        context.units,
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

/// Asks how much of [food] was eaten and logs it to today, with undo.
Future<void> logFood(BuildContext context, WidgetRef ref, Food food) async {
  final l = context.l, slot = MealSlot.at(ref.read(clockProvider)());
  final r = await showPortionSheet(
    context,
    food,
    action: l.addTo(l.slot(slot).toLowerCase()),
    saves: true,
  );
  if (r == null || !context.mounted) return;
  ref.read(selectedDayProvider.notifier).today();
  await _saveNow(context, ref, slot, [
    DraftItem.pick(food, r.$1, Origin.search, fat: r.$2),
  ]);
}

Future<void> _saveNow(
  BuildContext context,
  WidgetRef ref,
  MealSlot slot,
  List<DraftItem> items,
) async {
  final diary = ref.read(diaryProvider), l = context.l;
  final day = ref.read(selectedDayProvider);
  final draft = MealDraft.empty(day, slot).copyWith(items: items);
  await diary.save(draft.toMeal());
  Feel.success();
  if (!context.mounted) return;
  showMessage(
    context,
    switch (items) {
      [final i] => l.added(l.food(i.food!)),
      _ => l.addedMany(items.length),
    },
    action: MessageAction(
      label: l.undo,
      onPressed: () => diary.delete(draft.id),
    ),
  );
}
