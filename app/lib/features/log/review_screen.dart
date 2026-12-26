import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:path/path.dart' as p;

import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../food/portion_sheet.dart';
import '../../widgets/whole_words.dart';
import 'draft.dart';
import 'review_questions.dart';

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
  late bool _changed = !widget.stored;

  /// Saving, saved or deleted: leaving now loses nothing.
  bool _settled = false;

  final _deck = GlobalKey<QuestionDeckState>();

  void _update(MealDraft d) => setState(() {
    _draft = d;
    _changed = true;
  });

  void _items(List<DraftItem> items) => _update(_draft.copyWith(items: items));

  void _replace(DraftItem item) =>
      _items([for (final i in _draft.items) i.key == item.key ? item : i]);

  void _remove(DraftItem item) {
    final at = _draft.items.indexWhere((i) => i.key == item.key);
    if (at < 0) return;
    _items([..._draft.items]..removeAt(at));
    Feel.warn();
    showMessage(
      context,
      context.l.removed(item.food?.title ?? item.heard),
      action: SnackBarAction(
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
    final items = await context.push<List<DraftItem>>(
      '/search?slot=${_draft.slot.name}',
    );
    if (items == null || items.isEmpty || !mounted) return;
    _items([..._draft.items, ...items]);
  }

  Future<void> _changeFood(DraftItem item) async {
    final f = await context.push<Food>(searchFor(item));
    if (f != null && mounted) _replace(item.withFood(f));
  }

  /// Everything about one food. Done means that all of it is right.
  Future<void> _open(DraftItem item) async {
    final r = await showPortionSheet(
      context,
      item.food!,
      initial: item.portion,
      fat: item.fat,
      action: context.l.done,
      onChangeFood: () => _changeFood(item),
      onRemove: () => _remove(item),
    );
    if (r == null || !mounted) return;
    var next = item;
    if (r.$1 != item.portion) next = next.withPortion(r.$1);
    if (r.$2 != null && r.$2 != item.fat) next = next.withFat(r.$2!);
    if (next != item || item.doubts.isNotEmpty) _replace(next.confirmed());
  }

  /// Why the meal cannot be saved yet, or null.
  String? _blocked() {
    final l = context.l;
    if (_draft.items.isEmpty) return l.noFoodsLeft;
    final open = _draft.items.where((i) => i.food == null).firstOrNull;
    return open == null ? null : l.chooseFirst(open.heard);
  }

  Future<void> _save() async {
    if (_settled) return;
    final l = context.l, blocked = _blocked();
    if (blocked != null) {
      Feel.warn();
      SemanticsService.sendAnnouncement(
        View.of(context),
        blocked,
        Directionality.of(context),
      ).ignore();
      final deck = _deck.currentContext;
      if (deck != null) {
        await Scrollable.ensureVisible(
          deck,
          alignment: 0.1,
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
        );
        _deck.currentState?.nudge();
      }
      return;
    }
    setState(() => _settled = true);
    final diary = ref.read(diaryProvider), log = ref.read(aiLogProvider);
    final messages = ScaffoldMessenger.of(context);
    final Meal meal;
    try {
      String? photoPath;
      if (_draft.photo != null && ref.read(settingsProvider).keepPhotos) {
        final dir = Directory(p.join(ref.read(appDirProvider).path, 'photos'));
        await dir.create();
        final f = File(p.join(dir.path, '${_draft.id}.jpg'));
        await f.writeAsBytes(_draft.photo!);
        photoPath = f.path;
      }
      meal = _draft.toMeal(photoPath: photoPath);
      await diary.save(meal);
    } on Object {
      if (!mounted) return;
      setState(() => _settled = false);
      Feel.warn();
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
    // An undo for a food would do nothing on the next page.
    messages.hideCurrentSnackBar();
    if (_draft.isNew) {
      context.pushReplacement('/saved/${meal.row.id}');
    } else {
      context.pop();
    }
  }

  Future<void> _delete() async {
    setState(() => _settled = true);
    final diary = ref.read(diaryProvider), l = context.l;
    final meal = await diary.meal(_draft.id);
    await diary.delete(_draft.id);
    Feel.warn();
    if (!mounted) return;
    showMessage(
      context,
      l.mealDeleted,
      action: SnackBarAction(
        label: l.undo,
        onPressed: () {
          if (meal != null) diary.save(meal);
        },
      ),
    );
    context.pop();
  }

  /// Leaving never asks. The way back is in the message.
  void _left() {
    if (!_changed || _settled || _draft.items.isEmpty) return;
    final router = GoRouter.of(context), draft = _draft, l = context.l;
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        draft.isNew ? l.mealNotSaved : l.changesNotSaved,
        action: SnackBarAction(
          label: l.undo,
          onPressed: () => router.push('/review', extra: draft),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, d = _draft;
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
                onTap: _settled ? null : _delete,
              ),
          ],
          action: _SaveBar(blocked: _blocked(), onSave: _save),
          body: _Scroll([
            _Total(d),
            QuestionDeck(
              d.items,
              key: _deck,
              onAnswer: _replace,
              onRemove: _remove,
              onOpen: _open,
            ),
            if (d.decisionsFailed)
              Padding(
                padding: const EdgeInsets.only(top: Gap.x26),
                child: AskBox.problem(l.decisionsFailed),
              ),
            SectionTitle(
              l.foods,
              top: Gap.x26,
              action: _SlotMenu(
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
ImageProvider? _photo(MealDraft d) => d.photo != null
    ? MemoryImage(d.photo!)
    : d.photoPath != null && File(d.photoPath!).existsSync()
    ? FileImage(File(d.photoPath!))
    : null;

/// The number this page is about. Without numbers, how many foods there are.
/// A photo stands beside it.
class _Total extends ConsumerWidget {
  const _Total(this.draft);

  final MealDraft draft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, n = draft.total, r = draft.range;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final photo = _photo(draft), side = photo != null;
    String tens(double v) => fmt((v / 10).round() * 10);
    final number = Column(
      crossAxisAlignment: side
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Eyebrow(
          hide ? l.foodsInMeal(draft.items.length) : l.kcalInMeal,
          align: side ? TextAlign.start : TextAlign.center,
        ),
        SizedBox(height: side ? Gap.x11 : Gap.x18),
        Display.number(
          hide ? draft.items.length.toDouble() : n.kcal,
          format: fmt,
          alignment: side ? Alignment.centerLeft : Alignment.center,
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
            l.rangeAndMacros(tens(r.low), tens(r.high), fmtGrams(n.protein)),
            textAlign: side ? TextAlign.start : TextAlign.center,
            style: context.text.bodyMedium?.copyWith(color: Hue.ash),
          ),
        ],
      ],
    );
  }
}

/// The app picks the meal of the day. This changes it.
class _SlotMenu extends StatelessWidget {
  const _SlotMenu(this.slot, {required this.onChanged});

  final MealSlot slot;
  final void Function(MealSlot) onChanged;

  @override
  Widget build(BuildContext context) => PopupMenuButton<MealSlot>(
    tooltip: context.l.changeSlot,
    initialValue: slot,
    position: PopupMenuPosition.under,
    offset: const Offset(0, Gap.x4),
    borderRadius: Radii.button,
    onSelected: (s) {
      if (s == slot) return;
      Feel.select();
      onChanged(s);
    },
    itemBuilder: (_) => [
      for (final s in MealSlot.values)
        PopupMenuItem(
          value: s,
          child: Row(
            spacing: Gap.x13,
            children: [
              Icon(slotIcon(s)),
              Expanded(child: Text(context.l.slot(s))),
              if (s == slot) const Icon(AppIcons.check, size: 21),
            ],
          ),
        ),
    ],
    child: Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: Gap.x13),
      decoration: const BoxDecoration(
        borderRadius: Radii.button,
        border: Border.fromBorderSide(hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Gap.x7,
        children: [
          Icon(slotIcon(slot), size: 18),
          Text(context.l.slot(slot), style: context.text.labelMedium),
          const Icon(AppIcons.expand, size: 13),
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
    return Dismissible(
      key: ValueKey('swipe-${item.key}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: Gap.x26),
        decoration: const BoxDecoration(
          color: Hue.carbon,
          borderRadius: Radii.card,
        ),
        child: const Icon(AppIcons.delete, color: Hue.white),
      ),
      onDismissed: (_) => onRemove(),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Gap.x4,
                      children: [
                        WholeWords(food.title, style: context.text.titleMedium),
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
      padding: const EdgeInsets.only(top: Gap.x26),
      child: Column(
        spacing: Gap.x9,
        children: [
          for (final (icon, text) in [
            if (d.heardText != null) (AppIcons.chat, l.youSaid(d.heardText!)),
            if (d.isNew)
              d.sentTo == null
                  ? (AppIcons.phone, l.workedOutHere)
                  : (AppIcons.cloud, l.sentTo(d.sentTo!)),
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
  const _SaveBar({required this.blocked, required this.onSave});

  final String? blocked;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AnimatedSize(
        duration: Motion.of(context, Motion.quick),
        curve: Motion.curve,
        child: blocked == null
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(bottom: Gap.x11),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Gap.x9,
                  children: [
                    const Icon(
                      AppIcons.warning,
                      size: 21,
                      applyTextScaling: true,
                    ),
                    Expanded(
                      child: Text(blocked!, style: context.text.bodyMedium),
                    ),
                  ],
                ),
              ),
      ),
      ActionPill(
        icon: AppIcons.check,
        label: context.l.saveMeal,
        onPressed: onSave,
      ),
    ],
  );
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
