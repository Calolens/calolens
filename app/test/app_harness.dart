import 'dart:io';

import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/pictures/pictures.dart';
import 'package:calolens/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'support.dart';

/// The whole app with an empty diary, for tests of its pages.
class App {
  App(this.t, {PackDatabase? foods}) : pack = foods ?? fixturePack();

  final WidgetTester t;
  final db = memoryDb();

  /// A few foods, unless a test needs the real list.
  final PackDatabase pack;

  /// Offline unless a test says otherwise.
  var web = FakeWeb();

  /// Other parts that a test puts in place of the real ones.
  List<Override> more = const [];

  /// The default test font is much wider than real text.
  static Future<void> loadFont() async {
    final loader = FontLoader('SpaceGrotesk');
    for (final w in ['Medium', 'SemiBold']) {
      loader.addFont(
        File('assets/fonts/SpaceGrotesk-$w.ttf')
            .readAsBytes()
            .then(ByteData.sublistView),
      );
    }
    await loader.load();
  }

  Future<void> start({
    AppSettings settings = const AppSettings(onboarded: true),
    Size size = const Size(360, 760),
    double textScale = 1,
    DateTime Function()? clock,
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    t.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(t.view.reset);
    addTearDown(t.platformDispatcher.clearAllTestValues);
    await show(settings, clock);
  }

  /// Shows the app from its beginning, as after a new start.
  Future<void> show(AppSettings settings, [DateTime Function()? clock]) async {
    await t.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        retry: (_, _) => null,
        overrides: [
          appDataProvider.overrideWithValue(
            AppData(
              db: db,
              pack: pack,
              settings: settings,
              dir: Directory.systemTemp.createTempSync('calolens_test'),
            ),
          ),
          secretsProvider.overrideWithValue(MemorySecrets()),
          pictureHttpProvider.overrideWithValue(web.dio),
          ...more,
          if (clock != null) clockProvider.overrideWithValue(clock),
        ],
        child: const CaloLensApp(),
      ),
    );
    await settle();
  }

  /// Pumps frames while letting database threads finish. It gives up after a
  /// few seconds, so an endless spinner fails a test instead of hanging it.
  Future<void> settle() async {
    for (var i = 0, quiet = 0; i < 150 && quiet < 4; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await t.pump(const Duration(milliseconds: 100));
      quiet = t.binding.hasScheduledFrame ? 0 : quiet + 1;
    }
  }

  /// Waits for database work started inside the test's fake clock.
  Future<T> finish<T>(Future<T> work) async {
    var done = false;
    work.whenComplete(() => done = true).ignore();
    for (var i = 0; i < 100 && !done; i++) {
      await settle();
    }
    expect(done, isTrue, reason: 'The database did not answer.');
    return work;
  }

  /// Lets drift close its streams before the test ends.
  Future<void> stop() async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await finish(db.close());
    await finish(pack.close());
  }

  Future<void> push(String path) async {
    GoRouter.of(t.element(find.byType(Scaffold).last)).push(path).ignore();
    await settle();
  }

  Future<void> see(Finder f) async {
    await t.scrollUntilVisible(
      f,
      150,
      // Not a text field, which scrolls sideways.
      scrollable: find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .hitTestable()
          .first,
    );
    await settle();
  }

  /// Waits for what a slow answer of the food table brings.
  Future<void> wait(Finder f) async {
    for (var i = 0; i < 100 && f.evaluate().isEmpty; i++) {
      await settle();
    }
    expect(f, findsWidgets);
  }

  Future<void> tap(Finder f) async {
    await t.tap(f);
    await settle();
  }

  /// Scrolls to the text and taps it.
  Future<void> tapText(String text) async {
    if (find.text(text).hitTestable().evaluate().isEmpty) {
      await see(find.text(text));
    }
    await tap(find.text(text).last);
  }
}
