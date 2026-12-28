import 'dart:io';

import 'package:ai_core/ai_core.dart';
import 'package:test/test.dart';

import '../tool/embed_prompts.dart';

void main() {
  test('generated prompts match /prompts', () {
    expect(File('lib/src/prompts.g.dart').readAsStringSync(), render());
  });

  group('parseMealItems', () {
    test('reads JSON inside a code fence and tidies fields', () {
      final m = parseMealItems('''
Here you go:
```json
{"is_food": true, "notes": "null", "items": [
  {"name": "  masala   dosa ", "local_name": "മസാല ദോശ", "components": ["potato", 3],
   "portion_value": "2", "portion_unit": "piece", "estimated_grams": 240,
   "hidden_fat_likely": true, "calories": 9999}]}
```''');
      expect(m.items.single.name, 'masala dosa');
      expect(m.items.single.localName, 'മസാല ദോശ');
      expect(m.items.single.components, ['potato']);
      expect(m.items.single.portionValue, 2);
      expect(m.items.single.hiddenFatLikely, isTrue);
      expect(m.notes, isNull);
      expect(m.items.single.toJson().containsKey('calories'), isFalse);
    });

    test('drops impossible weights and nameless items', () {
      final m = parseMealItems(
        '{"is_food":true,"items":[{"name":"rice","estimated_grams":50000},'
        '{"name":""},{"name":"dal","estimated_grams":-4},7]}',
      );
      expect(m.items.map((i) => i.name), ['rice', 'dal']);
      expect(m.items.map((i) => i.estimatedGrams), [null, null]);
    });

    test('limits the number of items', () {
      final many = List.filled(50, '{"name":"rice"}').join(',');
      expect(parseMealItems('{"items":[$many]}').items, hasLength(20));
    });

    test('no food is a valid answer', () {
      final m = parseMealItems('{"is_food":false,"items":[],"notes":"a cat"}');
      expect(m.isFood, isFalse);
      expect(m.notes, 'a cat');
    });

    for (final bad in ['', 'sorry', '[]', '{"items": 3}', '{"items":[{}]}']) {
      test('rejects "$bad"', () {
        expect(
          () => parseMealItems(bad),
          throwsA(
            isA<AiException>().having(
              (e) => e.kind,
              'kind',
              AiErrorKind.badResponse,
            ),
          ),
        );
      });
    }
  });

  group('parsePrintedLabel', () {
    String json(String more) =>
        '{"seen":"Per 100 g","readable":true,"basis":"per_100g",'
        '"serving_g":null,"kcal":539,"protein_g":6.8,"carbs_g":53.7,'
        '"sugar_g":null,"fat_g":33$more}';

    test('copies what is printed and leaves out the rest', () {
      final l = parsePrintedLabel(
        json(',"sodium_mg":820,"product":" Aloo  Bhujia ","brand":"null"'),
      );
      expect(l.kcal, 539);
      expect(l.sugar, isNull);
      expect(l.sodiumMg, 820);
      expect(l.product, 'Aloo Bhujia');
      expect(l.brand, isNull);
      expect(l.perServing, isFalse);
    });

    test('knows kilojoules, salt, servings and drinks', () {
      final l = parsePrintedLabel(
        '{"readable":true,"basis":"per_serving","serving_g":30,"kj":2092,'
        '"protein_g":3,"fat_g":7,"salt_g":1.5}',
      );
      expect(l.kcal, closeTo(500, 0.1));
      expect(l.sodiumMg, 600);
      expect(l.perServing, isTrue);
      expect(l.servingGrams, 30);
      expect(parsePrintedLabel(json(',"basis":"per_100ml"')).liquid, isTrue);
    });

    test('drops impossible numbers', () {
      final l = parsePrintedLabel(json(',"sodium_mg":-4,"fiber_g":99999'));
      expect(l.sodiumMg, isNull);
      expect(l.fiber, isNull);
    });

    for (final none in [
      '{"readable":false,"kcal":539,"protein_g":6.8,"fat_g":33}',
      '{"readable":true,"kcal":539}',
    ]) {
      test('finds no table in $none', () {
        expect(
          () => parsePrintedLabel(none),
          throwsA(
            isA<AiException>().having(
              (e) => e.kind,
              'kind',
              AiErrorKind.notFood,
            ),
          ),
        );
      });
    }
  });

  group('parseEstimate', () {
    String json(num kcal, num p, num c, num f, {bool known = true}) =>
        '{"known":$known,"kcal":$kcal,"protein_g":$p,"carbs_g":$c,'
        '"fat_g":$f,"fiber_g":null,"typical_serving_g":120}';

    test('accepts numbers that add up', () {
      expect(parseEstimate(json(150, 5, 20, 5)).servingGrams, 120);
    });
    test('rejects impossible or inconsistent numbers', () {
      for (final bad in [
        json(950, 0, 0, 100),
        json(400, 5, 20, 5),
        json(500, 60, 60, 10),
        json(150, -5, 20, 5),
        json(0, 0, 0, 0, known: false),
      ]) {
        expect(() => parseEstimate(bad), throwsA(isA<AiException>()));
      }
    });
  });

  group('Decision', () {
    const q = ChoiceQuestion('fat', 'How much fat?', {
      'none': 'No fat',
      'lots': 'Lots',
    });

    test('normalises and finds the top option', () {
      final d = Decision.tryParse(q, {'none': 0.2, 'lots': 0.6, 'x': 0.9})!;
      expect(d.top, 'lots');
      expect(d.topProbability, closeTo(0.75, 1e-9));
    });

    test('rejects unusable probabilities', () {
      expect(Decision.tryParse(q, {'none': -1, 'lots': 1}), isNull);
      expect(Decision.tryParse(q, {'none': 'high'}), isNull);
      expect(Decision.tryParse(q, {'other': 1.0}), isNull);
      expect(Decision.tryParse(q, null), isNull);
    });

    test('LLM answers are marked as weaker, bad ones are left out', () {
      const yn = YesNoQuestion('sweet', 'Was sugar added?');
      final ds = parseLlmDecisions(
        '{"fat":{"none":1,"lots":0},"sweet":{"yes":"maybe"}}',
        [q, yn],
      );
      expect(ds.single.questionId, 'fat');
      expect(ds.single.calibrated, isFalse);
    });
  });

  test('summaries: JSON, plain text, and the wrong language', () {
    expect(parseSummary('{"summary": "Idli and sambar."}'), 'Idli and sambar.');
    expect(parseSummary(' Idli and sambar. '), 'Idli and sambar.');
    expect(
      () => parseSummary('{"summary": "..."}'),
      throwsA(isA<AiException>()),
    );
    expect(summaryIsInLanguage('ഇഡ്ഡലി, 200 kcal ഊർജ്ജം', 'Malayalam'), isTrue);
    expect(summaryIsInLanguage('You had idli, 200 kcal', 'Tamil'), isFalse);
    expect(summaryIsInLanguage('You had idli, 200 kcal', 'English'), isTrue);
  });

  group('summaryKeepsNumbers', () {
    const facts = 'Energy 412 kcal. Protein 11.5 g. Day so far 1,240 kcal.';
    test('accepts given numbers in any script', () {
      expect(
        summaryKeepsNumbers('This meal had 412 kcal, 11.5 g protein.', facts),
        isTrue,
      );
      expect(
        summaryKeepsNumbers('ഈ ഭക്ഷണത്തിൽ ൪൧൨ kcal ഉണ്ട്.', facts),
        isTrue,
      );
      expect(summaryKeepsNumbers('आज कुल १२४० kcal, 2 इडली', facts), isTrue);
    });
    test('rejects changed or invented numbers', () {
      expect(summaryKeepsNumbers('About 450 kcal.', facts), isFalse);
      expect(summaryKeepsNumbers('Protein 12 g.', facts), isFalse);
    });
  });
}
