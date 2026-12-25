import 'dart:convert';
import 'dart:io';

import 'package:calolens/core/db/database.dart';
import 'package:calolens/features/quick_match/quick_match.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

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
}
