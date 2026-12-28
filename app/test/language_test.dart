import 'dart:convert';
import 'dart:io';

import 'package:ai_core/ai_core.dart' show SarvamProvider;
import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/language.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/core/text.dart';
import 'package:calolens/features/log/draft.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:calolens/main.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import 'support.dart';

Map<String, Object?> _texts(String code) =>
    jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
        as Map<String, Object?>;

/// The placeholders of the English text that [text] has too.
Set<String> _filled(Map<String, Object?> english, String key, Object? text) => {
  for (final name
      in ((english['@$key'] as Map?)?['placeholders'] as Map? ?? {}).keys)
    if (RegExp('\\{$name[,}]').hasMatch('$text')) '$name',
};

/// Lets database threads finish.
Future<void> settle(WidgetTester t) async {
  for (var i = 0, quiet = 0; i < 150 && quiet < 4; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await t.pump(const Duration(milliseconds: 100));
    quiet = t.binding.hasScheduledFrame ? 0 : quiet + 1;
  }
}

/// Waits for database work started inside the test's fake clock.
Future<T> finish<T>(WidgetTester t, Future<T> work) async {
  var done = false;
  work.whenComplete(() => done = true).ignore();
  for (var i = 0; i < 100 && !done; i++) {
    await settle(t);
  }
  expect(done, isTrue, reason: 'The database did not answer.');
  return work;
}

void main() {
  group('the language files', () {
    final all = _texts('en');
    final english = {...all}..removeWhere((k, _) => k.startsWith('@'));

    test('are there for each language in the list', () {
      expect(appLanguages, hasLength(23));
      expect(
        {for (final a in appLanguages) a.code},
        {for (final l in AppLocalizations.supportedLocales) l.languageCode},
      );
    });

    for (final a in appLanguages) {
      test('${a.english} has every text, with the same placeholders', () {
        final texts = _texts(a.code)..removeWhere((k, _) => k.startsWith('@'));
        expect(texts.keys.toSet(), english.keys.toSet());
        for (final MapEntry(:key, :value) in texts.entries) {
          expect('$value'.trim(), isNotEmpty, reason: key);
          expect(
            _filled(all, key, value),
            _filled(all, key, english[key]),
            reason: key,
          );
        }
      });
    }

    test('name each of our dishes', () async {
      final pack = PackDatabase.open(File('assets/food/core.sqlite'));
      addTearDown(pack.close);
      final dishes = await pack
          .customSelect("select id, name from foods where id like 'recipe:%'")
          .get();
      expect(dishes, hasLength(76));
      for (final a in appLanguages) {
        final l = lookupAppLocalizations(a.locale);
        for (final d in dishes) {
          final name = l.dishName(d.read<String>('id').substring(7));
          expect(name, isNotEmpty, reason: '${d.data} in ${a.english}');
        }
      }
    });
  });

  testWidgets('dates can be told apart in every language', (t) async {
    for (final a in appLanguages) {
      await t.pumpWidget(
        MaterialApp(
          locale: a.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: localizationDelegates,
          home: Builder(builder: (context) => Text(context.l.today)),
        ),
      );
      await t.pump();
      expect(t.takeException(), isNull, reason: a.english);
      for (final form in ['MMMM', 'MMM']) {
        final names = {
          for (var m = 1; m <= 12; m++)
            DateFormat(form, a.code).format(DateTime(2026, m)),
        };
        expect(names, hasLength(12), reason: '$form in ${a.english}');
      }
      for (final form in ['EEEE', 'EEE']) {
        final names = {
          for (var d = 1; d <= 7; d++)
            DateFormat(form, a.code).format(DateTime(2026, 12, d)),
        };
        expect(names, hasLength(7), reason: '$form in ${a.english}');
      }
      // Numbers are written with 0 to 9 everywhere in the app.
      final all = DateFormat('EEE d MMM', a.code).format(DateTime(2026, 12, 8));
      expect(all, contains('8'), reason: a.english);
      final l = lookupAppLocalizations(a.locale);
      expect(l.time(DateTime(2026, 12, 8, 13, 5)), contains('05'));
    }
  });

  group('settings', () {
    test('of an earlier version follow the phone', () {
      final s = AppSettings.fromMap({'onboarded': '1', 'language': 'en-IN'});
      expect(s.appLanguage, isNull);
      expect(s.language, isNull);
      // A chosen summary language stays.
      expect(AppSettings.fromMap({'language': 'ml-IN'}).language, 'ml-IN');
    });

    test('keep both languages', () {
      final s = const AppSettings().inLanguage('ta', summaries: 'hi-IN');
      final back = AppSettings.fromMap(s.toMap());
      expect((back.appLanguage, back.language), ('ta', 'hi-IN'));
      final english = const AppSettings().inLanguage('ta', summaries: 'en-IN');
      expect(AppSettings.fromMap(english.toMap()).language, 'en-IN');
    });

    test('have a summary in each language that the voice speaks', () {
      expect({
        for (final a in appLanguages) ?a.summaries,
      }, SarvamProvider.summaryLanguages.keys.toSet());
    });
  });

  group('the app', () {
    late AppDatabase db;
    late PackDatabase pack;

    Future<ProviderContainer> start(
      WidgetTester t,
      AppSettings settings, {
      List<Locale> phone = const [Locale('en', 'IN')],
      Size size = const Size(360, 760),
      double textScale = 1,
    }) async {
      t.view.physicalSize = size;
      t.platformDispatcher.textScaleFactorTestValue = textScale;
      t.view.devicePixelRatio = 1;
      t.platformDispatcher.localesTestValue = phone;
      addTearDown(t.view.reset);
      addTearDown(t.platformDispatcher.clearAllTestValues);
      db = memoryDb();
      pack = fixturePack();
      final idli = await finish(
        t,
        FoodRepository(db, pack).byId('recipe:idli'),
      );
      await finish(
        t,
        DiaryRepository(db).save(
          MealDraft.empty(DateTime.now(), MealSlot.lunch)
              .copyWith(
                items: [
                  DraftItem.pick(idli!, idli.defaultPortion, Origin.search),
                ],
              )
              .toMeal(),
        ),
      );
      await t.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            appDataProvider.overrideWithValue(
              AppData(
                db: db,
                pack: pack,
                settings: settings,
                dir: Directory.systemTemp,
              ),
            ),
            secretsProvider.overrideWithValue(MemorySecrets()),
            aiHttpAdapterProvider.overrideWithValue(null),
          ],
          child: const CaloLensApp(),
        ),
      );
      await settle(t);
      return ProviderScope.containerOf(t.element(find.byType(CaloLensApp)));
    }

    Future<void> stop(WidgetTester t) async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
      await finish(t, db.close());
      await finish(t, pack.close());
    }

    Future<void> open(WidgetTester t, String page) async {
      GoRouter.of(t.element(find.byType(Scaffold).last)).push(page).ignore();
      await settle(t);
    }

    testWidgets('follows the phone, also for the summary', (t) async {
      final app = await start(
        t,
        const AppSettings(onboarded: true),
        phone: const [Locale('fr'), Locale('ml', 'IN'), Locale('en')],
      );
      final l = lookupAppLocalizations(const Locale('ml'));
      expect(find.text(l.diary), findsWidgets);
      await t.scrollUntilVisible(
        find.text(l.dishName('idli')),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(app.read(summaryLanguageProvider), 'ml-IN');
      t.platformDispatcher.localesTestValue = const [Locale('ta', 'IN')];
      await settle(t);
      final tamil = lookupAppLocalizations(const Locale('ta'));
      expect(find.text(tamil.diary), findsWidgets);
      expect(app.read(summaryLanguageProvider), 'ta-IN');
      await stop(t);
    });

    testWidgets('large Tamil filters of the exercises are not cut off', (
      t,
    ) async {
      await start(
        t,
        const AppSettings(onboarded: true, appLanguage: 'ta'),
        size: const Size(320, 640),
        textScale: 1.6,
      );
      await open(t, '/exercises');
      final cut = [
        for (final e
            in find
                .descendant(
                  of: find.byType(ChoiceChip),
                  matching: find.byType(RichText),
                )
                .evaluate())
          if (e.renderObject! case final RenderParagraph p
              when p.didExceedMaxLines ||
                  !p.softWrap &&
                      p.getMaxIntrinsicWidth(double.infinity) >
                          p.size.width + 0.5)
            p.text.toPlainText(),
      ];
      expect(find.byType(ChoiceChip), findsWidgets);
      expect(cut, isEmpty);
      await stop(t);
    });

    testWidgets('changes with one tap, and the summary with it', (t) async {
      final app = await start(t, const AppSettings(onboarded: true));
      await open(t, '/language');
      expect(find.text('App language'), findsOneWidget);
      // The languages stand in the order of their English names.
      await t.tap(find.text('বাংলা'));
      await settle(t);
      final l = lookupAppLocalizations(const Locale('bn'));
      expect(find.text(l.appLanguage), findsOneWidget);
      expect(app.read(settingsProvider).appLanguage, 'bn');
      expect(app.read(summaryLanguageProvider), 'bn-IN');
      // There are no summaries in Bodo, so they stay as they are and say so.
      await t.tap(find.text('बर’'));
      await settle(t);
      final bodo = lookupAppLocalizations(const Locale('brx'));
      expect(find.text(bodo.appLanguage), findsOneWidget);
      expect(app.read(summaryLanguageProvider), 'bn-IN');
      expect(
        find.textContaining(bodo.languageSummaryStays('বাংলা')),
        findsOneWidget,
      );
      expect(find.text(bodo.languageBeta), findsWidgets);
      await stop(t);
    });

    testWidgets('goes from right to left in Urdu', (t) async {
      await start(t, const AppSettings(onboarded: true, appLanguage: 'ur'));
      final diary = t.element(find.byType(Scaffold).last);
      expect(Directionality.of(diary), TextDirection.rtl);
      // The first tab is on the right.
      final l = lookupAppLocalizations(const Locale('ur'));
      expect(
        t.getCenter(find.text(l.diary).last).dx,
        greaterThan(t.getCenter(find.text(l.settings).last).dx),
      );
      await stop(t);
    });

    for (final a in appLanguages) {
      testWidgets('shows its main pages in ${a.english}', (t) async {
        await start(t, AppSettings(onboarded: true, appLanguage: a.code));
        final l = lookupAppLocalizations(a.locale);
        for (final page in [
          '/language',
          '/goal',
          '/engine',
          '/how',
          '/backup',
          '/search',
          '/speak',
        ]) {
          await open(t, page);
          _onlyTooWide(t, '$page in ${a.english}');
        }
        expect(find.text(l.findFoods), findsWidgets);
        await stop(t);
      });
    }
  });

  testWidgets('the chosen part stands out on its side, also in Urdu', (
    t,
  ) async {
    for (final way in TextDirection.values) {
      await t.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: way,
            child: Scaffold(
              body: Segments<int>(
                options: const [(1, 'One'), (2, 'Two')],
                value: 1,
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
      final slider = find.descendant(
        of: find.byType(Segments<int>),
        matching: find.byType(FractionallySizedBox),
      );
      expect(
        t.getRect(slider).contains(t.getCenter(find.text('One'))),
        isTrue,
        reason: '$way',
      );
    }
  });
}

/// The test phone has no letters of these scripts and draws a wide box for each
/// sign, so a text can be too wide here. Nothing else may go wrong.
void _onlyTooWide(WidgetTester t, String page) {
  for (Object? e = t.takeException(); e != null; e = t.takeException()) {
    expect('$e', contains('overflowed'), reason: page);
  }
}
