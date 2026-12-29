import 'package:calolens/core/language.dart';
import 'package:calolens/core/text.dart';
import 'package:calolens/core/theme.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:calolens/widgets/time_wheels.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

void main() {
  setUpAll(App.loadFont);
  tearDown(() => clock24 = false);

  Future<List<int>> show(
    WidgetTester t,
    int minutes, {
    String language = 'en',
    double scale = 1,
    double width = 288,
  }) async {
    final told = <int>[];
    await t.pumpWidget(
      MaterialApp(
        theme: appTheme,
        locale: Locale(language),
        localizationsDelegates: localizationDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Scaffold(
            body: Center(
              child: SizedBox(
                width: width,
                child: TimeWheels(minutes: minutes, onChanged: told.add),
              ),
            ),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    return told;
  }

  final wheels = find.byType(ListWheelScrollView);

  testWidgets('the half of the day keeps the hour', (t) async {
    final told = await show(t, 13 * 60 + 30);
    await t.drag(wheels.at(2), const Offset(0, 60));
    await t.pumpAndSettle(const Duration(milliseconds: 100));
    await t.pump(const Duration(milliseconds: 400));
    expect(told, [60 + 30]);
  });

  testWidgets('a phone with 24 hours has two wheels', (t) async {
    clock24 = true;
    final told = await show(t, 23 * 60 + 55);
    expect(wheels, findsNWidgets(2));
    expect(find.text('23'), findsWidgets);
    // After the last hour comes the first, on the same day.
    await t.drag(wheels.first, const Offset(0, -45));
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 400));
    expect(told, [55]);
  });

  testWidgets('an odd learned time stays until it is changed', (t) async {
    final told = await show(t, 8 * 60 + 47);
    expect(find.text('47'), findsWidgets);
    await t.pump(const Duration(seconds: 1));
    expect(told, isEmpty);
  });

  testWidgets('a screen reader raises and lowers each wheel', (t) async {
    final handle = t.ensureSemantics();
    final told = await show(t, 9 * 60);
    final hour = find.bySemanticsLabel('Hour');
    expect(t.getSemantics(hour).value, '9');
    t.semantics.increase(find.semantics.byLabel('Hour'));
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 400));
    expect(told, [10 * 60]);
    expect(t.getSemantics(hour).value, '10');
    handle.dispose();
  });

  testWidgets('it fits in every language, small and large', (t) async {
    for (final l in AppLocalizations.supportedLocales) {
      await show(t, 13 * 60 + 30, language: l.languageCode, scale: 2);
      expect(t.takeException(), isNull, reason: '$l');
    }
  });
}
