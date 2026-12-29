import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:calolens/core/ai_log.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/diary.dart';
import 'package:calolens/core/foods.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/log/analyser.dart';
import 'package:calolens/features/log/draft.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';

import 'support.dart';

void main() {
  late AppDatabase db;
  late PackDatabase pack;
  late MealAnalyser analyser;
  final day = DateTime(2026, 12, 25);

  setUp(() {
    db = memoryDb();
    pack = fixturePack();
    analyser = MealAnalyser(FoodRepository(db, pack), AiLog(db));
  });
  tearDown(() async {
    await db.close();
    await pack.close();
  });

  ActiveAi sarvam(FakeAi http) => ActiveAi(
    SarvamProvider(apiKey: 'test-key', adapter: http),
    ProviderSetup(
      vendor: AiVendor.sarvam,
      hasKey: true,
      models: SarvamProvider.defaultModels,
      consented: true,
    ),
    'Sarvam AI',
  );

  test('offline text is matched on the phone', () async {
    final d = await analyser.offlineText(
      '2 idli, 1 katori sambar and dragonfruit surprise',
      day,
      MealSlot.breakfast,
    );
    expect(d.sentTo, isEmpty);
    // The unknown food comes first.
    expect(d.items.first.food, isNull);
    expect(d.items.any((i) => i.food == null), isTrue);
    // The diary keeps the order in which the foods were said.
    final known = d.copyWith(
      items: [
        for (final i in d.items.reversed)
          if (i.food != null) i,
      ],
    );
    expect(
      [for (final e in known.toMeal().entries) e.foodId],
      ['recipe:idli', 'recipe:sambar'],
    );
    final idli = d.items.firstWhere((i) => i.food?.id == 'recipe:idli');
    expect(idli.portion.grams, 80);
    expect(idli.doubts, isEmpty);
    final sambar = d.items.firstWhere((i) => i.food?.id == 'recipe:sambar');
    expect(sambar.portion.grams, 150);
    expect(await db.select(db.aiRuns).get(), isEmpty);
  });

  group('oil in typed and spoken meals', () {
    Future<DraftItem> sambar(Map<String, Object?> answers) async {
      final http = FakeAi({
        'v2/chat/completions': [
          chat({
            'items': [item('Sambar', value: 1, unit: 'katori')],
          }),
        ],
        'v2/systemone': [
          {
            'answers': {
              'food_0': choice({'c0': 0.95, 'none': 0.05}),
              ...answers,
            },
          },
        ],
      });
      final d = await analyser.aiText(
        sarvam(http),
        sarvam(http),
        'sambar',
        day,
        MealSlot.lunch,
        spoken: false,
      );
      final sent = http.sent('v2/systemone')['questions']! as Map;
      expect((sent['fat_0'] as Map)['criteria'], contains('unsaid'));
      return d.items.single;
    }

    test('is the usual amount when nobody mentioned it', () async {
      for (final a in [
        {
          'fat_0': choice({'unsaid': 0.9, 'none': 0.1}),
        },
        // Not sure enough to go against the recipe.
        {
          'fat_0': choice({'unsaid': 0.4, 'none': 0.6}),
        },
        <String, Object?>{},
      ]) {
        final i = await sambar(a);
        expect(i.fat, FatLevel.normal);
        expect(i.doubts, isEmpty);
      }
    });

    test('follows what the user said', () async {
      final i = await sambar({
        'fat_0': choice({'unsaid': 0.05, 'none': 0.95}),
      });
      expect(i.fat, FatLevel.none);
      expect(i.doubts, isEmpty);
    });

    test('is the usual amount without a provider', () async {
      final d = await analyser.offlineText('sambar', day, MealSlot.lunch);
      expect(d.items.single.fat, FatLevel.normal);
      expect(d.items.single.doubts, isNot(contains(Doubt.fat)));
    });
  });

  group('a count without a measure', () {
    // With the real foods, because their first measures are the difficulty.
    late PackDatabase real;
    setUp(() {
      real = PackDatabase.open(File('assets/food/core.sqlite'));
      analyser = MealAnalyser(FoodRepository(db, real), AiLog(db));
    });
    tearDown(() => real.close());

    Future<DraftItem> typed(String text) async {
      final d = await analyser.offlineText(text, day, MealSlot.snack);
      return d.items.single;
    }

    Future<DraftItem> named(
      String name,
      double value,
      String? unit,
      double? grams,
    ) async {
      final http = FakeAi({
        'v2/chat/completions': [
          chat({
            'is_food': true,
            'notes': null,
            'items': [item(name, value: value, unit: unit, grams: grams)],
          }),
        ],
        'v2/systemone': [
          {
            'answers': {
              'food_0': choice({'c0': 0.97, 'none': 0.03}),
            },
          },
        ],
      });
      final ai = sarvam(http);
      final d = await analyser.aiText(ai, ai, name, day, MealSlot.snack);
      return d.items.single;
    }

    test('ten almonds are not ten servings', () async {
      for (final i in [
        await typed('10 almonds'),
        await named('almonds', 10, null, 12),
        await named('almonds', 10, 'almonds', 12),
      ]) {
        expect(i.portion.grams, inInclusiveRange(10, 15));
        expect(i.doubts, contains(Doubt.amount));
      }
      final fries = await typed('10 fries');
      expect(fries.portion.grams, lessThan(200));
      expect(fries.doubts, contains(Doubt.amount));
    });

    test('a measure that the app does not know goes by the weight', () async {
      final packet = await named('biscuits', 1, 'packet', 80);
      expect(packet.portion.grams, 80);
      expect(packet.doubts, contains(Doubt.amount));
      // A handful of nuts is about the serving in the table.
      final handful = await named('almonds', 1, 'handful', 30);
      expect(handful.portion.grams, 28);
      expect(handful.doubts, isEmpty);
    });

    test('is not asked about where it is clear', () async {
      for (final (text, grams) in [
        ('2 idli', 80.0),
        ('10 grapes', 70.0),
        ('2 beer', 720.0),
        ('1.5 roti', 60.0),
      ]) {
        final i = await typed(text);
        expect(i.portion.grams, grams, reason: text);
        expect(i.doubts, isEmpty, reason: text);
      }
      final roti = await named('roti', 2, 'roti', 80);
      expect(roti.portion.grams, 80);
      expect(roti.doubts, isEmpty);
    });

    test('an absurd amount is asked about', () async {
      final i = await named('rice', 10, 'plate', 2500);
      expect(i.doubts, contains(Doubt.amount));
    });
  });

  test('a stray letter is not matched to a food', () async {
    final d = await analyser.offlineText('2 idli and f', day, MealSlot.lunch);
    expect(d.items.map((i) => i.food?.id), [null, 'recipe:idli']);
  });

  test('spoken text: Prism picks and unsure answers are flagged', () async {
    final http = FakeAi({
      'v2/chat/completions': [
        chat({
          'is_food': true,
          'notes': null,
          'items': [
            item('idli', value: 2, unit: 'piece'),
            item('masala dosa crispy', value: 1, unit: 'piece'),
          ],
        }),
      ],
      'v2/systemone': [
        {
          'answers': {
            'food_0': choice({'c0': 0.95, 'none': 0.05}),
            'food_1': choice({'c0': 0.55, 'c1': 0.45}),
            'fat_1': choice({'unsaid': 0.1, 'lots': 0.9}),
          },
        },
      ],
    });
    final d = await analyser.aiText(
      sarvam(http),
      sarvam(http),
      'രണ്ട് ഇഡ്ഡലി, മസാല ദോശ',
      day,
      MealSlot.breakfast,
      spoken: true,
    );
    // The unsure item is first.
    expect(d.items.first.food!.id, 'recipe:masala_dosa');
    expect(d.items.first.doubts, {Doubt.food});
    expect(d.items.first.fat, FatLevel.lots);
    expect(d.items.last.food!.id, 'recipe:idli');
    expect(d.items.last.doubts, isEmpty);
    expect(d.items.last.origin, Origin.voice);
    expect(d.sentTo, {'Sarvam AI'});
    final runs = await db.select(db.aiRuns).get();
    expect(runs.map((r) => r.kind), containsAll(['text', 'decide']));
    expect(runs.every((r) => r.success), isTrue);
  });

  test(
    'photo: Clef sees the photo, amounts and hidden food are asked',
    () async {
      final http = FakeAi({
        'v2/chat/completions': [
          chat({
            'is_food': true,
            'notes': null,
            'items': [item('sambar', grams: 160)],
          }),
        ],
        'v2/systemone': [
          {
            'answers': {
              'food_0': choice({'c0': 0.97, 'none': 0.03}),
              'amount_0': choice({'2': 0.9, '1': 0.1}),
              'fat_0': choice({'2': 0.5, '1': 0.5}),
              'hidden': {'noul': 0.7},
            },
          },
        ],
      });
      final d = await analyser.aiPhoto(
        sarvam(http),
        sarvam(http),
        ImageInput(Uint8List.fromList([1, 2, 3])),
        day,
        MealSlot.lunch,
      );
      expect(http.sent('v2/systemone')['images'], hasLength(1));
      final i = d.items.single;
      expect(i.portion.quantity, 1);
      expect(i.portion.unit, PortionUnit.katori);
      expect(i.doubts, containsAll([Doubt.hidden]));
      expect(i.doubts, isNot(contains(Doubt.food)));
      expect(i.basis, PortionBasis.photo);
      // Answering clears the question and changes the basis.
      final fixed = i.withPortion(
        Portion.resolve(2, PortionUnit.katori, i.food!.servings),
      );
      expect(fixed.doubts, isNot(contains(Doubt.hidden)));
      expect(fixed.basis, PortionBasis.householdMeasure);
    },
  );

  test('a photo weight far from the chosen amount is questioned', () async {
    final http = FakeAi({
      'v2/chat/completions': [
        chat({
          'is_food': true,
          'notes': null,
          'items': [item('sambar', grams: 600)],
        }),
      ],
      'v2/systemone': [
        {
          'answers': {
            'food_0': choice({'c0': 1.0}),
            'amount_0': choice({'2': 1.0}),
          },
        },
      ],
    });
    final d = await analyser.aiPhoto(
      sarvam(http),
      sarvam(http),
      ImageInput(Uint8List(3)),
      day,
      MealSlot.lunch,
    );
    expect(d.items.single.doubts, contains(Doubt.amount));
  });

  test('an unmatched food keeps the weight the AI saw', () async {
    final http = FakeAi({
      'v2/chat/completions': [
        chat({
          'is_food': true,
          'items': [item('zzgunpowder', value: 1, unit: 'bowl', grams: 50)],
          'notes': null,
        }),
      ],
      'v2/systemone': [
        {'error': 'unavailable'},
      ],
    });
    final d = await analyser.aiPhoto(
      sarvam(http),
      sarvam(http),
      ImageInput(Uint8List(8)),
      day,
      MealSlot.lunch,
    );
    final i = d.items.single;
    expect(i.food, isNull);
    expect(i.portion.grams, 50);
    const own = Food(
      id: 'custom:1',
      source: FoodSource.user,
      name: 'Gunpowder',
      per100g: Nutrients(kcal: 310, protein: 12, carbs: 18, fat: 14),
      servings: [Serving(PortionUnit.serving, 15)],
    );
    expect(i.withFood(own).portion.grams, 50);
  });

  test(
    'a food named exactly is only asked about when the model differs',
    () async {
      Future<DraftItem> ask(Map<String, double> answer) async {
        final http = FakeAi({
          'v2/chat/completions': [
            chat({
              'is_food': true,
              'notes': null,
              'items': [item('idli', value: 2, unit: 'piece')],
            }),
          ],
          'v2/systemone': [
            {
              'answers': {'food_0': choice(answer)},
            },
          ],
        });
        final d = await analyser.aiText(
          sarvam(http),
          sarvam(http),
          '2 idli',
          day,
          MealSlot.breakfast,
        );
        return d.items.single;
      }

      final agrees = await ask({'c0': 0.55, 'none': 0.45});
      expect(agrees.food!.id, 'recipe:idli');
      expect(agrees.doubts, isEmpty);
      final differs = await ask({'c0': 0.45, 'none': 0.55});
      expect(differs.food!.id, 'recipe:idli');
      expect(differs.doubts, {Doubt.food});
      final names = [for (final o in agrees.options) o.name.toLowerCase()];
      expect(names.toSet().length, names.length);
    },
  );

  test('when decisions fail, rules pick and the failure is recorded', () async {
    final http = FakeAi({
      'v2/chat/completions': [
        chat({
          'is_food': true,
          'notes': null,
          'items': [item('sambar', value: 1, unit: 'katori')],
        }),
      ],
      'v2/systemone': [503],
    });
    final d = await analyser.aiText(
      sarvam(http),
      sarvam(http),
      'sambar',
      day,
      MealSlot.lunch,
    );
    expect(d.decisionsFailed, isTrue);
    expect(d.items.single.food!.id, 'recipe:sambar');
    final failed = (await db.select(db.aiRuns).get())
        .where((r) => !r.success)
        .single;
    expect(failed.rawResponse, 'server');
    expect(jsonEncode(failed.toJson()), isNot(contains('test-key')));
  });

  test('"none of these" leaves the item for the user', () async {
    final http = FakeAi({
      'v2/chat/completions': [
        chat({
          'is_food': true,
          'notes': null,
          'items': [item('sambar', value: 1, unit: 'katori')],
        }),
      ],
      'v2/systemone': [
        {
          'answers': {
            'food_0': choice({'c0': 0.1, 'none': 0.9}),
          },
        },
      ],
    });
    final d = await analyser.aiText(
      sarvam(http),
      sarvam(http),
      'x',
      day,
      MealSlot.lunch,
    );
    expect(d.items.single.food, isNull);
    expect(d.items.any((i) => i.food == null), isTrue);
  });

  test('a saved meal opens again with the same numbers', () async {
    final foods = FoodRepository(db, pack), diary = DiaryRepository(db);
    final d = await analyser.offlineText('2 idli', day, MealSlot.lunch);
    await diary.save(d.toMeal());
    final meal = (await diary.day(day)).single;
    final entry = meal.entries.single;
    final again = DraftItem.saved(entry, await foods.byId(entry.foodId));
    expect(again.nutrients.kcal, entry.kcal);
    // Without the food, the saved numbers stand in.
    final orphan = DraftItem.saved(entry, null);
    final half = orphan.withPortion(
      Portion.resolve(1, PortionUnit.piece, orphan.food!.servings),
    );
    expect(half.nutrients.kcal, closeTo(entry.kcal / 2, 0.01));
  });
}

Map<String, Object?> item(
  String name, {
  double? value,
  String? unit,
  double? grams,
}) => {
  'name': name,
  'local_name': null,
  'cuisine': null,
  'components': <String>[],
  'cooking_method': null,
  'portion_value': value,
  'portion_unit': unit,
  'estimated_grams': grams,
  'hidden_fat_likely': false,
};

Map<String, Object?> chat(Object content) => {
  'choices': [
    {
      'message': {'content': content is String ? content : jsonEncode(content)},
      'finish_reason': 'stop',
    },
  ],
  'usage': {'prompt_tokens': 100, 'completion_tokens': 50},
};

Map<String, Object?> choice(Map<String, double> p) => {'probabilities': p};
