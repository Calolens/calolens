import 'dart:convert';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/icons.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/food/barcode.dart';
import 'package:calolens/widgets/common.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';
import 'support.dart';

/// The pages where someone looks at the food data and changes it.
void main() {
  setUpAll(App.loadFont);

  AppSettings settings(WidgetTester t) =>
      ProviderScope.containerOf(t.element(find.byType(Scaffold).last))
          .read(settingsProvider);

  testWidgets('sources can be switched off and put in another order', (
    t,
  ) async {
    final app = App(t);
    await app.start();
    await app.push('/database');
    expect(find.text('130'), findsOneWidget);
    expect(find.text('Always on, always first\n0 foods'), findsOneWidget);
    Finder inRow(Finder f) => find.descendant(
      of: find.byKey(const ValueKey(FoodSource.usda)),
      matching: f,
    );
    await app.see(find.text('USDA food data'));
    await app.tap(inRow(find.byIcon(AppIcons.up)));
    expect('${settings(t).foodSources}', 'recipe,usda,uk,off');
    // The row moved up, out of sight.
    await t.drag(find.text('Packaged foods'), const Offset(0, 300));
    await app.settle();
    await app.tap(inRow(find.byType(Switch)));
    expect(settings(t).foodSources.has(FoodSource.usda), isFalse);
    await app.see(find.text('Fibre'));
    await app.tap(find.text('Sodium'));
    await app.tap(find.text('Fibre'));
    expect(settings(t).nutrients, contains(Extra.sodium));
    expect(settings(t).nutrients, isNot(contains(Extra.fiber)));
    await app.push('/database/foods');
    expect(find.text('78 foods'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the list can be searched, filtered and narrowed', (t) async {
    final app = App(t);
    await app.start();
    await app.push('/database/foods');
    expect(find.text('130 foods'), findsOneWidget);

    await t.enterText(find.byType(TextField), 'paratha');
    await app.settle();
    expect(find.text('Plain paratha'), findsOneWidget);
    expect(find.text('Naan'), findsNothing);
    await t.enterText(find.byType(TextField), 'zzz');
    await app.settle();
    expect(find.text('Nothing here'), findsOneWidget);
    await app.tap(find.byTooltip('Clear'));

    await app.tap(find.text('Filter'));
    await app.tap(find.text('Roti and dosa').last);
    await app.see(find.textContaining(RegExp(r'^Show \d+ foods$')));
    await app.tap(find.textContaining(RegExp(r'^Show \d+ foods$')));
    expect(find.text('1 filter'), findsOneWidget);
    expect(find.text('130 foods'), findsNothing);
    expect(find.text('Aloo paratha'), findsOneWidget);
    expect(find.text('Aloo gobi'), findsNothing);

    await app.tap(find.text('Yours'));
    expect(find.text('Nothing here'), findsOneWidget);
    await app.tap(find.text('Clear filters'));
    expect(find.text('Filter'), findsOneWidget);
    expect(find.text('Add your own food'), findsOneWidget);
    await app.stop();
  });

  testWidgets('two foods with one name show where they come from', (t) async {
    final app = App(t);
    await app.finish(
      FoodRepository(app.db, app.pack).saveCustom(
        name: 'Naan',
        per100g: const Nutrients(kcal: 300, protein: 9, carbs: 50, fat: 7),
        servings: const [],
      ),
    );
    await app.start();
    await app.push('/database/foods');
    await t.enterText(find.byType(TextField), 'naan');
    await app.settle();
    expect(find.text('Naan'), findsNWidgets(2));
    expect(find.textContaining('Indian dishes'), findsOneWidget);
    expect(find.textContaining('Your foods'), findsOneWidget);
    await t.enterText(find.byType(TextField), 'paratha');
    await app.settle();
    expect(find.textContaining('Indian dishes'), findsNothing);
    await app.stop();
  });

  testWidgets('a hidden food leaves the list and comes back', (t) async {
    final app = App(t);
    await app.start();
    await app.push('/database/foods');
    await t.enterText(find.byType(TextField), 'naan');
    await app.settle();
    await app.tap(find.text('Naan'));
    await app.tapText('Hide');
    expect(find.text('Hidden. Logged meals stay.'), findsOneWidget);
    await app.tap(find.byType(BackCircle).last);
    expect(find.text('Nothing here'), findsOneWidget);
    await t.ensureVisible(find.text('Hidden'));
    await app.settle();
    await app.tap(find.text('Hidden'));
    await app.tap(find.text('Naan'));
    await app.tapText('Show again');
    await app.tap(find.byType(BackCircle).last);
    expect(find.text('Nothing here'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a changed food can update old meals, and go back', (t) async {
    final app = App(t);
    final repo = FoodRepository(app.db, app.pack);
    final diary = DiaryRepository(app.db);
    await app.start();
    final naan = (await app.finish(repo.byId('recipe:naan')))!;
    final now = DateTime.now(), n = calculate(naan, 200);
    await app.finish(
      diary.save(
        Meal(
          MealRow(
            id: 'old',
            loggedAt: now,
            day: dayKey(now),
            slot: 'lunch',
            updatedAt: now,
          ),
          [
            MealEntryRow(
              id: 'e',
              mealId: 'old',
              position: 0,
              foodId: naan.id,
              foodSource: 'recipe',
              foodName: naan.name,
              grams: 200,
              quantity: 200,
              unit: 'gram',
              origin: 'search',
              basis: 'weighed',
              kcal: n.kcal,
              protein: n.protein,
              carbs: n.carbs,
              fat: n.fat,
            ),
          ],
        ),
      ),
    );
    Future<double> kcal() async =>
        (await app.finish(app.db.select(app.db.mealEntries).get())).single.kcal;
    final before = await kcal();

    await app.push('/food/recipe%3Anaan');
    await app.tap(find.text('Edit food'));
    // The numbers of a listed food are for 100 g, ready to compare.
    expect(find.text('115.6'), findsOneWidget);
    await t.enterText(find.widgetWithText(TextField, '115.6'), '300');
    await app.tap(find.text('Save food'));
    expect(find.text('Edited'), findsOneWidget);
    expect(find.text('1 old meal has other numbers.'), findsOneWidget);
    expect(await kcal(), before);
    await app.tap(find.text('Update'));
    expect(await kcal(), closeTo(600, 0.5));
    await app.tap(find.text('Undo'));
    expect(await kcal(), before);

    await app.tapText('Back to the original');
    expect(find.text('Edited'), findsNothing);
    expect((await app.finish(repo.byId('recipe:naan')))!.per100g.kcal, 115.64);
    await app.stop();
  });

  group('packaged foods', () {
    Map<String, Object?> product(
      String code,
      String name, [
      Object? fat = 14,
    ]) => {
      'code': code,
      'product_name': name,
      'brands': 'Brand',
      'nutriments': {
        'energy-kcal_100g': 440,
        'proteins_100g': 9,
        'carbohydrates_100g': 70,
        'fat_100g': fat,
      },
    };

    /// The app with a pretended Open Food Facts.
    Future<(App, FakeWeb)> open(
      WidgetTester t,
      Object? Function() reply,
    ) async {
      final app = App(t), web = FakeWeb((_) => reply());
      app.more = [
        productLookupProvider.overrideWith(
          (ref) => ProductLookup(ref, dio: web.dio),
        ),
      ];
      await app.start();
      await app.push('/search?q=noodles&logs=1');
      return (app, web);
    }

    testWidgets('are searched only after a tap, and kept once used', (t) async {
      final (app, web) = await open(
        t,
        () => jsonEncode({
          'products': [
            product('8901234567890', 'Masala noodles'),
            product('8901234567891', 'Masala noodles'),
            product('8901234567892', 'No values', null),
            product('x', 'No barcode'),
          ],
        }),
      );
      expect(web.asked, isEmpty);
      await app.tapText('Search packaged foods online');
      // India has too few, so the world was asked too.
      expect(
        [for (final u in web.asked) u.host],
        ['in.openfoodfacts.org', 'world.openfoodfacts.org'],
      );
      expect(web.asked.first.queryParameters['search_terms'], 'noodles');
      expect(find.textContaining('Masala noodles'), findsOneWidget);
      expect(find.textContaining('No values'), findsNothing);
      expect(
        await app.finish(app.db.select(app.db.offProducts).get()),
        isEmpty,
      );
      await app.tap(find.textContaining('Masala noodles'));
      await app.tap(find.textContaining('Add to').last);
      final kept = await app.finish(app.db.select(app.db.offProducts).get());
      expect(kept.single.barcode, '8901234567890');
      await app.stop();
    });

    testWidgets('ask only India when that is enough', (t) async {
      final (app, web) = await open(
        t,
        () => jsonEncode({
          'products': [
            for (var i = 0; i < 4; i++) product('890123456789$i', 'Noodles $i'),
          ],
        }),
      );
      await app.tapText('Search packaged foods online');
      expect(web.asked.single.host, 'in.openfoodfacts.org');
      expect(find.textContaining('Noodles 3'), findsOneWidget);
      await app.stop();
    });

    testWidgets('say when there are none, or too many searches', (t) async {
      Object? reply = jsonEncode({'products': <Object>[]});
      final (app, _) = await open(t, () => reply);
      await app.tapText('Search packaged foods online');
      expect(
        find.text('Open Food Facts has no complete product for “noodles”.'),
        findsOneWidget,
      );
      reply = 503;
      await t.enterText(find.byType(TextField), 'biscuit zz');
      await app.settle();
      await app.tapText('Search packaged foods online');
      expect(find.textContaining('too many searches'), findsOneWidget);
      reply = null;
      await app.tapText('Try again');
      expect(find.text('No internet'), findsNothing);
      expect(find.textContaining('too many searches'), findsNothing);
      await app.stop();
    });

    testWidgets('are not offered when the switch is off', (t) async {
      final app = App(t);
      await app.start(
        settings: const AppSettings(onboarded: true, barcodeLookup: false),
      );
      await app.push('/search?q=noodles&logs=1');
      expect(find.text('Search packaged foods online'), findsNothing);
      await app.stop();
    });
  });
}
