import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:calolens/core/bootstrap.dart';
import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/settings.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/pictures/food_image.dart';
import 'package:calolens/features/pictures/food_sign.dart';
import 'package:calolens/features/pictures/picture_pack.dart';
import 'package:calolens/features/pictures/pictures.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import 'app_harness.dart';
import 'support.dart';

const _page = 'https://commons.wikimedia.org/wiki/File:Idli.jpg';

String _sha(List<int> b) => '${sha256.convert(b)}';
String _file(List<int> large) => '${_sha(large).substring(0, 16)}.jpg';

/// An index in which every key has the same small picture and one of [large].
String _index(
  List<int> body,
  Map<String, List<int>> large, {
  String page = _page,
}) => jsonEncode({
  'format': 2,
  'size': body.length,
  'sha256': _sha(body),
  'file': 'small-1.bin',
  'pictures': {
    for (final e in large.entries)
      e.key: {
        'name': 'Idli',
        'at': 0,
        'length': body.length,
        'file': _file(e.value),
        'size': e.value.length,
        'author': 'Asha',
        'licence': 'CC BY 4.0',
        'page': page,
      },
  },
});

/// The folder with the pictures. [down] are hosts that do not answer.
FakeWeb _folder(
  Uint8List body,
  Map<String, Uint8List> large, {
  String? index,
  Set<String> down = const {},
}) => FakeWeb((a) {
  if (down.contains(a.host)) return 503;
  final name = a.pathSegments.last;
  if (name == 'index.json') return index ?? _index(body, large);
  if (name == 'small-1.bin') return body;
  for (final l in large.values) {
    if (name == _file(l)) return l;
  }
  return 404;
});

Iterable<String> _asked(FakeWeb web) =>
    web.asked.map((a) => a.pathSegments.last);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(App.loadFont);

  final jpegs = [
    for (final f in Directory('../pictures/v2/large').listSync().take(12))
      (f as File).readAsBytesSync(),
  ];
  final body = jpegs[0];
  final two = {'idli': jpegs[1], 'banana': jpegs[2]};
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

  PicturesNotifier notifier(ProviderContainer c) =>
      c.read(picturesProvider.notifier);
  Pictures state(ProviderContainer c) => c.read(picturesProvider);

  group('the files of the repository', () {
    for (final (where, folder, index) in [
      ('in the app', 'assets/pictures', 'small.json'),
      ('to download', '../pictures/v2', 'index.json'),
    ]) {
      test('the pack $where is whole, and each picture has its maker', () {
        final text = File('$folder/$index').readAsStringSync();
        final body = File('$folder/${PicturePack.describe(text)!.file}')
            .readAsBytesSync();
        expect(PicturePack.matches(text, body), isTrue);
        final pack = PicturePack.read(text, body)!;
        final listed = (jsonDecode(text) as Map)['pictures'] as Map;
        expect(pack.pictures.keys, listed.keys);
        expect(pack.pictures.length, greaterThanOrEqualTo(73));
        for (final p in pack.pictures.values) {
          expect(p.small.sublist(0, 2), [0xff, 0xd8], reason: p.key);
          expect(p.author, isNotEmpty, reason: p.key);
          expect(p.licence, isNotEmpty, reason: p.key);
          final large = File('../pictures/v2/large/${p.file}');
          expect(p.isLarge(large.readAsBytesSync()), isTrue, reason: p.key);
        }
      });
    }

    test('every picture that a food asks for is there', () {
      final foods = sqlite.sqlite3.open(
        'assets/food/core.sqlite',
        mode: sqlite.OpenMode.readOnly,
      );
      addTearDown(foods.close);
      final wanted = {
        for (final r in foods.select(
          'SELECT DISTINCT picture FROM foods WHERE picture IS NOT NULL',
        ))
          r['picture'] as String,
      };
      final index = jsonDecode(
        File('../pictures/v2/index.json').readAsStringSync(),
      ) as Map;
      expect(wanted, isNotEmpty);
      expect((index['pictures'] as Map).keys, containsAll(wanted));
    });
  });

  group('reading a pack', () {
    test('damaged, short and foreign files are refused', () {
      expect(PicturePack.describe('no json'), isNull);
      expect(PicturePack.describe('[]'), isNull);
      expect(PicturePack.describe('{"format":1}'), isNull);
      final index = _index(body, two);
      expect(
        PicturePack.describe(index.replaceAll('small-1.bin', '../x.bin')),
        isNull,
      );
      final changed = Uint8List.fromList(body)..[50] ^= 1;
      expect(PicturePack.matches(index, changed), isFalse);
      expect(PicturePack.read(index, Uint8List.sublistView(body, 1)), isNull);
    });

    test('a credit only opens Wikimedia Commons', () {
      final pack = PicturePack.read(
        _index(body, two, page: 'https://example.com/'),
        body,
      )!;
      expect(pack.pictures, isEmpty);
      expect(creditPage('http://commons.wikimedia.org/x'), isNull);
      expect(creditPage(_page), isNotNull);
    });
  });

  group('the small pictures', () {
    test('come together, and only once', () async {
      final web = _folder(body, two);
      var c = await start(web);
      expect(state(c)['banana']!.author, 'Asha');
      expect(_asked(web), ['index.json', 'small-1.bin']);
      expect(web.asked.first.host, 'cdn.jsdelivr.net');

      // The next start needs no internet.
      final offline = FakeWeb();
      c = await start(offline);
      expect(state(c).fetched!.pictures['banana']!.author, 'Asha');
      expect(offline.asked, isEmpty);
    });

    test('come from GitHub when the first address is down', () async {
      final web = _folder(body, two, down: {'cdn.jsdelivr.net'});
      final c = await start(web);
      expect(state(c)['banana'], isNotNull);
      expect(web.asked.last.host, 'raw.githubusercontent.com');
    });

    test('offline, those inside the app are shown', () async {
      final c = await start(FakeWeb());
      expect(state(c).fetched, isNull);
      expect(state(c)['masala_dosa'], isNotNull);
      expect(state(c)['banana'], isNull);
      expect(await notifier(c).update(now: true), PictureNews.failed);
    });

    test('a damaged download is not kept', () async {
      final c = await start(_folder(body, two, index: _index([1, 2, 3], two)));
      expect(state(c).fetched, isNull);
      expect(File('${dir.path}/pictures/small.json').existsSync(), isFalse);
      expect(state(c)['idli'], isNotNull);
    });

    test('are looked at again after a week, or when asked', () async {
      await start(_folder(body, two));
      final later = DateTime.now().add(const Duration(days: 8));
      final same = _folder(body, two);
      var c = await start(same, now: later);
      expect(_asked(same), ['index.json']);
      expect(await notifier(c).update(now: true), PictureNews.same);

      final fresh = _folder(jpegs[3], two);
      c = await start(fresh, now: later);
      expect(fresh.asked, isEmpty);
      expect(await notifier(c).update(now: true), PictureNews.fresh);
      expect(state(c)['idli']!.small, jpegs[3]);
    });

    test('nothing is sent while the switch is off, until it is on', () async {
      final web = _folder(body, two);
      final c = await start(
        web,
        settings: const AppSettings(foodPictures: false),
      );
      expect(await notifier(c).large(state(c)['idli']!), isNull);
      await notifier(c).getAll();
      expect(web.asked, isEmpty);

      await c
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(foodPictures: true));
      await notifier(c).update();
      expect(_asked(web), ['index.json', 'small-1.bin']);
    });

    test('the files of version 0.8.0 are cleaned up', () async {
      final old = Directory('${dir.path}/pictures/found')
        ..createSync(recursive: true);
      File('${old.path}/x').writeAsBytesSync([1]);
      File('${dir.path}/pictures/dishes.bin').writeAsBytesSync([1]);
      await start(FakeWeb());
      expect(Directory('${dir.path}/pictures').listSync(), isEmpty);
    });
  });

  group('a large picture', () {
    test('comes when its food is opened, and stays', () async {
      final web = _folder(body, two);
      var c = await start(web);
      expect(await notifier(c).large(state(c)['banana']!), two['banana']);
      expect(web.asked, hasLength(3));

      final offline = FakeWeb();
      c = await start(offline);
      expect(await notifier(c).large(state(c)['banana']!), two['banana']);
      expect(await notifier(c).large(state(c)['idli']!), isNull);
    });

    test('is not asked for while the phone works by itself', () async {
      final web = _folder(body, two);
      final c = await start(web, alone: true);
      expect(await notifier(c).large(state(c)['banana']!), isNull);
      expect(web.asked, hasLength(2));
      expect(await c.read(singlePicturesProvider.future), isFalse);
    });

    test('no address has the name or the ID of a food in it', () async {
      final web = _folder(body, two);
      final c = await start(web);
      await notifier(c).large(state(c)['banana']!);
      for (final a in web.asked) {
        expect('$a', isNot(contains('banana')));
        expect(a.query, isEmpty);
      }
    });

    test('is asked for again when the file is damaged', () async {
      var c = await start(_folder(body, two));
      final banana = state(c)['banana']!;
      await notifier(c).large(banana);
      File('${dir.path}/pictures/large/${banana.file}')
          .writeAsBytesSync([1, 2]);
      c = await start(_folder(body, two));
      expect(await notifier(c).large(state(c)['banana']!), two['banana']);
    });
  });

  group('all large pictures', () {
    final many = {for (var i = 1; i < 12; i++) 'food$i': jpegs[i]};

    test('come when asked for, each once, and can go again', () async {
      final web = _folder(body, {...many, 'again': jpegs[1]});
      final c = await start(web);
      expect(state(c).large.total, 11);
      expect(state(c).large.here, 0);
      await notifier(c).getAll();
      final l = state(c).large;
      expect((l.here, l.bytesLeft, state(c).failed), (11, 0, false));
      expect(web.asked, hasLength(13));

      await notifier(c).deleteLarge();
      expect(state(c).large.here, 0);
      expect(Directory('${dir.path}/pictures/large').existsSync(), isFalse);
      expect(state(c)['food3'], isNotNull);
    });

    test('go on after a stop, by themselves at the next start', () async {
      var c = await start(
        _folder(body, many, down: const {}),
        settings: const AppSettings(allPictures: true),
      );
      notifier(c).stop();
      await notifier(c).getAll();
      c.dispose();

      final web = _folder(body, many);
      c = await start(web, settings: const AppSettings(allPictures: true));
      await notifier(c).getAll();
      expect(state(c).large.here, 11);
    });

    test('say so when nothing comes any more', () async {
      final c = await start(_folder(body, many));
      final gone = many.values.map(_file).toSet();
      final broken = await start(
        FakeWeb((a) => gone.contains(a.pathSegments.last) ? 404 : 500),
      );
      await notifier(broken).getAll();
      expect(state(broken).failed, isTrue);
      expect(state(broken).running, isFalse);
      expect(state(c).failed, isFalse);
    });

    test('new ones follow, and replaced ones are deleted', () async {
      const all = AppSettings(allPictures: true);
      var c = await start(_folder(body, two), settings: all);
      await notifier(c).getAll();
      expect(state(c).large.here, 2);

      final next = {'idli': jpegs[1], 'banana': jpegs[5]};
      c = await start(_folder(jpegs[3], next), settings: all);
      await notifier(c).update(now: true);
      await notifier(c).getAll();
      expect(state(c).large.here, 2);
      expect(Directory('${dir.path}/pictures/large').listSync().length, 2);
    });
  });

  group('which picture a food has', () {
    test(
      'an own photo, then a chosen one, then none, then the usual',
      () async {
        final c = await start(FakeWeb());
        final foods = c.read(foodsProvider);
        const id = 'recipe:idli';
        final sub = c.listen(foodImageProvider(id), (_, _) {});
        addTearDown(sub.close);
        Future<FoodImage> look() async {
          for (var i = 0; i < 20; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 5));
          }
          return c.read(foodImageProvider(id));
        }

        await foods.setPicture(id, photo: body);
        expect((await look()).own, body);
        await foods.setPicture(id, picture: 'samosa');
        var now = await look();
        expect((now.own, now.picture?.key), (null, 'samosa'));
        await foods.setPicture(id);
        now = await look();
        expect((now.own, now.picture), (null, null));
        await foods.clearPicture(id);
        // The food list of the tests knows no pictures.
        expect((await look()).own, isNull);
      },
    );
  });

  testWidgets('a dish shows its picture in the list and in its sheet, with '
      'its maker', (t) async {
    final semantics = t.ensureSemantics();
    final app = App(
      t,
      foods: PackDatabase.open(File('assets/food/core.sqlite')),
    );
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
    expect(find.text('Photo credits'), findsOneWidget);
    for (
      var i = 0;
      i < 50 && find.byType(PictureOfFood).evaluate().isEmpty;
      i++
    ) {
      await app.settle();
    }
    await t.scrollUntilVisible(find.text('Idli'), 400);
    expect(find.textContaining('Soumya dey'), findsWidgets);
    await app.stop();
  });
}
