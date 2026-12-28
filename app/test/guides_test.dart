import 'dart:io';

import 'package:calolens/features/guides/guide.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  final foods = sqlite3.open(
    'assets/food/core.sqlite',
    mode: OpenMode.readOnly,
  );
  tearDownAll(foods.close);

  Guide read(String code, GuideId id) => Guide.parse(
    File('assets/guides/$code/${id.name}.txt').readAsStringSync(),
  );

  for (final id in GuideId.values) {
    group(id.name, () {
      for (final code in guideLanguages) {
        test('$code is complete and its foods exist', () {
          final guide = read(code, id);
          expect(guide.key, isNotEmpty);
          expect(guide.studies, isNotEmpty);
          for (final s in guide.studies) {
            expect(s.page.isScheme('https'), isTrue, reason: '${s.page}');
            expect(s.found, isNotEmpty);
          }
          for (final part in guide.parts) {
            switch (part) {
              case GuideFoods(:final rows):
                expect(rows, isNotEmpty);
                for (final r in rows) {
                  expect(
                    foods.select('SELECT 1 FROM foods WHERE id = ?', [r.id]),
                    isNotEmpty,
                    reason: r.id,
                  );
                }
              case GuideDrawing(:final art, :final words):
                expect(words, hasLength(art == GuideArt.average ? 3 : 6));
              default:
            }
          }
          expect(
            File('assets/guides/$code/${id.name}.txt').readAsStringSync(),
            isNot(matches(RegExp('\u2014|--'))),
          );
        });
      }

      // A number that differs between two languages is a mistake in one.
      test('says the same in every language', () {
        final en = read('en', id);
        for (final code in guideLanguages.where((c) => c != 'en')) {
          final other = read(code, id);
          expect(
            other.parts.map((p) => p.runtimeType),
            en.parts.map((p) => p.runtimeType),
          );
          expect(
            other.studies.map((s) => s.page),
            en.studies.map((s) => s.page),
          );
          for (final (i, p) in en.parts.indexed) {
            switch ((p, other.parts[i])) {
              case (final GuideFoods a, final GuideFoods b):
                expect(b.value, a.value);
                expect(
                  b.rows.map((r) => (r.id, r.grams)),
                  a.rows.map((r) => (r.id, r.grams)),
                );
              case (final GuideBars a, final GuideBars b):
                expect(b.rows.map((r) => r.value), a.rows.map((r) => r.value));
              case (final GuideSteps a, final GuideSteps b):
                expect(b.steps, hasLength(a.steps.length));
              case _:
            }
          }
        }
      });
    });
  }

  test('an unknown sign is an error', () {
    expect(() => Guide.parse(':table x'), throwsFormatException);
  });
}
