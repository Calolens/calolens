import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/features/food/search_screen.dart';
import 'package:calolens/features/log/photo_screen.dart';
import 'package:calolens/features/log/quick_add.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

void main() {
  setUpAll(App.loadFont);

  // The real day, because "today" on the screen comes from the real clock.
  final now = addDays(DateTime.now(), 0).copyWith(hour: 9);
  final button = find.byType(QuickAdd);
  const held = Duration(milliseconds: 300);

  Future<void> eaten(
    App a,
    String food,
    String name, {
    required int daysAgo,
    MealSlot slot = MealSlot.breakfast,
    double pieces = 1,
  }) async {
    final day = addDays(now, -daysAgo), id = '$food $daysAgo ${slot.name}';
    await a.finish(
      a.db.batch((b) {
        b
          ..insert(
            a.db.meals,
            MealRow(
              id: id,
              loggedAt: day,
              day: dayKey(day),
              slot: slot.name,
              updatedAt: day,
            ),
          )
          ..insert(
            a.db.mealEntries,
            MealEntryRow(
              id: id,
              mealId: id,
              position: 0,
              foodId: food,
              foodSource: 'recipe',
              foodName: name,
              grams: 40 * pieces,
              quantity: pieces,
              unit: 'piece',
              origin: 'search',
              basis: 'householdMeasure',
              kcal: 65,
              protein: 2,
              carbs: 11,
              fat: 1,
            ),
          );
      }),
    );
  }

  /// Roti on three mornings, poori on two, naan at dinner.
  Future<void> history(App a) async {
    for (final d in [2, 3, 4]) {
      await eaten(a, 'recipe:roti', 'Roti (chapati)', daysAgo: d, pieces: 2);
    }
    for (final d in [1, 5]) {
      await eaten(a, 'recipe:poori', 'Poori', daysAgo: d);
    }
    for (final d in [1, 2, 3, 4, 5, 6]) {
      await eaten(a, 'recipe:naan', 'Naan', daysAgo: d, slot: MealSlot.dinner);
    }
  }

  /// Holds the button until the choices are there.
  Future<TestGesture> hold(App a, WidgetTester t) async {
    final g = await t.startGesture(t.getCenter(button));
    await t.pump(held);
    await a.settle();
    return g;
  }

  Future<List<Meal>> today(App a) => a.finish(DiaryRepository(a.db).day(now));

  testWidgets('hold, slide to a food and let go logs it', (t) async {
    final a = App(t);
    await history(a);
    await a.start(clock: () => now);
    final g = await hold(a, t);
    expect(find.text('Add to breakfast'), findsOne);
    expect(find.text('Naan'), findsNothing, reason: 'Not a breakfast food');
    final roti = t.getCenter(find.text('Roti (chapati)'));
    final scan = t.getCenter(find.text('Scan'));
    final poori = t.getCenter(find.text('Poori'));
    expect(roti.dy, lessThan(scan.dy));
    expect(poori.dy, lessThan(roti.dy), reason: 'The usual one is nearer');

    // The thumb is to the side of the line.
    final x = t.getCenter(button).dx;
    for (var y = t.getCenter(button).dy; y > roti.dy; y -= 12) {
      await g.moveTo(Offset(x, y));
    }
    await g.moveTo(Offset(x, roti.dy));
    await g.up();
    await a.settle();
    expect(find.text('Add to breakfast'), findsNothing);
    var meals = await today(a);
    expect(meals.single.slot, MealSlot.breakfast);
    expect(meals.single.entries.single.foodId, 'recipe:roti');
    expect(meals.single.entries.single.quantity, 2);

    await a.tapText('Undo');
    meals = await today(a);
    expect(meals, isEmpty);
    await a.stop();
  });

  testWidgets('what the meal has already is not offered again', (t) async {
    final a = App(t);
    await history(a);
    await eaten(a, 'recipe:roti', 'Roti (chapati)', daysAgo: 0);
    await a.start(clock: () => now);
    final g = await hold(a, t);
    expect(find.text('Poori'), findsOne);
    expect(
      find.descendant(
        of: find.byType(Overlay).first,
        matching: find.text('Roti (chapati), 1 piece'),
      ),
      findsNothing,
    );
    await g.up();
    await a.stop();
  });

  testWidgets('letting go at once leaves the choices open for a tap', (
    t,
  ) async {
    final a = App(t);
    await a.start(clock: () => now);
    final g = await hold(a, t);
    await g.up();
    await a.settle();
    expect(find.text('Photo'), findsOne);
    await a.tap(find.text('Search'));
    expect(find.byType(SearchScreen), findsOne);
    expect(find.text('Add to breakfast'), findsNothing);
    await a.stop();
  });

  testWidgets('sliding back or a tap beside it does nothing', (t) async {
    final a = App(t);
    await a.start(clock: () => now);
    var g = await hold(a, t);
    await g.moveTo(t.getCenter(find.text('Photo')));
    await g.moveTo(t.getCenter(button));
    await g.up();
    await a.settle();
    expect(find.text('Photo'), findsNothing);

    g = await hold(a, t);
    await g.up();
    await a.settle();
    await t.tapAt(const Offset(20, 100));
    await a.settle();
    expect(find.text('Photo'), findsNothing);
    expect(find.byType(PhotoScreen), findsNothing);
    expect(await today(a), isEmpty);
    await a.stop();
  });

  testWidgets('the back button closes the choices, not the app', (t) async {
    final a = App(t);
    await a.start(clock: () => now);
    final g = await hold(a, t);
    await g.up();
    await a.settle();
    await t.binding.handlePopRoute();
    await a.settle();
    expect(find.text('Photo'), findsNothing);
    expect(button, findsOne);
    await a.stop();
  });

  testWidgets('pulling up opens it without waiting', (t) async {
    final a = App(t);
    await a.start(clock: () => now);
    final from = t.getCenter(button);
    final g = await t.startGesture(from);
    for (var i = 1; i < 6; i++) {
      await g.moveTo(from - Offset(0, 12.0 * i));
      await t.pump(const Duration(milliseconds: 16));
    }
    await a.settle();
    await g.moveTo(Offset(from.dx, t.getCenter(find.text('Search')).dy));
    await g.up();
    await a.settle();
    expect(find.byType(SearchScreen), findsOne);
    await a.stop();
  });

  testWidgets('a tap still opens the sheet, and later tells of holding', (
    t,
  ) async {
    const tip = 'Tip: hold Log and slide up to choose faster.';
    final a = App(t);
    await a.start(
      settings: const AppSettings(onboarded: true, logTip: 3),
      clock: () => now,
    );
    await a.tapText('Log');
    expect(find.text('Workout'), findsOne);
    expect(find.text(tip), findsNothing);
    await t.binding.handlePopRoute();
    await a.settle();
    await a.tapText('Log');
    expect(find.text(tip), findsOne);
    await t.binding.handlePopRoute();
    await a.settle();

    // Someone who used it needs no tip.
    final g = await hold(a, t);
    await g.moveTo(t.getCenter(find.text('Search')));
    await g.up();
    await a.settle();
    await t.binding.handlePopRoute();
    await a.settle();
    await a.tapText('Log');
    expect(find.text(tip), findsNothing);
    await a.stop();
  });

  testWidgets('a low screen and large text keep the four ways', (t) async {
    final a = App(t);
    await history(a);
    await a.start(size: const Size(320, 480), textScale: 2, clock: () => now);
    final g = await hold(a, t);
    await g.up();
    for (final name in ['Say or type', 'Photo', 'Search', 'Scan']) {
      final r = t.getRect(find.text(name));
      expect(r.top, greaterThan(0), reason: name);
      expect(r.left, greaterThanOrEqualTo(0), reason: name);
    }
    expect(t.takeException(), isNull);
    await a.stop();
  });

  testWidgets('tall letters and long names fit between the lines', (t) async {
    for (final language in ['ur', 'ta', 'ml']) {
      final a = App(t);
      await history(a);
      await a.start(
        settings: AppSettings(onboarded: true, appLanguage: language),
        size: const Size(320, 640),
        clock: () => now,
      );
      final g = await hold(a, t);
      await g.up();
      expect(t.takeException(), isNull, reason: language);
      final speak = lookupAppLocalizations(Locale(language)).logSpeak;
      final text = t.renderObject<RenderParagraph>(find.text(speak));
      expect(text.didExceedMaxLines, isFalse, reason: language);
      await a.stop();
    }
  });

  testWidgets('a screen reader has the ways as actions of the button', (
    t,
  ) async {
    final a = App(t);
    final s = t.ensureSemantics();
    await a.start(clock: () => now);
    final node = t.getSemantics(find.bySemanticsLabel('Log a meal'));
    final names = [
      for (final id in node.getSemanticsData().customSemanticsActionIds!)
        CustomSemanticsAction.getAction(id)!.label,
    ];
    expect(names, containsAll(['Say or type', 'Photo', 'Search', 'Scan']));
    s.dispose();
    await a.stop();
  });
}
