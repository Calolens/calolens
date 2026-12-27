import 'dart:convert';
import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/core/icons.dart';
import 'package:calolens/core/signs.dart';
import 'package:calolens/core/state.dart';
import 'package:calolens/features/quick_match/quick_match.dart';
import 'package:calolens/l10n/app_localizations_en.dart';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart' show CancelToken;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart' show FoodKind;
import 'package:image/image.dart' as img;

/// All but 19.5 MB arrive, then the phone is full.
class _FullPhone extends QuickMatchModel {
  @override
  Future<void> fetch(File part, CancelToken cancel) async {
    (await part.open(mode: FileMode.write))
      ..truncateSync(quickMatchBytes - 19500000)
      ..closeSync();
    throw const FileSystemException('', '', OSError('', 28));
  }
}

/// Guards the food database that ships in the app.
void main() {
  test('the shipped food database is real and matches its checksum', () {
    final m = jsonDecode(
      File('assets/food/manifest.json').readAsStringSync(),
    ) as Map<String, Object?>;
    expect(
      m['version'],
      isNot('FIXTURE'),
      reason: 'The test database has made-up numbers and must never ship.',
    );
    final file = File('assets/food/core.sqlite').readAsBytesSync();
    expect(sha256.convert(file).toString(), m['sha256']);
  });

  test('every dish of our own has a sign, few other foods have none', () async {
    final pack = PackDatabase.open(File('assets/food/core.sqlite'));
    addTearDown(pack.close);
    final rows = await pack
        .customSelect('SELECT source, name FROM foods')
        .get();
    final none = [
      for (final r in rows)
        if (foodSign(r.read('name')) == AppIcons.food) r.read<String>('source'),
    ];
    expect(none, isNot(contains('recipe')));
    expect(none.length / rows.length, lessThan(0.03));
  });

  test('who received a meal keeps the logo by name', () {
    expect(receiverSign('Sarvam AI'), AppIcons.sarvam);
    expect(receiverSign('Google'), AppIcons.google);
    expect(receiverSign('OpenAI'), AppIcons.openai);
    expect(receiverSign('Anthropic'), AppIcons.anthropic);
    expect(receiverSign('ai.example.com'), AppIcons.server);
  });

  test('every Quick match vector belongs to a food in the database', () async {
    final ids = (jsonDecode(
      File('assets/quick_match/foods.json').readAsStringSync(),
    ) as List<Object?>).cast<String?>();
    expect(
      File('assets/quick_match/vectors.bin').lengthSync(),
      ids.length * 768 * 4,
    );
    final pack = PackDatabase.open(File('assets/food/core.sqlite'));
    addTearDown(pack.close);
    final known = {
      for (final r in await pack.customSelect('SELECT id FROM foods').get())
        r.read<String>('id'),
    };
    expect(ids.nonNulls.where((id) => !known.contains(id)), isEmpty);
  });

  test('Quick match keeps the best foods and stops at things not food', () {
    expect(bestMatches(['a', null, 'b'], [0.1, 0.2, 0.3]), ['b', 'a']);
    expect(bestMatches(['a', null], [0.1, 0.2]), isEmpty);
  });

  test('Quick match input is planar and scaled to -1..1', () {
    final photo = img.Image(width: 300, height: 200)
      ..clear(img.ColorRgb8(255, 0, 128));
    final x = quickMatchInput(img.encodePng(photo));
    expect(x.length, 3 * 224 * 224);
    expect(x[5], closeTo(1, 0.01));
    expect(x[224 * 224 + 5], closeTo(-1, 0.01));
    expect(x[2 * 224 * 224 + 5], closeTo(0, 0.01));
  });

  group('the Quick match download', () {
    late Directory dir;
    late ProviderContainer app;
    File part() => File('${dir.path}/quick-match.tflite.part');
    QuickMatchState state() => app.read(quickMatchProvider);

    setUp(() {
      dir = Directory.systemTemp.createTempSync('calolens-quick');
      app = ProviderContainer(
        overrides: [appDirProvider.overrideWithValue(dir)],
      );
      addTearDown(() {
        app.dispose();
        dir.deleteSync(recursive: true);
      });
    });

    /// A file of the right size with nothing in it.
    void wrongFile() => (part().openSync(
      mode: FileMode.write,
    )..truncateSync(quickMatchBytes)).closeSync();

    test('goes on after the app was closed, or leaves nothing', () async {
      part().writeAsBytesSync([1, 2, 3]);
      expect((state() as QuickMatchAbsent).problem, DownloadProblem.stopped);
      await app.read(quickMatchProvider.notifier).remove();
      expect((state() as QuickMatchAbsent).problem, isNull);
      expect(part().existsSync(), isFalse);
    });

    test('says that a wrong file has to come again', () async {
      wrongFile();
      await app.read(quickMatchProvider.notifier).download();
      expect((state() as QuickMatchAbsent).problem, DownloadProblem.damaged);
      expect(dir.listSync(), isEmpty);
    });

    test('asks for the space that is still needed, and counts', () async {
      app.dispose();
      app = ProviderContainer(
        overrides: [
          appDirProvider.overrideWithValue(dir),
          quickMatchProvider.overrideWith(_FullPhone.new),
        ],
      );
      final model = app.read(quickMatchProvider.notifier);
      final l = AppLocalizationsEn();
      await model.download();
      expect(
        quickMatchProblem(l, state() as QuickMatchAbsent),
        'This phone has too little space. Free 20 MB, then continue.',
      );
      await model.download();
      expect(
        quickMatchProblem(l, state() as QuickMatchAbsent),
        startsWith('Tried 2 times.'),
      );
      await model.remove();
      await model.download();
      expect((state() as QuickMatchAbsent).tries, 1);
    });

    test('stops at once and deletes its file', () async {
      wrongFile();
      final model = app.read(quickMatchProvider.notifier);
      final work = model.download();
      expect(state(), isA<QuickMatchLoading>());
      model.cancel();
      expect((state() as QuickMatchAbsent).problem, isNull);
      await work;
      expect((state() as QuickMatchAbsent).problem, isNull);
      expect(dir.listSync(), isEmpty);
    });
  });

  test('the kind in the database is the one the app works out', () async {
    final pack = PackDatabase.open(File('assets/food/core.sqlite'));
    addTearDown(pack.close);
    final rows = await pack.customSelect('SELECT name, kind FROM foods').get();
    final wrong = [
      for (final r in rows)
        if (FoodKind.of(r.read<String>('name')).name != r.read<String>('kind'))
          r.data,
    ];
    expect(wrong, isEmpty, reason: 'Build the food database again.');
  });
}
