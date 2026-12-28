import 'dart:io';

import 'package:calolens/core/units.dart';
import 'package:calolens/core/text.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:calolens/widgets/number_row.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l = lookupAppLocalizations(const Locale('en'));

  test('amounts go there and back', () {
    for (final m in Measure.values) {
      for (final u in Units.values) {
        for (final v in [0.0, 0.7, 28.35, 154.3, 2000.0]) {
          expect(u.read(m, u.show(m, v)), closeTo(v, 1e-9));
        }
      }
    }
    // Known pairs.
    expect(Units.us.show(Measure.weight, 70), closeTo(154.32, 0.01));
    expect(Units.us.show(Measure.length, 170.18), closeTo(67, 0.001));
    expect(Units.us.show(Measure.food, 100), closeTo(3.527, 0.001));
    expect(Units.us.show(Measure.drink, 250), closeTo(8.454, 0.001));
  });

  test('foods and weights are written in the chosen units', () {
    expect(l.weightOf(Units.metric, 70), '70.0 kg');
    expect(l.weightOf(Units.us, 70), '154.3 lb');
    expect(l.measured(Units.us, Measure.length, 85), '33.5 in');
    String food(Units u, double q, PortionUnit p, [double? g]) =>
        l.portion(u, q, p, g ?? q);
    expect(food(Units.metric, 120, PortionUnit.gram), '120 g');
    expect(food(Units.us, 120, PortionUnit.gram), '4.2 oz');
    expect(food(Units.us, 250, PortionUnit.ml), '8.5 fl oz');
    expect(food(Units.us, 2, PortionUnit.piece, 80), '2 pieces, 2.8 oz');
    expect(food(Units.us, 1, PortionUnit.gram), '0.04 oz');
  });

  group('a number field', () {
    NumberEntry weight(double? kg) => NumberEntry(
      example: 65,
      min: 25,
      max: 400,
      step: 0.5,
      measure: Measure.weight,
      usStep: 1,
      initial: kg,
    );

    test('keeps the exact number while nobody types', () {
      final e = weight(70)..units = Units.us;
      expect(e.text.text, '154.3');
      expect(e.own, 70);
      expect(e.stored, '70.0');
      e.units = Units.metric;
      expect((e.text.text, e.own), ('70', 70));
    });

    test('reads what is typed in its units', () {
      final e = weight(null)..units = Units.us;
      expect((e.missing, e.own, e.shownExample), (true, null, 143));
      e.text.text = '150';
      expect(e.own, closeTo(68.04, 0.01));
      e.text.text = '54';
      expect(e.own, isNull);
      expect((e.shownMin, e.shownMax), (56, 881));
      e.text.text = '56';
      expect(e.own, isNotNull);
      e.text.text = '881';
      expect(e.own, isNotNull);
    });

    test('steps by whole pounds and stops at the ends', () {
      final e = weight(70)..units = Units.us;
      expect(e.move(up: true), isTrue);
      expect(e.text.text, '155');
      e.move(up: false);
      expect(e.text.text, '154');
      e.text.text = '881';
      expect(e.move(up: true), isFalse);
      e.text.text = '56';
      expect(e.move(up: false), isFalse);
      expect(e.own, isNotNull);
    });
  });

  test('ounces step by halves, and by tenths below one', () {
    double up(double q) => stepOunces(q, up: true);
    double down(double q) => stepOunces(q, up: false);
    expect(up(3.527), closeTo(4, 1e-9));
    expect(down(3.527), closeTo(3.5, 1e-9));
    expect(up(0.3), closeTo(0.4, 1e-9));
    expect(up(0.9), closeTo(1, 1e-9));
    expect(up(1), closeTo(1.5, 1e-9));
    expect(down(1.5), closeTo(1, 1e-9));
    expect(down(1), closeTo(0.9, 1e-9));
  });

  // A page that writes a unit itself would show it to everyone.
  test('no page writes kg, cm or ml itself', () {
    final own = RegExp(r"""['"\}\s](kg|cm|ml)['"]""");
    final found = [
      for (final f in Directory('lib').listSync(recursive: true))
        if (f is File &&
            f.path.endsWith('.dart') &&
            !f.path.contains('l10n') &&
            !f.path.endsWith('.g.dart') &&
            !f.path.endsWith('core/units.dart') &&
            // "ml" is also Malayalam.
            !f.path.endsWith('core/language.dart'))
          for (final line in f.readAsLinesSync())
            // A line that chooses between the two is fine.
            if (own.hasMatch(line) &&
                !line.contains('Units.us') &&
                !line.trimLeft().startsWith('//'))
              '${f.path}: ${line.trim()}',
    ];
    expect(found, isEmpty);
  });
}
