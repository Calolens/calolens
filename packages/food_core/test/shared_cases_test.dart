import 'dart:convert';
import 'dart:io';

import 'package:food_core/food_core.dart';
import 'package:test/test.dart';

/// The food database is indexed by Python and queried by Dart, so both must
/// normalise text the same way.
void main() {
  final file = File('../../tools/food_db_builder/tests/text_cases.json');
  for (final c in jsonDecode(file.readAsStringSync()) as List<Object?>) {
    final m = c! as Map<String, Object?>;
    test('normalises "${m['in']}" like the food builder', () {
      expect(normalise(m['in']! as String), m['normalised']);
      expect(foldSpelling(m['in']! as String), m['folded']);
    });
  }
}
