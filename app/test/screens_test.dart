import 'dart:io';
import 'dart:math' as math;

import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/secrets.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/core/theme.dart';
import 'package:calolens/core/theme_mode.dart';
import 'package:calolens/main.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:dio/dio.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import 'support.dart';

/// Pumps frames while letting database threads finish. It gives up after a
/// few seconds, so an endless spinner fails a test instead of hanging it.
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
  // The default test font is much wider than real text.
  setUpAll(() async {
    final fonts = p.join(
      Platform.environment['FLUTTER_ROOT']!,
      'bin/cache/artifacts/material_fonts',
    );
    const figtree = 'assets/fonts/Figtree-';
    for (final (family, files) in [
      (
        'Figtree',
        [
          '${figtree}Regular.ttf',
          '${figtree}Medium.ttf',
          '${figtree}SemiBold.ttf',
        ],
      ),
      ('MaterialIcons', [p.join(fonts, 'MaterialIcons-Regular.otf')]),
    ]) {
      final loader = FontLoader(family);
      for (final f in files) {
        loader.addFont(File(f).readAsBytes().then(ByteData.sublistView));
      }
      await loader.load();
    }
  });

  late AppDatabase db;
  late PackDatabase pack;
  late MemorySecrets secrets;

  Future<void> start(
    WidgetTester t, {
    AppSettings settings = const AppSettings(onboarded: true),
    HttpClientAdapter? http,
    double textScale = 1,
    Size size = const Size(360, 760),
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    t.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(t.view.reset);
    addTearDown(t.platformDispatcher.clearAllTestValues);
    db = memoryDb();
    pack = fixturePack();
    secrets = MemorySecrets();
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
          secretsProvider.overrideWithValue(secrets),
          aiHttpAdapterProvider.overrideWithValue(http),
        ],
        child: const CaloLensApp(),
      ),
    );
    await settle(t);
  }

  /// Lets drift close its streams before the test ends.
  Future<void> stop(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await finish(t, db.close());
    await finish(t, pack.close());
  }

  Future<void> see(WidgetTester t, Finder f) async {
    await t.scrollUntilVisible(
      f,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await settle(t);
  }

  testWidgets('type a meal offline, check it, save it', (t) async {
    await start(t);
    await t.tap(find.text('Say or type'));
    await settle(t);
    expect(
      find.text('Matched on this phone. Nothing is sent.'),
      findsOneWidget,
    );
    await t.enterText(find.byType(TextField).first, '2 idli and sambar');
    await settle(t);
    await see(t, find.text('Find foods'));
    await t.tap(find.text('Find foods'));
    await settle(t);
    expect(find.text('Check your meal'), findsOneWidget);
    await see(t, find.text('Save meal'));
    await t.tap(find.text('Save meal'));
    await settle(t);
    expect(find.text('Meal saved'), findsOneWidget);
    final entries = await finish(t, db.select(db.mealEntries).get());
    expect(entries, hasLength(2));
    await stop(t);
  });

  testWidgets('saving waits for a food without a match, and says why', (
    t,
  ) async {
    await start(t);
    await t.tap(find.text('Say or type'));
    await settle(t);
    await t.enterText(find.byType(TextField).first, '2 idli and zzqqxx');
    await settle(t);
    await see(t, find.text('Find foods'));
    await t.tap(find.text('Find foods'));
    await settle(t);
    await t.tap(find.text('Save meal'));
    await settle(t);
    expect(find.textContaining('Choose a food for "zzqqxx"'), findsOneWidget);
    expect(find.text('No match for "zzqqxx"'), findsOneWidget);

    await t.tap(find.text('Remove'));
    await settle(t);
    await t.tap(find.text('Save meal'));
    await settle(t);
    expect(find.text('Meal saved'), findsOneWidget);
    await stop(t);
  });

  testWidgets('an AI provider needs consent, age and a working key', (t) async {
    final http = FakeAi({
      'v2/models': [
        401,
        {'data': <Object>[]},
      ],
    });
    await start(t, settings: const AppSettings(), http: http);
    await see(t, find.text('Use Sarvam AI'));
    await t.tap(find.text('Use Sarvam AI'));
    await settle(t);

    final use = find.widgetWithText(FilledButton, 'Check key and use');
    await see(t, find.text('API key'));
    await t.enterText(find.widgetWithText(TextField, 'API key'), 'my-key');
    await see(t, use);
    expect(t.widget<FilledButton>(use).onPressed, isNull);
    await see(t, find.text('I am 18 or older'));
    await t.tap(find.text('I am 18 or older'));
    await settle(t);
    await see(t, use);
    expect(t.widget<FilledButton>(use).onPressed, isNull);
    await t.tap(find.text('I agree to send this data to Sarvam AI'));
    await settle(t);
    expect(http.calls, 0);

    // A refused key is not saved.
    await see(t, use);
    await t.tap(use);
    await settle(t);
    expect(secrets.values, isEmpty);
    expect(find.textContaining('did not accept the key'), findsOneWidget);

    await see(t, use);
    await t.tap(use);
    await settle(t);
    expect(secrets.values[apiKeyName('sarvam')], 'my-key');
    // The key is nowhere in the database.
    final saved = await finish(t, db.select(db.settings).get());
    for (final s in saved) {
      expect(s.value, isNot(contains('my-key')));
    }
    await stop(t);
  });

  testWidgets('add several foods from search without leaving it', (t) async {
    await start(t);
    await t.tap(find.text('Search'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    expect(find.text('1 food'), findsOneWidget);
    // Ready for the next word.
    final field = t.widget<TextField>(find.byType(TextField));
    expect(field.focusNode!.hasFocus, isTrue);
    expect(field.controller!.selection.textInside('idli'), 'idli');
    await t.enterText(find.byType(TextField), 'sambar');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ss]ambar')).first);
    await settle(t);
    expect(find.text('2 foods'), findsOneWidget);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    expect(find.text('2 foods added'), findsOneWidget);
    expect(await finish(t, db.select(db.mealEntries).get()), hasLength(2));

    // One tap adds the same food again.
    await t.tap(find.bySemanticsLabel('Add a meal'));
    await settle(t);
    expect(find.text('Add again'), findsOneWidget);
    await t.tap(find.textContaining('dli').last);
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), hasLength(2));
    await stop(t);
  });

  testWidgets('swipe a meal away and undo', (t) async {
    await start(t);
    await t.tap(find.text('Search'));
    await settle(t);
    await t.enterText(find.byType(TextField), 'idli');
    await settle(t);
    await t.tap(find.bySemanticsLabel(RegExp('^Add .*[Ii]dli')).first);
    await settle(t);
    await t.tap(find.textContaining('Add to '));
    await settle(t);
    final row = find.byWidgetPredicate(
      (w) => w is Dismissible && w.direction == DismissDirection.endToStart,
    );
    await t.ensureVisible(row);
    await settle(t);
    await t.fling(row, const Offset(-300, 0), 1500);
    await settle(t);
    expect(find.text('Meal deleted'), findsOneWidget);
    expect(await finish(t, db.select(db.meals).get()), isEmpty);
    await t.tap(find.text('Undo'));
    await settle(t);
    expect(await finish(t, db.select(db.meals).get()), hasLength(1));
    expect(row, findsOneWidget);
    await stop(t);
  });

  test('amount steps', () {
    double up(double q, PortionUnit u) => stepAmount(q, u, up: true);
    double down(double q, PortionUnit u) => stepAmount(q, u, up: false);
    expect(up(1, PortionUnit.katori), 1.5);
    expect(up(1.25, PortionUnit.katori), 1.5);
    expect(up(0.25, PortionUnit.katori), 0.5);
    expect(down(1, PortionUnit.katori), 0.5);
    expect(down(0.5, PortionUnit.katori), 0.25);
    expect(down(0.25, PortionUnit.katori), 0.25);
    expect(up(100, PortionUnit.gram), 110);
    expect(up(104, PortionUnit.gram), 110);
    expect(down(104, PortionUnit.gram), 100);
    expect(down(100, PortionUnit.gram), 90);
    expect(down(10, PortionUnit.gram), 10);
  });

  testWidgets('hide-numbers mode shows no calories', (t) async {
    await start(
      t,
      settings: const AppSettings(onboarded: true, hideNumbers: true),
    );
    expect(find.textContaining('kcal'), findsNothing);
    await t.tap(find.text('Trends'));
    await settle(t);
    expect(find.textContaining('kcal'), findsNothing);
    await stop(t);
  });

  testWidgets('every main screen fits a small phone with large text', (
    t,
  ) async {
    await start(t, textScale: 1.6, size: const Size(320, 640));
    expect(t.takeException(), isNull);
    final problems = <String>[];
    for (final path in [
      '/trends',
      '/settings',
      '/speak',
      '/photo',
      '/search',
      '/barcode',
      '/goal',
      '/ai',
      '/ai/sarvam',
      '/ai/custom',
      '/privacy',
      '/backup',
      '/sources',
      '/food/new',
      '/welcome',
    ]) {
      final context = t.element(find.byType(Scaffold).last);
      GoRouter.of(context).go(path);
      await settle(t);
      final e = t.takeException();
      if (e != null) {
        problems.add('$path: ${(e as FlutterError).toStringDeep()}');
      }
    }
    expect(problems.join('\n'), isEmpty);
    await stop(t);
  });

  testWidgets('settings rows do not overlap for screen readers', (t) async {
    final semantics = t.ensureSemantics();
    await start(t);
    GoRouter.of(t.element(find.byType(Scaffold).last)).go('/settings');
    await settle(t);

    final areas = <(String, Rect)>[];
    void visit(SemanticsNode node, Matrix4 to) {
      final m = to.multiplied(node.transform ?? Matrix4.identity());
      if (node.getSemanticsData().hasAction(SemanticsAction.tap)) {
        areas.add((node.label, MatrixUtils.transformRect(m, node.rect)));
      }
      // A switch inside its own row is one control.
      if (node.mergeAllDescendantsIntoThisNode) return;
      node.visitChildren((c) {
        visit(c, m);
        return true;
      });
    }

    visit(
      t.binding.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!,
      Matrix4.identity(),
    );
    expect(areas.length, greaterThan(4));
    for (final (i, a) in areas.indexed) {
      for (final b in areas.skip(i + 1)) {
        final both = a.$2.intersect(b.$2);
        expect(
          both.width > 1 && both.height > 1,
          isFalse,
          reason: '"${a.$1}" overlaps "${b.$1}"',
        );
      }
    }
    semantics.dispose();
    await stop(t);
  });

  testWidgets('main screens have labelled controls of a usable size', (
    t,
  ) async {
    final semantics = t.ensureSemantics();
    await start(t);
    for (final path in ['/', '/settings', '/speak', '/goal', '/ai/sarvam']) {
      GoRouter.of(t.element(find.byType(Scaffold).last)).go(path);
      await settle(t);
      await expectLater(t, meetsGuideline(androidTapTargetGuideline));
      await expectLater(t, meetsGuideline(labeledTapTargetGuideline));
    }
    semantics.dispose();
    await stop(t);
  });

  testWidgets('the theme can be chosen, and is kept', (t) async {
    final dir = Directory.systemTemp.createTempSync('theme');
    final messenger = t.binding.defaultBinaryMessenger;
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    const native = MethodChannel('app.calolens/theme');
    final told = <String>[];
    messenger
      ..setMockMethodCallHandler(paths, (_) async => dir.path)
      ..setMockMethodCallHandler(native, (c) async {
        told.add(File('${dir.path}/theme').readAsStringSync());
        return null;
      });
    addTearDown(() {
      messenger
        ..setMockMethodCallHandler(paths, null)
        ..setMockMethodCallHandler(native, null);
      themeMode.value = ThemeMode.system;
      dir.deleteSync(recursive: true);
    });
    Brightness shown() =>
        Theme.of(t.element(find.byType(Scaffold).last)).brightness;

    await start(t);
    await t.tap(find.text('Settings'));
    await settle(t);
    expect(shown(), Brightness.light);

    await see(t, find.text('Dark'));
    await t.tap(find.text('Dark'));
    await settle(t);
    expect(shown(), Brightness.dark);
    expect(told, ['dark']);

    // A new start reads the choice again.
    themeMode.value = ThemeMode.system;
    await t.runAsync(loadThemeMode);
    expect(themeMode.value, ThemeMode.dark);

    // The choice wins over the phone, until it is automatic again.
    t.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await t.tap(find.text('Light'));
    await settle(t);
    expect(shown(), Brightness.light);
    await t.tap(find.text('Automatic'));
    await settle(t);
    expect(shown(), Brightness.dark);
    expect(told, ['dark', 'light', 'system']);

    // A damaged file must not stop the app.
    File('${dir.path}/theme').writeAsStringSync('?');
    await t.runAsync(loadThemeMode);
    expect(themeMode.value, ThemeMode.system);
    await stop(t);
  });

  test('text colours have enough contrast in both themes', () {
    double contrast(Color a, Color b) {
      final x = a.computeLuminance(), y = b.computeLuminance();
      return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
    }

    for (final brightness in Brightness.values) {
      final theme = buildTheme(brightness), c = theme.colorScheme;
      final p = theme.extension<Palette>()!;
      for (final (name, fg, bg) in [
        ('text', c.onSurface, c.surface),
        ('text on cards', c.onSurface, p.card),
        ('quiet text', c.onSurfaceVariant, c.surface),
        ('quiet text on cards', c.onSurfaceVariant, p.card),
        ('quiet text on controls', c.onSurfaceVariant, p.onCard.control),
        ('quiet text on the sky', c.onSurfaceVariant, p.skyTop),
        ('buttons', c.onPrimary, c.primary),
        ('questions', p.onAsk, p.ask),
        ('titles in questions', c.onSurface, p.ask),
        ('disabled buttons', c.onSurfaceVariant, p.track),
        ('navigation', c.onSurfaceVariant, p.bar.withValues(alpha: 1)),
        ('controls in questions', c.onSurface, p.onCard.control),
        ('plate', c.onSurface, p.plate),
        ('errors', c.error, c.surface),
        ('errors on cards', c.error, p.card),
      ]) {
        expect(
          contrast(fg, bg),
          greaterThanOrEqualTo(4.5),
          reason: '$name, ${brightness.name}',
        );
      }
      for (final bg in [c.surface, p.card, p.plate]) {
        expect(contrast(p.energy, bg), greaterThanOrEqualTo(3));
      }
    }
  });
}
