import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/diary.dart';
import '../../../core/icons.dart';
import '../../../core/motion.dart';
import '../../../core/state.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../core/units.dart';
import '../../../widgets/common.dart';
import '../../../widgets/controls.dart';
import '../../../widgets/surfaces.dart';
import '../../../widgets/whole_words.dart';
import '../../log/log_actions.dart';
import '../onboarding_screen.dart';
import '../stage.dart';
import 'food_pages.dart';

/// Whether calories have to be explained. One tap answers and goes on.
StartPage knownPage(StartContext c) {
  final l = c.context.l, value = c.settings.newToCalories;
  Widget choice(bool v, String title, String note) => RowTile(
    title: title,
    note: note,
    trailing: value == v ? const Icon(AppIcons.check) : null,
    onTap: () {
      Feel.select();
      // The pages that follow depend on it, before it is stored.
      c.answers.newToCalories = v;
      c.change((s) => s.copyWith(newToCalories: v));
      c.next();
    },
  );
  return StartPage(
    stage: 0.23,
    cue: const Cue(Act.known),
    title: l.startNew,
    children: [
      choice(true, l.startNewYes, l.startNewYesNote),
      const SizedBox(height: Gap.x7),
      choice(false, l.startNewNo, l.startNewNoNote),
    ],
  );
}

// What a calorie is

/// Dishes that weigh up to one spoon of oil, and how many portions of them. A
/// test compares them with the food table.
const spoonOfOil = [
  ('recipe:aloo_gobi', 1),
  ('recipe:raita', 2),
  ('recipe:rasam', 3),
];

const _logged = {
  LogWay.speak: [('recipe:dal_tadka', 1.0), ('recipe:roti', 2.0)],
  LogWay.photo: [('recipe:dal_tadka', 1.0), ('recipe:roti', 2.0)],
  LogWay.search: [('recipe:dal_tadka', 1.0)],
  LogWay.scan: [('recipe:buttermilk', 1.0)],
};

final _examplesProvider = FutureProvider.autoDispose<Map<String, Food>>((
  ref,
) async {
  final foods = await ref.watch(foodsProvider).byIds([
    for (final (id, _) in spoonOfOil) id,
    for (final (id, _) in _logged.values.expand((v) => v)) id,
  ]);
  return {for (final f in foods) f.id: f};
});

StartPage energyPage(StartContext c) {
  final l = c.context.l, a = c.answers;
  final foods = c.ref.watch(_examplesProvider).value ?? const {};
  final (id, count) = spoonOfOil[a.weighed];
  return StartPage(
    stage: 0.25,
    cue: const Cue(Act.energy),
    title: l.startEnergy,
    note: l.startEnergyNote,
    over: _Seesaw(foods[id], count),
    children: [
      Text(
        l.startEnergySame,
        textAlign: TextAlign.center,
        style: c.context.text.titleMedium,
      ),
      const SizedBox(height: Gap.x9),
      // Never wider than its third of the page, whatever the text size.
      MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: LayoutBuilder(
          builder: (context, box) {
            final style = context.text.bodySmall!.copyWith(color: Hue.obsidian);
            final fit = sharedFit(
              context,
              [
                for (final (id, _) in spoonOfOil)
                  if (foods[id] case final f?) ...words(l.food(f)),
              ],
              style,
              (box.maxWidth - 2 * Gap.x7) / 3 - 2 * Gap.x4,
            );
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Gap.x7,
                children: [
                  for (final (i, (id, n)) in spoonOfOil.indexed)
                    if (foods[id] case final f?)
                      Expanded(
                        child: _Weighed(
                          f,
                          n,
                          name: style.copyWith(fontSize: style.fontSize! * fit),
                          chosen: i == a.weighed,
                          onTap: () {
                            a.change(() => a.weighed = i);
                            Feel.pile(n);
                          },
                        ),
                      ),
                ],
              ),
            );
          },
        ),
      ),
    ],
  );
}

class _Weighed extends StatelessWidget {
  const _Weighed(
    this.food,
    this.count, {
    required this.name,
    required this.chosen,
    required this.onTap,
  });

  final Food food;
  final int count;
  final TextStyle name;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l, one = food.defaultPortion;
    return Semantics(
      button: true,
      selected: chosen,
      child: Pressable(
        color: chosen ? Hue.white : Hue.bone,
        shape: RoundedRectangleBorder(
          borderRadius: Radii.card,
          side: chosen ? hairline : BorderSide.none,
        ),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Gap.x4,
            vertical: Gap.x9,
          ),
          child: Column(
            spacing: Gap.x4,
            children: [
              FoodRound(food, Gap.x42),
              Text(l.food(food), textAlign: TextAlign.center, style: name),
              Text(
                '$count ${l.unit(one.unit, count.toDouble(), context.units)}',
                textAlign: TextAlign.center,
                style: context.text.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A spoon of oil on the left, and what has as much energy on the right. The
/// board swings until both sides are level.
class _Seesaw extends StatelessWidget {
  const _Seesaw(this.food, this.count);

  final Food? food;
  final int count;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, box) {
          final size = box.biggest, pivot = Stage.pivotIn(size);
          final half = size.width * 0.42;
          final round = math.min(size.height * 0.36, half / 3.6);
          return TweenAnimationBuilder<double>(
            key: ValueKey(food?.id),
            tween: Tween(begin: 0, end: 1),
            duration: Motion.of(context, Motion.swing),
            builder: (context, t, _) {
              // The food falls first, and the board follows.
              final fall = Curves.easeIn.transform((t / 0.22).clamp(0, 1));
              final after = ((t - 0.22) / 0.78).clamp(0.0, 1.0);
              final swing = t == 1 || food == null && t > 0.99
                  ? 0.0
                  : math.exp(-4.5 * after) * (1 - after) * math.cos(after * 15);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: pivot.dx - half,
                    top: pivot.dy - round,
                    width: half * 2,
                    height: round,
                    child: Transform.rotate(
                      angle: -0.16 * swing,
                      alignment: Alignment.bottomCenter,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: -4,
                            height: 4,
                            child: const DecoratedBox(
                              decoration: BoxDecoration(
                                color: Hue.carbon,
                                borderRadius: Radii.button,
                              ),
                            ),
                          ),
                          Positioned(
                            left: half * 0.42 - round / 2,
                            top: 0,
                            child: Container(
                              width: round,
                              height: round,
                              decoration: const BoxDecoration(
                                color: Hue.blue,
                                shape: BoxShape.circle,
                                border: Border.fromBorderSide(hairline),
                              ),
                              child: Icon(AppIcons.fat, size: round * 0.55),
                            ),
                          ),
                          if (food case final f?)
                            for (var i = 0; i < count; i++)
                              Positioned(
                                left:
                                    half * 1.58 -
                                    round / 2 +
                                    (i - (count - 1) / 2) * round * 1.02,
                                top: -size.height * (1 - fall),
                                child: FoodRound(f, round),
                              ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    ),
  );
}

// Less, the same or more

StartPage balancePage(StartContext c) {
  final l = c.context.l, a = c.answers;
  return StartPage(
    cue: Cue(Act.balance, value: const [0.14, 0.5, 0.86][a.eaten]),
    title: l.startBalance,
    note: l.startBalanceNote,
    children: [
      Segments<int>(
        options: [(0, l.startLess), (1, l.startSame), (2, l.startMore)],
        value: a.eaten,
        onChanged: (v) => a.change(() => a.eaten = v),
      ),
      const SizedBox(height: Gap.x18),
      Semantics(
        liveRegion: true,
        child: Text(
          [l.startLessNote, l.startSameNote, l.startMoreNote][a.eaten],
          textAlign: TextAlign.center,
          style: c.context.text.titleMedium,
        ),
      ),
      const SizedBox(height: Gap.x9),
      Text(
        l.startOneDay,
        textAlign: TextAlign.center,
        style: c.context.text.bodySmall,
      ),
    ],
  );
}

// The three dots

StartPage threePage(StartContext c) {
  final l = c.context.l, a = c.answers;
  return StartPage(
    stage: 0.21,
    cue: Cue(Act.three, count: a.met),
    title: l.startThree,
    note: l.startThreeNote,
    children: [
      for (final (i, (name, note, color)) in [
        (l.protein, l.startProtein, Hue.pink),
        (l.carbs, l.startCarbs, Hue.yellow),
        (l.fatName, l.startFatIs, Hue.blue),
      ].indexed) ...[
        if (i > 0) const SizedBox(height: Gap.x7),
        Sticker(
          color: color,
          padding: const EdgeInsets.symmetric(
            horizontal: Gap.x18,
            vertical: Gap.x13,
          ),
          onTap: () {
            a.change(() => a.met = a.met == i + 1 ? 0 : i + 1);
            Feel.land(i);
          },
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: c.context.text.titleMedium),
                Text(
                  note,
                  style: c.context.text.bodySmall?.copyWith(
                    color: Hue.obsidian,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ],
  );
}

// One number for the day

/// The day that is shown as an example.
const _day = {
  MealSlot.breakfast: 400,
  MealSlot.lunch: 650,
  MealSlot.snack: 250,
  MealSlot.dinner: 650,
};
const _dayGoal = 2000.0;

StartPage dayPage(StartContext c) {
  final l = c.context.l, a = c.answers;
  final eaten = a.day.fold(0, (sum, s) => sum + _day[s]!);
  return StartPage(
    stage: 0.26,
    cue: Cue(Act.day, value: eaten / _dayGoal, count: a.day.length),
    title: l.startDay,
    note: l.startDayNote,
    children: [
      Semantics(
        liveRegion: true,
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: CountTo(
                eaten.toDouble(),
                format: fmt,
                style: numberText.displaySmall,
              ),
            ),
            Text(
              l.startDayOf(l.kcal(fmt(_dayGoal))),
              textAlign: TextAlign.center,
              style: c.context.text.bodyMedium,
            ),
          ],
        ),
      ),
      const SizedBox(height: Gap.x13),
      Wrap(
        alignment: WrapAlignment.center,
        spacing: Gap.x7,
        runSpacing: Gap.x4,
        children: [
          for (final s in MealSlot.values)
            FilterChip(
              label: Text(l.slot(s)),
              selected: a.day.contains(s),
              onSelected: (on) {
                a.change(() => on ? a.day.add(s) : a.day.remove(s));
                on ? Feel.pile(a.day.length) : Feel.takeOut();
              },
            ),
        ],
      ),
      const SizedBox(height: Gap.x13),
      Text(
        l.startDayWeek,
        textAlign: TextAlign.center,
        style: c.context.text.bodyMedium,
      ),
    ],
  );
}

// How to log a meal

/// Plays logging a meal once, step by step. Nothing is stored.
StartPage logPage(StartContext c) {
  final l = c.context.l, a = c.answers, way = a.way;
  final foods = c.ref.watch(_examplesProvider).value ?? const {};
  final meal = [
    for (final (id, n) in _logged[way]!)
      if (foods[id] case final f?) (f, n),
  ];
  // Whole numbers, so that the sum is the one a person gets.
  int kcal(Food f, double n) =>
      f.per100g.forGrams(f.defaultPortion.grams * n).kcal.round();
  String energy(Food f, double n) => l.kcal(fmt(kcal(f, n).toDouble()));
  // Beside large text a number would break the names.
  final large = c.context.largeText;
  final notNow = OutlinedButton(onPressed: c.next, child: Text(l.startNotNow));
  Text quiet(String s) =>
      Text(s, textAlign: TextAlign.center, style: c.context.text.bodySmall);
  Widget lunch(String note, String? end) => PaperCard(
    child: Row(
      spacing: Gap.x13,
      children: [
        Icon(slotIcon(MealSlot.lunch)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x4,
            children: [
              Text(l.slot(MealSlot.lunch), style: c.context.text.titleMedium),
              Text(note, style: c.context.text.bodySmall),
              if (end != null && large)
                Text(end, style: c.context.text.titleMedium),
            ],
          ),
        ),
        if (end != null && !large) Text(end, style: c.context.text.titleMedium),
      ],
    ),
  );
  final cue = Cue(
    Act.log,
    count: a.step,
    value: way.index / (LogWay.values.length - 1),
  );
  return switch (a.step) {
    0 => StartPage(
      stage: 0.24,
      cue: cue,
      title: l.startLog(l.log),
      note: l.startLogNote,
      actions: [
        ActionPill(
          icon: AppIcons.add,
          label: l.log,
          onPressed: () {
            Feel.press();
            c.step(1);
          },
        ),
        notNow,
      ],
      children: [lunch(l.startLogEmpty, null)],
    ),
    1 => StartPage(
      stage: 0.24,
      part: 1,
      cue: cue,
      title: l.startWay,
      actions: [notNow],
      children: [
        LogWays(
          onChoose: (w) {
            Feel.select();
            a.way = w;
            c.step(2);
          },
        ),
        const SizedBox(height: Gap.x18),
        quiet(l.startWayNote),
      ],
    ),
    2 => StartPage(
      stage: 0.2,
      part: 2,
      cue: cue,
      title: l.startCheck,
      note: switch (way) {
        LogWay.speak => l.startCheckSaid,
        LogWay.photo => l.startCheckPhoto,
        LogWay.search => l.startCheckSearch,
        LogWay.scan => l.startCheckScan,
      },
      actions: [
        ActionPill(
          icon: AppIcons.check,
          label: l.saveMeal,
          onPressed: () {
            Feel.success();
            c.step(3);
          },
        ),
      ],
      children: [
        for (final (i, (f, n)) in meal.indexed) ...[
          if (i > 0) const SizedBox(height: Gap.x7),
          RowTile(
            leading: FoodRound(f, Gap.x42),
            title: l.food(f),
            note: [
              l.portion(
                c.context.units,
                n,
                f.defaultPortion.unit,
                f.defaultPortion.grams * n,
              ),
              if (large) energy(f, n),
            ].join('\n'),
            trailing: large
                ? const SizedBox()
                : Text(energy(f, n), style: c.context.text.bodyMedium),
          ),
        ],
        const SizedBox(height: Gap.x13),
        quiet(l.startCheckNote),
      ],
    ),
    _ => StartPage(
      stage: 0.24,
      part: 3,
      cue: cue,
      title: l.startLogged,
      note: l.startLoggedNote,
      children: [
        lunch(
          l.list([for (final (f, _) in meal) l.food(f)]),
          l.kcal(fmt(meal.fold<double>(0, (sum, e) => sum + kcal(e.$1, e.$2)))),
        ),
        const SizedBox(height: Gap.x13),
        Center(
          child: OutlinedButton.icon(
            style: smallPill,
            onPressed: () => c.step(1),
            icon: const Icon(AppIcons.repeat, size: 18),
            label: Text(l.startOtherWay),
          ),
        ),
      ],
    ),
  };
}
