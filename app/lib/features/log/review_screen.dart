import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../core/signs.dart';
import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/choice_row.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/swipe_away.dart';
import '../../widgets/whole_words.dart';
import '../food/portion_sheet.dart';
import '../food/search_screen.dart';
import '../pictures/food_sign.dart';
import 'draft.dart';
import 'review_questions.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/grow.dart';

/// Check a new meal before saving it, or edit a saved one. The number comes
/// first, then one question at a time, then every food in a calm row.
class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen(this.draft, {super.key, this.stored = false});

  final MealDraft draft;

  /// The draft is what the diary holds, so leaving loses nothing.
  final bool stored;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  late MealDraft _draft = widget.draft;

  /// Saving, saved or deleted: leaving now loses nothing.
  bool _settled = false;

  /// A new meal as it was before its last food was removed.
  late MealDraft _full = widget.draft;

  /// The meal is not what the diary holds. A food that was removed and brought
  /// back is the same one.
  bool get _changed =>
      !widget.stored ||
      _draft.slot != widget.draft.slot ||
      !listEquals(_draft.items, widget.draft.items);

  final _deck = GlobalKey<NudgeState>(), _reason = GlobalKey<NudgeState>();

  void _update(MealDraft d) => setState(() {
    _draft = d;
    if (d.items.isNotEmpty) _full = d;
  });

  void _items(List<DraftItem> items) => _update(_draft.copyWith(items: items));

  void _replace(DraftItem item) =>
      _items([for (final i in _draft.items) i.key == item.key ? item : i]);

  void _remove(DraftItem item) {
    final at = _draft.items.indexWhere((i) => i.key == item.key);
    if (at < 0) return;
    _items([..._draft.items]..removeAt(at));
    Feel.gone();
    showMessage(
      context,
      context.l.removed(
        item.food == null ? item.heard : context.l.food(item.food!),
      ),
      action: MessageAction(
        label: context.l.undo,
        onPressed: () {
          if (!mounted || _settled) return;
          final items = [..._draft.items];
          _items(items..insert(math.min(at, items.length), item));
        },
      ),
    );
  }

  Future<void> _add() async {
    void use(List<DraftItem> items) {
      if (mounted) _items([..._draft.items, ...items]);
    }

    final items = await context.push<List<DraftItem>>(
      '/search?slot=${_draft.slot.name}',
      extra: SearchSeed(onLate: use),
    );
    if (items != null && items.isNotEmpty) use(items);
  }

  Future<void> _changeFood(DraftItem item) async {
    final f = await context.push<Food>(searchFor(item));
    if (f != null && mounted) _replace(item.withFood(f));
  }

  /// Everything about one food. Done means that all of it is right.
  Future<void> _open(DraftItem item) async {
    var change = false;
    final r = await showPortionSheet(
      context,
      item.food!,
      initial: item.portion,
      fat: item.fat,
      action: context.l.done,
      onChangeFood: () => change = true,
      onRemove: () => _remove(item),
    );
    if (!mounted) return;
    var next = item;
    if (r != null) {
      if (r.$1 != item.portion) next = next.withPortion(r.$1);
      if (r.$2 != null && r.$2 != item.fat) next = next.withFat(r.$2!);
    }
    if (change) {
      if (next != item) _replace(next);
      return _changeFood(next);
    }
    if (r == null) return;
    if (next != item || item.doubts.isNotEmpty) _replace(next.confirmed());
  }

  /// Why the meal cannot be saved yet, or null.
  String? _blocked() {
    final l = context.l;
    if (_draft.items.isEmpty) {
      return _draft.isNew ? l.noFoodsLeft : l.savedMealEmpty;
    }
    final open = _draft.items.where((i) => i.food == null).firstOrNull;
    return open == null ? null : l.chooseFirst(open.heard);
  }

  Future<void> _save() async {
    if (_settled) return;
    final l = context.l, blocked = _blocked();
    if (blocked != null) {
      Feel.stop();
      SemanticsService.sendAnnouncement(
        View.of(context),
        blocked,
        Directionality.of(context),
      ).ignore();
      if (_draft.items.isEmpty) return _reason.currentState?.shake();
      final deck = _deck.currentContext;
      if (deck != null) {
        await Scrollable.ensureVisible(
          deck,
          alignment: 0.1,
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
        );
        _deck.currentState?.shake();
      }
      return;
    }
    setState(() => _settled = true);
    final diary = ref.read(diaryProvider), log = ref.read(aiLogProvider);
    final messages = ScaffoldMessenger.of(context);
    if (!_changed) {
      Feel.success();
      return context.pop();
    }
    final router = GoRouter.of(context), navigator = Navigator.of(context);
    final Meal meal;
    Meal? before;
    try {
      if (!_draft.isNew) before = await diary.meal(_draft.id);
      String? photoPath;
      if (_draft.photo != null && ref.read(settingsProvider).keepPhotos) {
        final dir = photosIn(ref.read(appDirProvider));
        await dir.create();
        final f = File(p.join(dir.path, '${_draft.id}.jpg'));
        await f.writeAsBytes(_draft.photo!);
        photoPath = f.path;
      }
      meal = _draft.toMeal(photoPath: photoPath);
      await diary.save(meal);
    } on Object {
      if (leftPage(this)) {
        // The page is gone, the meal must not be.
        if (!navigator.mounted) return;
        return showMessage(
          navigator.context,
          l.saveFailed,
          action: MessageAction(
            label: l.openAgain,
            onPressed: () => router.push('/review', extra: _draft),
          ),
        );
      }
      if (!mounted) return;
      setState(() => _settled = false);
      Feel.stop();
      return showMessage(context, l.saveFailed);
    }
    Feel.success();
    final run = _draft.aiRunId;
    if (_draft.isNew && run != null) {
      for (final i in _draft.items) {
        if (i.origin == Origin.search) continue;
        if (i.food!.id != i.aiFoodId) {
          await log.correct(run, 'food', i.aiFoodId ?? i.heard, i.food!.id);
        }
        if (i.aiGrams != null && (i.portion.grams - i.aiGrams!).abs() > 1) {
          await log.correct(
            run,
            'grams',
            '${i.aiGrams!.round()}',
            '${i.portion.grams.round()}',
          );
        }
      }
    }
    if (!mounted) return;
    // Someone who went back meanwhile stays where they are.
    final left = leftPage(this);
    // An undo for a food would do nothing on the next page.
    messages.hideCurrentSnackBar();
    if (_draft.isNew) {
      if (left) return;
      context.pushReplacement('/saved/${meal.row.id}');
    } else {
      showMessage(
        context,
        l.mealChanged,
        action: MessageAction(
          label: l.undo,
          onPressed: () =>
              before == null ? diary.delete(meal.row.id) : diary.save(before),
        ),
      );
      if (!left) context.pop();
    }
  }

  Future<void> _delete() async {
    if (_settled) return;
    setState(() => _settled = true);
    final diary = ref.read(diaryProvider), l = context.l;
    final Meal? meal;
    try {
      meal = await diary.meal(_draft.id);
      await diary.delete(_draft.id);
    } on Object {
      if (!mounted) return;
      setState(() => _settled = false);
      Feel.stop();
      return showMessage(context, l.mealNotDeleted);
    }
    Feel.gone();
    if (!mounted) return;
    showMessage(
      context,
      l.mealDeleted,
      action: MessageAction(
        label: l.undo,
        onPressed: () {
          if (meal != null) diary.save(meal);
        },
      ),
    );
    if (!leftPage(this)) context.pop();
  }

  /// Leaving never asks. The way back is in the message.
  void _left() {
    final draft = _draft.isNew ? _full : _draft;
    if (!_changed || _settled || draft.isNew && draft.items.isEmpty) return;
    final router = GoRouter.of(context), l = context.l;
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        draft.isNew ? l.mealNotSaved : l.changesNotSaved,
        action: MessageAction(
          label: l.undo,
          onPressed: () => router.push('/review', extra: draft),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, d = _draft, open = openQuestions(d.items);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _left();
      },
      // The keyboard of the sheet above does not move this page.
      child: MediaQuery.removeViewInsets(
        context: context,
        removeBottom: true,
        child: AppPage(
          title: d.isNew ? l.reviewTitle : l.editMeal,
          actions: [
            if (!d.isNew)
              CircleButton(
                icon: AppIcons.delete,
                label: l.delete,
                onTap: _delete,
              ),
          ],
          action: _SaveBar(
            blocked: _blocked(),
            reason: _reason,
            open: open,
            onSave: _save,
            // A saved meal without foods can only go.
            onDelete: d.isNew || d.items.isNotEmpty ? null : _delete,
          ),
          body: _Scroll([
            _Total(d),
            if (d.decisionsFailed && open > 0)
              Padding(
                padding: const EdgeInsets.only(top: Gap.x26),
                child: AskBox.problem(l.decisionsFailed),
              ),
            Nudge(
              key: _deck,
              child: QuestionDeck(
                d.items,
                onAnswer: _replace,
                onRemove: _remove,
                onOpen: _open,
                onSent: (ai) =>
                    _update(_draft.copyWith(sentTo: {..._draft.sentTo, ai})),
              ),
            ),
            SectionTitle(
              l.foods,
              action: _SlotPill(
                d.slot,
                onChanged: (s) => _update(d.copyWith(slot: s)),
              ),
            ),
            for (final i in d.items)
              if (i.food != null)
                Padding(
                  key: ValueKey(i.key),
                  padding: const EdgeInsets.only(bottom: Gap.x7),
                  child: _FoodRow(
                    i,
                    onOpen: () => _open(i),
                    onRemove: () => _remove(i),
                  ),
                ),
            RowTile(
              title: l.addFood,
              trailing: const PlusMark(Mark.plus),
              onTap: _add,
            ),
            _Origin(d),
          ]),
        ),
      ),
    );
  }
}

/// Keeps every row alive, so that a question keeps its state off screen.
class _Scroll extends StatelessWidget {
  const _Scroll(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(Gap.page, Gap.x7, Gap.page, Gap.x31),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );
}

/// The meal's photo from this draft, or the one kept with a saved meal.
ImageProvider? _photo(MealDraft d, Directory app) {
  if (d.photo case final bytes?) return MemoryImage(bytes);
  if (d.photoPath case final path?) {
    final file = photoFile(app, path);
    if (file.existsSync()) return FileImage(file);
  }
  return null;
}

/// Both ends of [r] in tens, and in ones for a meal too small for that. Null
/// when they are the same even so.
(String, String)? _likely(KcalRange r) {
  for (final step in [10.0, 1.0]) {
    final low = (r.low / step).round() * step;
    final high = (r.high / step).round() * step;
    if (low > 0 && low < high) return (fmt(low), fmt(high));
  }
  return null;
}

/// The number this page is about. Without numbers, how many foods there are.
/// A photo stands beside it.
class _Total extends ConsumerWidget {
  const _Total(this.draft);

  final MealDraft draft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, n = draft.total, r = draft.range;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final photo = _photo(draft, ref.watch(appDirProvider)),
        side = photo != null;
    final day = l.day(draft.loggedAt);
    final likely = _likely(r);
    final number = Column(
      crossAxisAlignment: side
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Eyebrow(
          l.list([
            hide ? l.foodsInMeal(draft.items.length) : l.kcalInMeal,
            // A meal goes to the day that the Diary shows.
            if (day != l.today) l.dayInText(draft.loggedAt),
          ]),
          icon: hide ? null : AppIcons.fire,
          align: side ? TextAlign.start : TextAlign.center,
        ),
        SizedBox(height: side ? Gap.x11 : Gap.x18),
        Display.number(
          hide ? draft.items.length.toDouble() : n.kcal,
          format: fmt,
          alignment: side ? AlignmentDirectional.centerStart : Alignment.center,
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (photo == null)
          MergeSemantics(child: number)
        else
          Row(
            spacing: Gap.x18,
            children: [
              Container(
                width: Gap.x105,
                height: Gap.x149,
                foregroundDecoration: const BoxDecoration(
                  borderRadius: Radii.card,
                  border: Border.fromBorderSide(hairline),
                ),
                decoration: BoxDecoration(
                  borderRadius: Radii.card,
                  image: DecorationImage(image: photo, fit: BoxFit.cover),
                ),
                child: Semantics(label: l.mealPhoto, image: true),
              ),
              Expanded(child: MergeSemantics(child: number)),
            ],
          ),
        if (!hide && r.high > 0) ...[
          const SizedBox(height: Gap.x13),
          Text(
            likely == null
                ? l.withProtein(fmtGrams(n.protein))
                : l.rangeAndMacros(likely.$1, likely.$2, fmtGrams(n.protein)),
            textAlign: side ? TextAlign.start : TextAlign.center,
            style: context.text.bodyMedium?.copyWith(color: Hue.ash),
          ),
        ],
      ],
    );
  }
}

/// The app picks the meal of the day. This changes it.
class _SlotPill extends StatelessWidget {
  const _SlotPill(this.slot, {required this.onChanged});

  final MealSlot slot;
  final void Function(MealSlot) onChanged;

  Future<void> _open(BuildContext context) async {
    final picked = await chooseOne(
      context,
      title: context.l.whichMeal,
      options: [
        for (final s in MealSlot.values) (s, context.l.slot(s), slotIcon(s)),
      ],
      value: slot,
    );
    if (picked != null && picked.$1 != slot) onChanged(picked.$1);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    hint: context.l.whichMeal,
    child: OutlinedButton(
      style: smallPill,
      onPressed: () => _open(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Gap.x7,
        children: [
          Icon(slotIcon(slot)),
          Text(context.l.slot(slot)),
          const Icon(AppIcons.expand),
        ],
      ),
    ),
  );
}

/// One food of the meal. A tap opens everything about it, a swipe removes it.
class _FoodRow extends StatelessWidget {
  const _FoodRow(this.item, {required this.onOpen, required this.onRemove});

  final DraftItem item;
  final VoidCallback onOpen;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l = context.l, food = item.food!;
    final kcal = WithNumbers(
      child: CountTo(item.nutrients.kcal, format: (v) => l.kcal(fmt(v))),
    );
    return SwipeAway(
      key: ValueKey('swipe-${item.key}'),
      onGone: onRemove,
      child: MergeSemantics(
        child: Semantics(
          button: true,
          customSemanticsActions: {
            CustomSemanticsAction(label: l.remove): onRemove,
          },
          child: Pressable(
            borderRadius: Radii.card,
            color: Hue.bone,
            scale: 0.985,
            onTap: onOpen,
            child: Padding(
              padding: const EdgeInsets.all(Gap.x18),
              child: Row(
                spacing: Gap.x11,
                children: [
                  if (context.wide) FoodSign(id: food.id, name: food.name),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Gap.x4,
                      children: [
                        WholeWords(
                          l.food(food),
                          style: context.text.titleMedium,
                        ),
                        Text(
                          [
                            portionText(context, item.portion),
                            if (item.asksFat &&
                                item.fat != null &&
                                item.fat != FatLevel.normal)
                              l.fatNote(l.fat(item.fat!).toLowerCase()),
                            if (food.source == FoodSource.aiEstimate)
                              l.sourceAi,
                            if (normalise(item.heard) != normalise(food.name))
                              l.heardAs(item.heard),
                          ].join(' · '),
                          style: context.text.bodySmall,
                        ),
                        if (context.largeText) kcal,
                        if (item.doubts.isNotEmpty)
                          Tag(l.pleaseCheck(1), color: Hue.ask),
                      ],
                    ),
                  ),
                  if (!context.largeText) kcal,
                  const Icon(AppIcons.chevronRight, size: 18),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// What the user said, who has seen it, and what a photo cannot tell.
class _Origin extends StatelessWidget {
  const _Origin(this.draft);

  final MealDraft draft;

  @override
  Widget build(BuildContext context) {
    final l = context.l, d = draft;
    return Padding(
      padding: const EdgeInsets.only(top: Gap.x42),
      child: Column(
        spacing: Gap.x9,
        children: [
          for (final (icon, text) in [
            if (d.heardText != null) (AppIcons.chat, l.youSaid(d.heardText!)),
            if (d.isNew)
              d.sentTo.isEmpty
                  ? (AppIcons.phone, l.workedOutHere)
                  : (
                      d.sentTo.length == 1
                          ? receiverSign(d.sentTo.single)
                          : AppIcons.sparkle,
                      l.sentTo(l.names(d.sentTo)),
                    ),
            if (d.photo != null) (AppIcons.info, l.photoLimits),
          ])
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.x9,
              children: [
                Icon(icon, size: 18, color: Hue.ash, applyTextScaling: true),
                Expanded(child: Text(text, style: context.text.bodySmall)),
              ],
            ),
        ],
      ),
    );
  }
}

/// The green pill, and above it what still stands in its way.
class _SaveBar extends StatelessWidget {
  const _SaveBar({
    required this.blocked,
    required this.reason,
    required this.open,
    required this.onSave,
    required this.onDelete,
  });

  final String? blocked;

  /// Shakes the reason.
  final Key reason;

  /// How many questions are left.
  final int open;
  final VoidCallback onSave;

  /// Set when deleting the meal is all that is left to do.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Grow(
          alignment: Alignment.center,
          duration: Motion.quick,
          child: blocked == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(bottom: Gap.x11),
                  child: Nudge(
                    key: reason,
                    child: SignedLine(AppIcons.warning, blocked!),
                  ),
                ),
        ),
        if (onDelete != null)
          FilledButton(
            onPressed: onDelete,
            child: PillLabel(AppIcons.delete, l.deleteMeal),
          )
        else
          ActionPill(
            icon: AppIcons.check,
            label: open == 0 ? l.saveMeal : l.saveMealOpen(open),
            onPressed: onSave,
          ),
      ],
    );
  }
}

/// Loads a saved meal for editing.
class EditMealScreen extends ConsumerWidget {
  const EditMealScreen(this.id, {super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ref
      .watch(_savedDraftProvider(id))
      .when(
        loading: () => AppPage(title: context.l.editMeal),
        error: (_, _) => _missing(context),
        data: (d) =>
            d == null ? _missing(context) : ReviewScreen(d, stored: true),
      );

  Widget _missing(BuildContext context) => AppPage(
    title: context.l.editMeal,
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(Gap.x26),
        child: Text(
          context.l.mealMissing,
          textAlign: TextAlign.center,
          style: context.text.titleMedium,
        ),
      ),
    ),
  );
}

final _savedDraftProvider = FutureProvider.autoDispose
    .family<MealDraft?, String>((ref, id) async {
      final meal = await ref.watch(diaryProvider).meal(id);
      if (meal == null) return null;
      final foods = ref.watch(foodsProvider), r = meal.row;
      return MealDraft(
        id: r.id,
        loggedAt: r.loggedAt,
        slot: meal.slot,
        note: r.note,
        photoPath: r.photoPath,
        aiRunId: r.aiRunId,
        summary: r.summary,
        isNew: false,
        items: [
          for (final e in meal.entries)
            DraftItem.saved(e, await foods.byId(e.foodId)),
        ],
      );
    });
