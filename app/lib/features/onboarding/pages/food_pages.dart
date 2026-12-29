import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/diary.dart';
import '../../../core/icons.dart';
import '../../../core/language.dart';
import '../../../core/motion.dart';
import '../../../core/signs.dart';
import '../../../core/state.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../widgets/common.dart';
import '../../../widgets/controls.dart';
import '../../../widgets/surfaces.dart';
import '../../log/draft.dart';
import '../../pictures/food_image.dart';
import '../../pictures/food_sign.dart';
import '../onboarding_screen.dart';
import '../stage.dart';

StartPage helloPage(StartContext c) {
  final l = c.context.l;
  return StartPage(
    cue: const Cue(Act.hello),
    title: l.startHello,
    note: l.startHelloNote,
    children: [
      RowTile(
        icon: AppIcons.globe,
        title: l.appLanguage,
        note: c.ref.watch(appLanguageProvider).name,
        onTap: () => c.context.push('/language'),
      ),
      if (!c.again) ...[
        const SizedBox(height: Gap.x7),
        RowTile(
          icon: AppIcons.lock,
          title: l.startHaveBackup,
          onTap: () async {
            await c.context.push('/backup');
            if (!c.context.mounted) return;
            // Everything that is asked here is in the backup.
            await c.answers.load();
            if (c.form.hasGoal) await c.finish(party: true);
          },
        ),
      ],
      const SizedBox(height: Gap.x18),
      Text(
        l.welcomeBody,
        textAlign: TextAlign.center,
        style: c.context.text.bodySmall,
      ),
    ],
  );
}

/// Dishes that most people know, with their usual portions.
const _dishes = [
  'recipe:idli',
  'recipe:masala_chai_sugar',
  'recipe:dal_tadka',
  'recipe:roti',
  'recipe:masala_dosa',
  'recipe:samosa',
  'recipe:curd_rice',
  'recipe:chicken_biryani',
];

final _dishesProvider = FutureProvider.autoDispose<List<Food>>((ref) {
  // Their names follow the language.
  ref.watch(appLanguageProvider);
  return ref.watch(foodsProvider).byIds(_dishes);
});

StartPage platePage(StartContext c) {
  final l = c.context.l, a = c.answers, plate = a.plate;

  Future<void> keep() async {
    final now = DateTime.now(), diary = c.ref.read(diaryProvider);
    final items = [
      for (final f in plate) DraftItem.pick(f, f.defaultPortion, Origin.search),
    ];
    final meal = MealDraft.empty(
      now,
      MealSlot.at(now),
    ).copyWith(items: items).toMeal();
    await diary.save(meal);
    Feel.success();
    // Coming back to this page starts a new plate.
    a.change(plate.clear);
    if (!c.context.mounted) return;
    showMessage(
      c.context,
      l.startAteSaved,
      action: MessageAction(
        label: l.undo,
        onPressed: () => diary.delete(meal.row.id),
      ),
    );
    await c.next();
  }

  return StartPage(
    // Two buttons and the names of the dishes need room on a short phone.
    stage: MediaQuery.sizeOf(c.context).height < 780 ? 0.26 : 0.29,
    cue: Cue(Act.plate, count: plate.length),
    title: l.startPlate,
    note: l.startPlateNote,
    over: _OnPlate(plate),
    actions: plate.isEmpty
        ? null
        : [
            ActionPill(
              icon: AppIcons.check,
              label: l.startAte,
              onPressed: () => c.once(keep),
            ),
            OutlinedButton(
              onPressed: () {
                a.change(plate.clear);
                c.next();
              },
              child: Text(l.startPlaying),
            ),
          ],
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(width: CircleButton.area),
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: CountTo(
                  a.onPlate.kcal,
                  format: (v) => l.kcal(fmt(v)),
                  style: numberText.displaySmall,
                ),
              ),
            ),
          ),
          SizedBox(
            width: CircleButton.area,
            child: plate.isEmpty
                ? null
                : CircleButton(
                    icon: AppIcons.undo,
                    label: l.startPlateOff,
                    bare: true,
                    onTap: () {
                      Feel.takeOut();
                      a.change(plate.removeLast);
                    },
                  ),
          ),
        ],
      ),
      const SizedBox(height: Gap.x9),
      _Dishes(
        c.ref.watch(_dishesProvider).value ?? const [],
        onTap: (f) {
          // More than this does not fit on a plate.
          if (plate.length >= 7) return Feel.end();
          a.change(() => plate.add(f));
          Feel.pile(plate.length);
        },
      ),
    ],
  );
}

class _Dishes extends StatelessWidget {
  const _Dishes(this.foods, {required this.onTap});

  final List<Food> foods;
  final void Function(Food) onTap;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    clipBehavior: Clip.none,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Gap.x7,
      children: [
        for (final f in foods)
          Semantics(
            button: true,
            label: context.l.startPlateAdd(
              context.l.food(f),
              fmt(f.per100g.forGrams(f.defaultPortion.grams).kcal),
            ),
            excludeSemantics: true,
            onTap: () => onTap(f),
            child: Pressable(
              color: Hue.bone,
              borderRadius: Radii.card,
              onTap: () => onTap(f),
              child: SizedBox(
                width: 92,
                child: Padding(
                  padding: const EdgeInsets.all(Gap.x9),
                  child: Column(
                    spacing: Gap.x7,
                    children: [
                      FoodRound(f, Gap.x53),
                      MediaQuery.withClampedTextScaling(
                        maxScaleFactor: 1.3,
                        child: Text(
                          context.l.food(f),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: context.text.bodySmall,
                        ),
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

/// A dish as a round sticker.
class FoodRound extends ConsumerWidget {
  const FoodRound(this.food, this.size, {super.key});

  final Food food;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(foodImageProvider(food.id));
    final bytes = image.own ?? image.picture?.small, kind = image.kind;
    final sign = Center(
      child: Icon(kind == null ? foodSign(food.name) : kindSign(kind)),
    );
    return bytes == null
        ? Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: Hue.white,
              shape: BoxShape.circle,
              border: Border.fromBorderSide(hairline),
            ),
            child: sign,
          )
        : PictureOfFood(bytes, size: size, radius: Radii.button, instead: sign);
  }
}

/// The foods fly up from below and land on the plate.
class _OnPlate extends StatelessWidget {
  const _OnPlate(this.foods);

  final List<Food> foods;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, box) {
          final plate = Stage.plateIn(box.biggest);
          final size = plate.width * 0.33;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              for (final (i, f) in foods.indexed)
                _fly(context, plate, size, i, f, box.maxHeight),
            ],
          );
        },
      ),
    ),
  );

  Widget _fly(
    BuildContext context,
    Rect plate,
    double size,
    int i,
    Food f,
    double height,
  ) {
    return TweenAnimationBuilder<Offset>(
      key: ValueKey(i),
      tween: Tween(end: _place(i, foods.length) * plate.width + plate.center),
      duration: Motion.of(context, Motion.move),
      curve: Motion.curve,
      builder: (context, to, _) =>
          _flight(context, plate, size, i, f, height, to),
    );
  }

  /// Side by side as long as they fit, then one in the middle.
  static Offset _place(int i, int count) {
    if (count == 1) return Offset.zero;
    final middle = count > 5, round = middle ? count - 1 : count;
    if (middle && i == 0) return Offset.zero;
    final at = middle ? i - 1 : i;
    return Offset.fromDirection(
      (count == 2 ? math.pi : -math.pi / 2) + at * 2 * math.pi / round,
      const [0.18, 0.2, 0.24, 0.27][math.min(count, 5) - 2],
    );
  }

  Widget _flight(
    BuildContext context,
    Rect plate,
    double size,
    int i,
    Food f,
    double height,
    Offset to,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Motion.of(context, Motion.enter),
      curve: Curves.easeOutCubic,
      child: FoodRound(f, size),
      builder: (_, t, child) {
        final from = Offset(plate.center.dx, height * 1.6);
        final at =
            Offset.lerp(from, to, t)! -
            Offset(0, math.sin(t * math.pi) * height * 0.35);
        return Positioned(
          left: at.dx - size / 2,
          top: at.dy - size / 2,
          child: Transform.rotate(
            angle: (1 - t) * (i.isEven ? 3 : -3),
            child: Transform.scale(
              // It is pressed flat a little when it lands.
              scale: 1.25 - 0.25 * t,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

StartPage kitchenPage(StartContext c) {
  final l = c.context.l, now = c.settings.cuisines;
  const south = 'south_indian', north = 'north_indian';
  final value = now.containsAll({south, north})
      ? 'both'
      : now.contains(south)
      ? south
      : now.contains(north)
      ? north
      : null;
  return StartPage(
    cue: Cue(
      Act.kitchen,
      value: switch (value) {
        north => 0,
        south => 1,
        _ => 0.5,
      },
    ),
    title: l.startKitchen,
    note: l.startKitchenNote,
    children: [
      Segments<String?>(
        options: [
          (north, l.northIndian),
          (south, l.southIndian),
          ('both', l.startBothKitchens),
        ],
        value: value,
        onChanged: (v) => c.change(
          (s) => s.copyWith(
            cuisines: {
              ...s.cuisines.where((x) => x != south && x != north),
              if (v != south) north,
              if (v != north) south,
            },
          ),
        ),
      ),
    ],
  );
}
