import 'dart:io';

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../food/custom_food_screen.dart';
import '../food/portion_sheet.dart';
import 'analyser.dart';
import 'draft.dart';

/// Check a new meal before saving it, or edit a saved one.
class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen(this.draft, {super.key});

  final MealDraft draft;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  late MealDraft _draft = widget.draft;
  bool _changed = false, _saving = false;

  void _update(MealDraft d) => setState(() {
    _draft = d;
    _changed = true;
  });

  void _replace(DraftItem item) => _update(
    _draft.copyWith(
      items: [for (final i in _draft.items) i.key == item.key ? item : i],
    ),
  );

  void _remove(DraftItem item) {
    final before = _draft;
    _update(
      _draft.copyWith(
        items: [
          for (final i in _draft.items)
            if (i.key != item.key) i,
        ],
      ),
    );
    showMessage(
      context,
      context.l.removed(item.food?.title ?? item.heard),
      action: SnackBarAction(
        label: context.l.undo,
        onPressed: () => _update(before),
      ),
    );
  }

  Future<void> _add() async {
    final item = await context.push<DraftItem>('/search');
    if (item != null) _update(_draft.copyWith(items: [..._draft.items, item]));
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final diary = ref.read(diaryProvider), log = ref.read(aiLogProvider);
    String? photoPath;
    if (_draft.photo != null && ref.read(settingsProvider).keepPhotos) {
      final dir = Directory(p.join(ref.read(appDirProvider).path, 'photos'));
      await dir.create();
      final f = File(p.join(dir.path, '${_draft.id}.jpg'));
      await f.writeAsBytes(_draft.photo!);
      photoPath = f.path;
    }
    final meal = _draft.toMeal(photoPath: photoPath);
    await diary.save(meal);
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
    if (_draft.isNew) {
      context.pushReplacement('/saved/${meal.row.id}');
    } else {
      context.pop();
    }
  }

  Future<void> _delete() async {
    final diary = ref.read(diaryProvider), l = context.l;
    final meal = await diary.meal(_draft.id);
    await diary.delete(_draft.id);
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

  @override
  Widget build(BuildContext context) {
    final l = context.l, d = _draft;
    final open = d.items
        .where((i) => i.food == null || i.doubts.isNotEmpty)
        .length;
    return PopScope(
      canPop: _saving || !(d.isNew || _changed),
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await confirm(
              context,
              title: l.discardTitle,
              body: l.discardBody,
              action: l.discard,
            ) &&
            context.mounted) {
          setState(() => _saving = true);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) context.pop();
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(d.isNew ? l.reviewTitle : l.editMeal),
          actions: [
            if (!d.isNew)
              IconButton(
                tooltip: l.delete,
                onPressed: () {
                  setState(() => _saving = true);
                  _delete();
                },
                icon: const Icon(Icons.delete_outline),
              ),
          ],
        ),
        body: PageBody(
          children: [
            _Source(d),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (final s in MealSlot.values)
                  ChoiceChip(
                    label: Text(l.slot(s)),
                    selected: s == d.slot,
                    onSelected: (_) => _update(d.copyWith(slot: s)),
                  ),
              ],
            ),
            if (d.decisionsFailed) ...[
              const SizedBox(height: 12),
              AskBox(child: Text(l.decisionsFailed)),
            ] else if (d.isNew && open > 0) ...[
              const SizedBox(height: 12),
              Text(l.pleaseCheck(open), style: context.text.titleSmall),
            ],
            for (final i in d.items)
              Padding(
                key: ValueKey(i.key),
                padding: const EdgeInsets.only(top: 12),
                child: _ItemCard(
                  i,
                  onChanged: _replace,
                  onRemove: () => _remove(i),
                ),
              ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _add,
              icon: const Icon(Icons.add),
              label: Text(l.addFood),
            ),
            if (d.photo != null) ...[
              const SizedBox(height: 16),
              Text(l.photoLimits, style: context.text.bodySmall),
            ],
          ],
        ),
        bottomNavigationBar: _Total(
          d,
          onSave: d.canSave && !_saving ? _save : null,
        ),
      ),
    );
  }
}

/// What the user said or photographed, and who has seen it.
class _Source extends StatelessWidget {
  const _Source(this.draft);

  final MealDraft draft;

  @override
  Widget build(BuildContext context) {
    final l = context.l, d = draft;
    final photo = d.photo != null
        ? Image.memory(d.photo!, fit: BoxFit.cover)
        : d.photoPath != null && File(d.photoPath!).existsSync()
        ? Image.file(File(d.photoPath!), fit: BoxFit.cover)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        if (photo != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 180,
              width: double.infinity,
              child: Semantics(label: l.mealPhoto, image: true, child: photo),
            ),
          ),
        if (d.heardText != null)
          Text(l.youSaid(d.heardText!), style: context.text.bodyLarge),
        if (d.isNew)
          Row(
            spacing: 6,
            children: [
              Icon(
                d.sentTo == null ? Icons.phone_android : Icons.cloud_outlined,
                size: 16,
              ),
              Expanded(
                child: Text(
                  d.sentTo == null ? l.workedOutHere : l.sentTo(d.sentTo!),
                  style: context.text.bodySmall,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _ItemCard extends ConsumerWidget {
  const _ItemCard(this.item, {required this.onChanged, required this.onRemove});

  final DraftItem item;
  final void Function(DraftItem) onChanged;
  final VoidCallback onRemove;

  Future<void> _changeFood(BuildContext context) async {
    final f = await context.push<Food>(
      Uri(
        path: '/search',
        queryParameters: {'q': item.heard, 'food': '1'},
      ).toString(),
    );
    if (f != null) onChanged(item.withFood(f));
  }

  Future<void> _changePortion(BuildContext context) async {
    final r = await showPortionSheet(
      context,
      item.food!,
      initial: item.portion,
      fat: item.fat,
      action: context.l.done,
    );
    if (r == null) return;
    var next = item;
    if (r.$1 != item.portion) next = next.withPortion(r.$1);
    if (r.$2 != null && r.$2 != item.fat) next = next.withFat(r.$2!);
    onChanged(next);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, food = item.food;
    if (food == null) {
      return _Unmatched(item, onChanged: onChanged, onRemove: onRemove);
    }
    final others = item.options.where((o) => o.id != food.id).take(3);
    final askFood = item.doubts.contains(Doubt.food);
    final askAmount =
        item.doubts.contains(Doubt.amount) ||
        item.doubts.contains(Doubt.hidden);
    final unit = item.portion.unit;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(food.title, style: context.text.titleMedium),
                ),
                WithNumbers(
                  child: Text(
                    l.kcal(fmt(item.nutrients.kcal)),
                    style: context.text.titleMedium,
                  ),
                ),
                PopupMenuButton<VoidCallback>(
                  tooltip: l.moreFor(food.title),
                  onSelected: (f) => f(),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: () => _changeFood(context),
                      child: Text(l.changeFood),
                    ),
                    PopupMenuItem(value: onRemove, child: Text(l.remove)),
                  ],
                ),
              ],
            ),
            Text(
              [
                l.source(food.source),
                if (normalise(item.heard) != normalise(food.name))
                  l.heardAs(item.heard),
              ].join(' · '),
              style: context.text.bodySmall,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  if (askFood)
                    AskBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          Text(l.askFood),
                          Wrap(
                            spacing: 8,
                            children: [
                              ActionChip(
                                avatar: const Icon(Icons.check, size: 18),
                                label: Text(food.name),
                                onPressed: () => onChanged(item.withFood(food)),
                              ),
                              for (final o in others)
                                ActionChip(
                                  label: Text(o.name),
                                  onPressed: () => onChanged(item.withFood(o)),
                                ),
                              ActionChip(
                                avatar: const Icon(Icons.search, size: 18),
                                label: Text(l.somethingElse),
                                onPressed: () => _changeFood(context),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  if (askAmount)
                    AskBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          Text(
                            item.doubts.contains(Doubt.hidden)
                                ? l.askHidden
                                : l.askAmount,
                          ),
                          Wrap(
                            spacing: 8,
                            children: [
                              if (!unit.isWeight)
                                for (final s in portionSteps)
                                  ChoiceChip(
                                    label: Text(formatQuantity(s)),
                                    selected: s == item.portion.quantity,
                                    onSelected: (_) => onChanged(
                                      item.withPortion(
                                        Portion.resolve(s, unit, food.servings),
                                      ),
                                    ),
                                  )
                              else
                                ActionChip(
                                  label: Text(l.amountIsRight),
                                  onPressed: () =>
                                      onChanged(item.withPortion(item.portion)),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  OutlinedButton.icon(
                    onPressed: () => _changePortion(context),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: Text(
                      l.portion(
                        item.portion.quantity,
                        unit,
                        item.portion.grams,
                      ),
                    ),
                  ),
                  if (item.asksFat && item.fat != null)
                    if (item.doubts.contains(Doubt.fat))
                      AskBox(
                        child: FatPicker(
                          value: item.fat!,
                          onChanged: (f) => onChanged(item.withFat(f)),
                        ),
                      )
                    else
                      FatPicker(
                        value: item.fat!,
                        onChanged: (f) => onChanged(item.withFat(f)),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nothing in the database fits. The user picks, adds or removes the food.
class _Unmatched extends ConsumerStatefulWidget {
  const _Unmatched(
    this.item, {
    required this.onChanged,
    required this.onRemove,
  });

  final DraftItem item;
  final void Function(DraftItem) onChanged;
  final VoidCallback onRemove;

  @override
  ConsumerState<_Unmatched> createState() => _UnmatchedState();
}

class _UnmatchedState extends ConsumerState<_Unmatched> {
  bool _busy = false;
  Object? _error;

  Future<void> _own([FoodSeed? seed]) async {
    final f = await context.push<Food>(
      '/food/new',
      extra: seed ?? FoodSeed(name: widget.item.heard),
    );
    if (f != null) widget.onChanged(widget.item.withFood(f));
  }

  Future<void> _estimate(ActiveAi ai) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final (r, _) = await ref
          .read(aiLogProvider)
          .run(
            ai.provider.id,
            'estimate',
            () => ai.provider.estimate(widget.item.heard),
          );
      if (!mounted) return;
      setState(() => _busy = false);
      final e = r.value;
      await _own(
        FoodSeed(
          name: widget.item.heard,
          source: FoodSource.aiEstimate,
          servingGrams: e.servingGrams.roundToDouble(),
          per100g: Nutrients(
            kcal: e.kcal,
            protein: e.protein,
            carbs: e.carbs,
            fat: e.fat,
            fiber: e.fiber,
          ),
        ),
      );
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(activeAiProvider).value;
    return AskBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(l.noMatch(widget.item.heard), style: context.text.titleMedium),
          Text(l.noMatchBody),
          if (_error != null) Text(l.aiError(_error!, ai?.name ?? '')),
          Wrap(
            spacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.search, size: 18),
                label: Text(l.search),
                onPressed: () async {
                  final f = await context.push<Food>(
                    Uri(
                      path: '/search',
                      queryParameters: {'q': widget.item.heard, 'food': '1'},
                    ).toString(),
                  );
                  if (f != null) widget.onChanged(widget.item.withFood(f));
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 18),
                label: Text(l.addOwnFood),
                onPressed: _own,
              ),
              if (ai != null)
                ActionChip(
                  avatar: _busy
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.auto_awesome_outlined, size: 18),
                  label: Text(l.askForEstimate(ai.name)),
                  onPressed: _busy ? null : () => _estimate(ai),
                ),
              ActionChip(
                avatar: const Icon(Icons.close, size: 18),
                label: Text(l.remove),
                onPressed: widget.onRemove,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total(this.draft, {required this.onSave});

  final MealDraft draft;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    final l = context.l, n = draft.total, r = draft.range;
    String tens(double v) => fmt((v / 10).round() * 10);
    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: Border(top: BorderSide(color: context.colors.outlineVariant)),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            spacing: 16,
            children: [
              Expanded(
                child: WithNumbers(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.kcal(fmt(n.kcal)), style: context.text.titleLarge),
                      Text(
                        l.rangeAndMacros(
                          tens(r.low),
                          tens(r.high),
                          fmtGrams(n.protein),
                        ),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              FilledButton(onPressed: onSave, child: Text(l.saveMeal)),
            ],
          ),
        ),
      ),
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
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (_, _) => _missing(context),
        data: (d) => d == null ? _missing(context) : ReviewScreen(d),
      );

  Widget _missing(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: Center(child: Text(context.l.mealMissing)),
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
