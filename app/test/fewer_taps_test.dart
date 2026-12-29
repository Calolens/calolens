import 'dart:io';

import 'package:calolens/core/diary.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/log/photo_screen.dart';
import 'package:calolens/features/log/speak_screen.dart';
import 'package:calolens/features/scan/scan_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';
import 'support.dart';

Meal meal(
  String id,
  DateTime at,
  List<(String, double)> foods, {
  String slot = 'breakfast',
  double grams = 100,
}) => Meal(
  MealRow(id: id, loggedAt: at, day: dayKey(at), slot: slot, updatedAt: at),
  [
    for (final (i, f) in foods.indexed)
      MealEntryRow(
        id: '$id-$i',
        mealId: id,
        position: i,
        foodId: f.$1,
        foodSource: 'recipe',
        foodName: f.$1,
        grams: grams,
        quantity: 1,
        unit: 'katori',
        origin: 'search',
        basis: 'householdMeasure',
        kcal: f.$2,
        protein: 1,
        carbs: 1,
        fat: 1,
      ),
  ],
);

void main() {
  setUpAll(App.loadFont);

  group('same as yesterday', () {
    // The real day, because the page names its days by the clock of the phone.
    final day = DateTime.now();
    final now = DateTime(day.year, day.month, day.day, 8, 30);
    late DiaryRepository diary;

    Future<App> open(WidgetTester t, {DateTime? at}) async {
      final app = App(t);
      diary = DiaryRepository(app.db);
      await app.finish(
        diary.save(
          meal('old', now.subtract(const Duration(days: 1, minutes: 20)), [
            ('Idli', 120),
            ('Sambar', 90),
          ]),
        ),
      );
      await app.start(clock: () => at ?? now);
      return app;
    }

    testWidgets('one tap in the diary, with undo', (t) async {
      final app = await open(t);
      await app.see(find.text('Same as yesterday'));
      expect(find.text('Same as yesterday'), findsOneWidget);
      // There was only this meal, so nothing else to copy.
      expect(find.textContaining('Copy 1 meal'), findsNothing);
      // Two quick taps are one meal.
      await t.tap(find.text('Same as yesterday'));
      await t.tap(find.text('Same as yesterday'), warnIfMissed: false);
      await app.settle();
      final logged = await app.finish(diary.day(now));
      expect(logged.single.total.kcal, 210);
      expect(logged.single.slot, MealSlot.breakfast);
      // It was eaten now, not yesterday at ten past eight.
      expect(logged.single.row.loggedAt, now);
      expect(find.text('Same as yesterday'), findsNothing);
      await app.tap(find.text('Undo'));
      expect(await app.finish(diary.day(now)), isEmpty);
      await app.see(find.text('Same as yesterday'));
      await app.stop();
    });

    testWidgets('only for the meal of this time of day', (t) async {
      final app = await open(t, at: DateTime(day.year, day.month, day.day, 13));
      expect(find.textContaining('Copy 1 meal'), findsOneWidget);
      await app.see(find.text('Dinner'));
      expect(find.text('Same as yesterday'), findsNothing);
      await app.stop();
    });

    testWidgets('the Log sheet follows the chosen meal', (t) async {
      final app = await open(t);
      await app.tap(find.text('Log'));
      final sheet = find.byType(BottomSheet);
      final same = find.descendant(
        of: sheet,
        matching: find.text('Same as yesterday'),
      );
      expect(same, findsOneWidget);
      await app.tap(find.descendant(of: sheet, matching: find.text('Lunch')));
      expect(same, findsNothing);
      await app.tap(
        find.descendant(of: sheet, matching: find.text('Breakfast')),
      );
      await app.tap(same);
      expect(await app.finish(diary.day(now)), hasLength(1));
      await app.stop();
    });
  });

  group('from outside the app', () {
    const phone = MethodChannel('app.calolens/phone');
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    Map<String, String>? asked;
    late Map<Object?, Object?> ways;
    late Directory temp;

    Future<App> open(WidgetTester t, {AppSettings? settings}) async {
      temp = Directory.systemTemp.createTempSync('calolens_doors');
      final messenger = t.binding.defaultBinaryMessenger;
      messenger
        ..setMockMethodCallHandler(phone, (call) async {
          if (call.method == 'setWays') ways = call.arguments as Map;
          if (call.method != 'takeOpened') return null;
          final what = asked;
          asked = null;
          return what;
        })
        ..setMockMethodCallHandler(paths, (_) async => temp.path);
      addTearDown(() {
        messenger
          ..setMockMethodCallHandler(phone, null)
          ..setMockMethodCallHandler(paths, null);
      });
      final app = App(t);
      await app.start(settings: settings ?? const AppSettings(onboarded: true));
      return app;
    }

    /// The app is running and the phone opens it again.
    Future<void> again(WidgetTester t, Map<String, String> what) async {
      asked = what;
      await t.binding.defaultBinaryMessenger.handlePlatformMessage(
        phone.name,
        phone.codec.encodeMethodCall(const MethodCall('opened')),
        (_) {},
      );
      await settle(t);
    }

    testWidgets('the icon opens each way', (t) async {
      asked = {'way': 'photo'};
      final app = await open(t);
      expect(find.byType(PhotoScreen), findsOneWidget);
      expect(ways, {'photo': 'Photo', 'speak': 'Say or type', 'scan': 'Scan'});
      await again(t, {'way': 'speak'});
      expect(find.byType(SpeakScreen), findsOneWidget);
      expect(find.byType(PhotoScreen), findsNothing);
      await again(t, {'way': 'scan'});
      expect(find.byType(ScanScreen), findsOneWidget);
      await again(t, {'way': 'nonsense'});
      expect(find.byType(ScanScreen), findsNothing);
      await app.stop();
    });

    testWidgets('a shared photo is shown, and its copy deleted', (t) async {
      final app = await open(t);
      final file = File('${temp.path}/shared.photo')
        ..writeAsBytesSync(img.encodeJpg(img.Image(width: 64, height: 48)));
      await again(t, {'photo': file.path});
      final shown = find.byWidgetPredicate(
        (w) => w is Image && (w.image is MemoryImage || w.image is ResizeImage),
      );
      for (var i = 0; i < 40 && shown.evaluate().isEmpty; i++) {
        await settle(t);
      }
      expect(find.byType(PhotoScreen), findsOneWidget);
      expect(find.text('That did not work'), findsNothing);
      expect(shown, findsOneWidget);
      expect(file.existsSync(), isFalse);
      await app.stop();
    });

    testWidgets('a photo that cannot be read says so', (t) async {
      final app = await open(t);
      await again(t, {'photo': ''});
      for (var i = 0; i < 20; i++) {
        await settle(t);
      }
      expect(find.text('That did not work'), findsOneWidget);
      await app.stop();
    });

    testWidgets('waits until the start pages are finished', (t) async {
      asked = {'way': 'speak'};
      final app = await open(t, settings: const AppSettings());
      expect(find.byType(SpeakScreen), findsNothing);
      expect(asked, isNotNull);
      final container = ProviderScope.containerOf(
        t.element(find.byType(Scaffold).last),
      );
      await app.finish(
        container
            .read(settingsProvider.notifier)
            .change((s) => s.copyWith(onboarded: true)),
      );
      await settle(t);
      await settle(t);
      expect(find.byType(SpeakScreen), findsOneWidget);
      await app.stop();
    });
  });
}
