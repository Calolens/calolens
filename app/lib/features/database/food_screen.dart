import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/settings.dart';
import '../../core/signs.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import '../food/custom_food_screen.dart';
import '../log/log_actions.dart';
import '../pictures/food_image.dart';
import '../pictures/food_sign.dart';
import 'all_foods.dart';

final _foodProvider = FutureProvider.autoDispose
    .family<({Food food, bool hidden})?, String>((ref, id) async {
      ref.watch(ownFoodsChangedProvider);
      final foods = ref.watch(foodsProvider);
      final food = await foods.byId(id);
      return food == null
          ? null
          : (food: food, hidden: await foods.isHidden(id));
    });

/// Everything about one food, and the way to change it.
class FoodScreen extends ConsumerStatefulWidget {
  const FoodScreen(this.id, {super.key});

  final String id;

  @override
  ConsumerState<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends ConsumerState<FoodScreen> {
  /// Whether the numbers are for the usual measure and not for 100 g.
  bool _perOne = false;

  Future<void> _edit() async {
    final had = widget.id;
    final saved = await context.push<Food>(
      '/food/${Uri.encodeComponent(had)}/edit',
      extra: FoodSeed(onLate: _offerOldMeals),
    );
    if (saved != null) return _offerOldMeals(saved);
    if (!mounted) return;
    // An own food that was deleted there has no page any more.
    final foods = ref.read(foodsProvider);
    if (had.startsWith('user:') && await foods.isHidden(had) && mounted) {
      context.pop();
    }
  }

  /// Old meals keep their numbers, unless the user wants the new ones there too.
  Future<void> _offerOldMeals(Food food) async {
    if (!mounted) return;
    final foods = ref.read(foodsProvider);
    final n = await foods.outdatedMeals(food);
    if (n == 0 || !mounted) return;
    final l = context.l;
    showMessage(
      context,
      l.updateOldMeals(n),
      action: MessageAction(
        label: l.updateOldMealsYes,
        onPressed: () async {
          final old = await foods.updateMeals(food);
          if (!mounted) return;
          showMessage(
            context,
            l.oldMealsUpdated(old.meals.length),
            action: MessageAction(
              label: l.undo,
              onPressed: () => foods.putMealsBack(old),
            ),
          );
        },
      ),
    );
  }

  Future<void> _hide(Food food) async {
    final foods = ref.read(foodsProvider), l = context.l;
    final changed = ref.read(ownFoodsChangedProvider.notifier);
    await foods.archive(food.id);
    changed.tell(food.id);
    Feel.gone();
    if (!mounted) return;
    showMessage(
      context,
      l.foodHidden,
      action: MessageAction(
        label: l.undo,
        onPressed: () async {
          await foods.unhide(food.id);
          changed.tell(food.id);
        },
      ),
    );
  }

  Future<void> _show(Food food) async {
    await ref.read(foodsProvider).unhide(food.id);
    ref.read(ownFoodsChangedProvider.notifier).tell(food.id);
    Feel.success();
    if (mounted) showMessage(context, context.l.foodShown);
  }

  /// Numbers, name and picture are again as they came.
  Future<void> _original(Food food) async {
    final foods = ref.read(foodsProvider), l = context.l;
    final changed = ref.read(ownFoodsChangedProvider.notifier);
    final had = await foods.changes(food.id);
    final look = ref.read(chosenPicturesProvider).value?[food.id];
    final photo = look == null || !look.own
        ? null
        : await foods.ownPhoto(food.id);
    await foods.restoreOriginal(food.id);
    await foods.clearPicture(food.id);
    changed.tell(food.id);
    Feel.back();
    if (!mounted) return;
    showMessage(
      context,
      l.originalBack,
      onGone: () async {
        // Meals logged with the changes keep them, unless the user says so.
        final now = await foods.byId(food.id);
        if (now != null && !now.edited) await _offerOldMeals(now);
      },
      action: MessageAction(
        label: l.undo,
        onPressed: () async {
          if (had != null) await foods.putBack(had);
          if (look != null) {
            await foods.setPicture(
              food.id,
              photo: photo,
              picture: look.picture,
            );
          }
          changed.tell(food.id);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, found = ref.watch(_foodProvider(widget.id));
    final value = found.value;
    if (value == null) {
      if (found.isLoading) {
        return AppPage(title: l.allFoods, children: const [TextShimmer()]);
      }
      return AppPage(
        title: l.allFoods,
        children: [
          AskBox.problem(
            l.foodGone,
            actions: [
              FilledButton(
                onPressed: () =>
                    context.canPop() ? context.pop() : context.go('/'),
                child: Text(l.goBack),
              ),
            ],
          ),
        ],
      );
    }
    final food = value.food, hidden = value.hidden;
    final image = ref.watch(foodImageProvider(food.id));
    final stars = ref.watch(favouritesProvider).value ?? const <String>{};
    final starred = stars.contains(food.id);
    final changed =
        food.edited ||
        !isOwnFood(food) &&
            ref.watch(
              chosenPicturesProvider.select(
                (v) => v.value?.containsKey(food.id) ?? false,
              ),
            );
    final serving = food.servings.where((s) => !s.unit.isWeight).firstOrNull;
    final perOne = _perOne && serving != null;
    return AppPage(
      title: l.foodKindName(food.kind),
      actions: [
        CircleButton(
          icon: starred ? AppIcons.starFull : AppIcons.star,
          label: starred ? l.removeFavourite : l.addFavourite,
          onTap: () {
            Feel.select();
            ref.read(foodsProvider).setFavourite(food.id, on: !starred);
          },
        ),
      ],
      action: FilledButton(
        onPressed: _edit,
        child: PillLabel(AppIcons.edit, l.editFood),
      ),
      children: [
        if (image.own != null || image.picture != null) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CreditedPicture(
              image: image,
              size: Gap.x149,
              instead: Icon(kindSign(food.kind), size: Gap.x42),
            ),
          ),
          const SizedBox(height: Gap.x7),
          PictureLine(image),
          const SizedBox(height: Gap.x18),
        ],
        Semantics(
          header: true,
          child: WholeWords(l.food(food), style: context.text.headlineLarge),
        ),
        const SizedBox(height: Gap.x7),
        Text(l.source(food.source), style: context.text.bodyMedium),
        if (food.edited || hidden) ...[
          const SizedBox(height: Gap.x9),
          Wrap(
            spacing: Gap.x7,
            runSpacing: Gap.x7,
            children: [
              if (food.edited) Tag(l.filterEdited, color: Hue.yellow),
              if (hidden) Tag(l.filterHidden, color: Hue.bone),
            ],
          ),
        ],
        const SizedBox(height: Gap.x26),
        if (serving != null) ...[
          Segments<bool>(
            options: [
              (false, l.hundredGrams),
              (true, l.portion(context.units, 1, serving.unit, serving.grams)),
            ],
            value: perOne,
            onChanged: (v) => setState(() => _perOne = v),
          ),
          const SizedBox(height: Gap.x18),
        ],
        _Numbers(perOne ? food.per100g.forGrams(serving.grams) : food.per100g),
        const SizedBox(height: Gap.x26),
        Wrap(
          spacing: Gap.x9,
          runSpacing: Gap.x7,
          children: [
            OutlinedButton(
              style: smallPill,
              onPressed: () => logFood(context, ref, food),
              child: PillLabel(AppIcons.add, l.addToMeal),
            ),
            if (hidden)
              OutlinedButton(
                style: smallPill,
                onPressed: () => _show(food),
                child: PillLabel(AppIcons.eye, l.unhideFood),
              )
            else if (!isOwnFood(food))
              OutlinedButton(
                style: smallPill,
                onPressed: () => _hide(food),
                child: PillLabel(AppIcons.eyeOff, l.hideFood),
              ),
            if (changed && !isOwnFood(food) && !hidden)
              OutlinedButton(
                style: smallPill,
                onPressed: () => _original(food),
                child: PillLabel(AppIcons.undo, l.backToOriginal),
              ),
          ],
        ),
      ],
    );
  }
}

/// The energy, the three macros and the nutrients that the user wants to see.
class _Numbers extends ConsumerWidget {
  const _Numbers(this.n);

  final Nutrients n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(settingsProvider);
    if (s.hideNumbers) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: CountTo(
            n.kcal,
            format: (v) => l.kcal(fmt(v)),
            style: context.text.displaySmall,
          ),
        ),
        const SizedBox(height: Gap.x18),
        MacroRow(n, explains: false),
        for (final e in Extra.values)
          if (s.nutrients.contains(e))
            Padding(
              padding: const EdgeInsets.only(top: Gap.x11),
              child: MergeSemantics(
                child: Row(
                  spacing: Gap.x13,
                  children: [
                    Expanded(
                      child: Text(l.extra(e), style: context.text.bodyMedium),
                    ),
                    Text(
                      switch (e.of(n)) {
                        final v? => l.extraAmount(e, v),
                        null => l.noData,
                      },
                      style: e.of(n) == null
                          ? context.text.bodySmall
                          : context.text.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
