import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/pictures/food_sign.dart';
import 'package:calolens/features/pictures/picture_pack.dart';
import 'package:calolens/features/pictures/pictures.dart';
import 'package:calolens/features/pictures/wikipedia.dart';
import 'package:crypto/crypto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import 'app_harness.dart';
import 'support.dart';

const _page = 'https://commons.wikimedia.org/wiki/File:Idli.jpg';

String _index(List<int> body, {String page = _page}) => jsonEncode({
  'format': 1,
  'size': body.length,
  'sha256': '${sha256.convert(body)}',
  'pictures': {
    'idli': {
      'at': 0,
      'length': body.length,
      'author': 'Asha',
      'licence': 'CC BY 4.0',
      'page': page,
    },
  },
});

/// Our folder on GitHub with one picture in it.
FakeWeb _github(Uint8List body, {String? index}) => FakeWeb(
  (a) => switch (a.pathSegments.last) {
    'index.json' => index ?? _index(body),
    'dishes.bin' => body,
    _ => 404,
  },
);

/// Wikipedia with one article, and its picture.
FakeWeb _wikipedia({
  String title = 'Banana',
  String about = 'Elongated, edible fruit',
}) => FakeWeb((a) {
  if (a.host == 'raw.githubusercontent.com') return 404;
  if (a.host == 'en.wikipedia.org') {
    return jsonEncode({
      'query': {
        'pages': {
          '1': {
            'index': 1,
            'title': title,
            'description': about,
            'pageimage': 'Bananas.jpg',
          },
        },
      },
    });
  }
  if (a.host == 'commons.wikimedia.org') {
    return jsonEncode({
      'query': {
        'pages': {
          '2': {
            'imageinfo': [
              {
                'thumburl': 'https://upload.wikimedia.org/330px-Bananas.jpg',
                'descriptionurl':
                    'https://commons.wikimedia.org/wiki/File:Bananas.jpg',
                'extmetadata': {
                  'Artist': {'value': '<a href="x">Ravi &amp; Co</a>'},
                  'LicenseShortName': {'value': 'CC BY-SA 4.0'},
                },
              },
            ],
          },
        },
      },
    });
  }
  return File('../pictures/dishes/idli.jpg').readAsBytesSync();
});

Food _food(String id, String name, FoodSource source) => Food(
  id: id,
  source: source,
  name: name,
  per100g: const Nutrients(kcal: 90, protein: 1, carbs: 20, fat: 0),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(App.loadFont);

  final body = File('../pictures/dishes/idli.jpg').readAsBytesSync();
  late Directory dir;
  late AppDatabase db;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('calolens_pictures');
    db = memoryDb();
  });
  tearDown(() async {
    await db.close();
    dir.deleteSync(recursive: true);
  });

  /// The app as after a start, with [web] as the internet.
  Future<ProviderContainer> start(
    FakeWeb web, {
    AppSettings settings = const AppSettings(),
    DateTime? now,
    bool alone = false,
  }) async {
    final c = ProviderContainer(
      overrides: [
        appDataProvider.overrideWithValue(
          AppData(db: db, pack: fixturePack(), settings: settings, dir: dir),
        ),
        pictureHttpProvider.overrideWithValue(web.dio),
        receiversProvider.overrideWith(
          (_) => [
            if (!alone)
              const ProviderSetup(
                vendor: AiVendor.sarvam,
                hasKey: true,
                models: {},
              ),
          ],
        ),
        if (now != null) clockProvider.overrideWithValue(() => now),
      ],
    );
    addTearDown(c.dispose);
    c.read(picturesProvider);
    await c.read(picturesProvider.notifier).update();
    return c;
  }

  group('the files of the repository', () {
    for (final (name, folder) in [
      ('small', 'assets/dishes'),
      ('sharp', '../pictures/v1'),
    ]) {
      test('the $name pack is whole, and each picture has its maker', () {
        final index = File('$folder/index.json').readAsStringSync();
        final body = File('$folder/dishes.bin').readAsBytesSync();
        expect(PicturePack.matches(index, body), isTrue);
        final pack = PicturePack.read(index, body)!;
        expect(pack.all.length, greaterThanOrEqualTo(73));
        for (final e in pack.all) {
          expect(isPicture(e.value.bytes), isTrue, reason: e.key);
          expect(e.value.author, isNotEmpty, reason: e.key);
          expect(e.value.licence, isNotEmpty, reason: e.key);
        }
      });
    }

    test('every picture belongs to a dish of the food list', () {
      final foods = sqlite.sqlite3.open(
        'assets/food/core.sqlite',
        mode: sqlite.OpenMode.readOnly,
      );
      addTearDown(foods.close);
      final ids = {
        for (final r in foods.select(
          "SELECT id FROM foods WHERE source = 'recipe'",
        ))
          r['id'] as String,
      };
      final pack = PicturePack.read(
        File('assets/dishes/index.json').readAsStringSync(),
        File('assets/dishes/dishes.bin').readAsBytesSync(),
      )!;
      expect(ids, containsAll(pack.all.map((e) => e.key)));
    });
  });

  group('reading a pack', () {
    test('damaged, short and foreign files are refused', () {
      expect(PicturePack.describe('no json'), isNull);
      expect(PicturePack.describe('[]'), isNull);
      expect(PicturePack.describe('{"format":2}'), isNull);
      final changed = Uint8List.fromList(body)..[50] ^= 1;
      expect(PicturePack.matches(_index(body), changed), isFalse);
      expect(
        PicturePack.read(_index(body), Uint8List.sublistView(body, 1)),
        isNull,
      );
    });

    test('a credit only opens Wikimedia Commons', () {
      final pack = PicturePack.read(
        _index(body, page: 'https://example.com/'),
        body,
      )!;
      expect(pack.all, isEmpty);
      expect(creditPage('http://commons.wikimedia.org/x'), isNull);
      expect(creditPage(_page), isNotNull);
    });
  });

  group('downloading', () {
    test('all dishes come at once, and only once', () async {
      final web = _github(body);
      var c = await start(web);
      expect(c.read(picturesProvider).of('recipe:idli')!.author, 'Asha');
      expect(web.asked, hasLength(2));

      // The next start needs no internet.
      final offline = FakeWeb();
      c = await start(offline);
      expect(c.read(picturesProvider).sharp!['recipe:idli']!.author, 'Asha');
      expect(offline.asked, isEmpty);
    });

    test('offline, the small pictures of the app are shown', () async {
      final c = await start(FakeWeb());
      final all = c.read(picturesProvider);
      expect(all.sharp, isNull);
      expect(all.of('recipe:masala_dosa'), isNotNull);
      expect(all.of('usda:1'), isNull);
    });

    test('a damaged download is not kept', () async {
      final c = await start(_github(body, index: _index([1, 2, 3])));
      expect(c.read(picturesProvider).sharp, isNull);
      expect(File('${dir.path}/pictures/index.json').existsSync(), isFalse);
      expect(c.read(picturesProvider).of('recipe:idli'), isNotNull);
    });

    test('after a week only the index is asked for, and new pictures replace '
        'the old', () async {
      await start(_github(body));
      final later = DateTime.now().add(const Duration(days: 8));
      final same = _github(body);
      await start(same, now: later);
      expect(same.asked, hasLength(1));

      final other = File('../pictures/dishes/dosa.jpg').readAsBytesSync();
      final fresh = _github(other);
      final c = await start(fresh, now: later.add(const Duration(days: 8)));
      expect(fresh.asked, hasLength(2));
      expect(c.read(picturesProvider).of('recipe:idli')!.bytes, other);
    });

    test('nothing is sent while the switch is off, until it is on', () async {
      final web = _github(body);
      final c = await start(
        web,
        settings: const AppSettings(foodPictures: false),
      );
      await c
          .read(picturesProvider.notifier)
          .look(_food('usda:1', 'Bananas, raw', FoodSource.usda));
      expect(web.asked, isEmpty);
      expect(c.read(picturesProvider).of('recipe:idli'), isNotNull);

      await c
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(foodPictures: true));
      await c.read(picturesProvider.notifier).update();
      expect(web.asked, hasLength(2));
    });
  });

  group('Wikipedia', () {
    final banana = _food('usda:1', 'Bananas, raw', FoodSource.usda);

    test('a food without a picture gets one, which is kept', () async {
      var c = await start(_wikipedia());
      await c.read(picturesProvider.notifier).look(banana);
      final found = c.read(picturesProvider).of('usda:1')!;
      expect(found.author, 'Ravi & Co');
      expect(found.licence, 'CC BY-SA 4.0');

      final offline = FakeWeb();
      c = await start(offline);
      expect(c.read(picturesProvider).of('usda:1')!.author, 'Ravi & Co');
      await c.read(picturesProvider.notifier).look(banana);
      expect(offline.asked.where((a) => a.host.contains('wiki')), isEmpty);
    });

    test('only the name goes out, without an amount or a meal', () async {
      final web = _wikipedia();
      final c = await start(web);
      await c.read(picturesProvider.notifier).look(banana);
      final search = web.asked.firstWhere((a) => a.host == 'en.wikipedia.org');
      expect(search.queryParameters['titles'], 'bananas');
    });

    test('no name goes out while the phone works by itself', () async {
      final web = _wikipedia();
      final c = await start(web, alone: true);
      await c.read(picturesProvider.notifier).look(banana);
      expect(web.asked.where((a) => a.host.contains('wiki')), isEmpty);
      expect(await c.read(namesToWikipediaProvider.future), isFalse);
    });

    test('own foods, products and estimates are never looked up', () async {
      final web = _wikipedia();
      final c = await start(web);
      for (final source in [
        FoodSource.user,
        FoodSource.off,
        FoodSource.aiEstimate,
      ]) {
        await c
            .read(picturesProvider.notifier)
            .look(_food('$source', 'Banana', source));
      }
      // Our own picture is there already.
      await c
          .read(picturesProvider.notifier)
          .look(_food('recipe:idli', 'Idli', FoodSource.recipe));
      expect(web.asked.where((a) => a.host.contains('wiki')), isEmpty);
    });

    test('no picture that fits is remembered, a failure is not', () async {
      final bird = _wikipedia(title: 'Banana', about: 'Species of bird');
      var c = await start(bird);
      await c.read(picturesProvider.notifier).look(banana);
      expect(c.read(picturesProvider).of('usda:1'), isNull);
      final again = _wikipedia();
      c = await start(again);
      await c.read(picturesProvider.notifier).look(banana);
      expect(again.asked.where((a) => a.host.contains('wiki')), isEmpty);

      final apple = _food('usda:2', 'Banana', FoodSource.usda);
      c = await start(FakeWeb());
      await c.read(picturesProvider.notifier).look(apple);
      c = await start(_wikipedia());
      await c.read(picturesProvider.notifier).look(apple);
      expect(c.read(picturesProvider).of('usda:2'), isNotNull);
    });

    test('what is looked for', () {
      for (final (food, words) in [
        ('Bananas, raw', 'bananas'),
        ('Cheese, cheddar', 'cheddar cheese'),
        ('Nuts, almonds', 'almonds'),
        ('Beans, kidney, red, cooked', 'kidney beans'),
        ('Yogurt (plain), whole milk', 'yogurt'),
        ('Fish, raw', ''),
        ('Potatoes, french fried', ''),
        ('Tea, bubble', ''),
        ('Muffin, English', ''),
        ('Fast foods, nachos', ''),
        ('Bagels, plain, toasted', 'bagels'),
        ('Tomatoes, sun-dried', ''),
        ('', ''),
      ]) {
        expect(searchWords(food), words, reason: food);
      }
    });

    test('which article fits', () {
      bool ok(String food, String title, String about) =>
          fits(food, searchWords(food), title, about);
      expect(ok('Bananas, raw', 'Banana', 'Edible fruit'), isTrue);
      expect(ok('Tomatoes, raw', 'Tomato', 'Edible berry'), isTrue);
      expect(ok('Nuts, almonds', 'Almond', 'Species of nut'), isTrue);
      expect(ok('Cheese, cheddar', 'Cheddar cheese', 'A cheese'), isTrue);
      expect(ok('Cheese, cheddar', 'Cheddar', 'Hard cheese'), isTrue);
      expect(ok('Cheese, cheddar', 'Cheddar', 'Village in England'), isFalse);
      expect(ok('Flour, sorghum', 'Sorghum', 'Species of grain'), isFalse);
      expect(ok('Wendys', 'Wendys', 'Fast food chain'), isFalse);
      expect(ok('White rice, cooked', 'Rice', 'Cereal grain'), isFalse);
      expect(ok('Chicken, roasted', 'Chicken', 'Domesticated bird'), isFalse);
      expect(ok('Bananas, raw', 'Banana bread', 'Type of bread'), isFalse);
      expect(ok('Butter, salted', 'Peanut butter', 'Food spread'), isFalse);
    });
  });

  testWidgets('a dish shows its picture in the list and in its sheet, with '
      'its maker', (t) async {
    final semantics = t.ensureSemantics();
    final app = App(t);
    await app.start();
    await app.push('/search');
    await t.enterText(find.byType(TextField), 'idli');
    await app.settle();
    expect(find.byType(FoodSign), findsWidgets);
    await app.tap(find.text('Idli').first);
    expect(find.byType(CreditedPicture), findsOneWidget);
    expect(find.text('Photo: Soumya dey, CC BY-SA 3.0'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Photo: Soumya dey, CC BY-SA 3.0'),
      findsOneWidget,
    );
    semantics.dispose();
    await app.stop();
  });

  testWidgets('the credits name each picture', (t) async {
    final app = App(t);
    await app.start();
    await app.push('/sources/pictures');
    expect(find.text('Who took the food photos'), findsOneWidget);
    for (var i = 0; i < 50 && find.byType(FoodSign).evaluate().isEmpty; i++) {
      await app.settle();
    }
    await app.see(find.text('Idli'));
    expect(find.textContaining('Soumya dey'), findsWidgets);
    await app.stop();
  });
}
