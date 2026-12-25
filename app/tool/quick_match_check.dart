// Runs the real Quick match model on photos, on a Linux computer:
//
//   TFLITE_LIB_PATH=/pub-cache/flutter_litert/linux/lib/libtensorflowlite_c-linux.so \
//   PHOTOS=/folder/of/jpegs flutter test tool/quick_match_check.dart
//
// It needs the model that tools/quick_match/build.py downloads.
import 'dart:convert';
import 'dart:io';

import 'package:calolens/features/quick_match/quick_match.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Quick match on real photos', () async {
    final ids = (jsonDecode(
      File('assets/quick_match/foods.json').readAsStringSync(),
    ) as List<Object?>).cast<String?>();
    final vectors = File('assets/quick_match/vectors.bin').readAsBytesSync();
    final photos = Directory(Platform.environment['PHOTOS']!)
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.jpg'));
    for (final f in photos) {
      final clock = Stopwatch()..start();
      final scores = await scoreFoods(
        '../tools/quick_match/downloads/siglip2_base_224_fp16.tflite',
        f.readAsBytesSync(),
        vectors,
        ids.length,
      );
      final top = bestMatches(ids, scores);
      // ignore: avoid_print
      print('${f.uri.pathSegments.last} ${clock.elapsedMilliseconds} ms $top');
      expect(top, isNotEmpty);
    }
  }, timeout: const Timeout(Duration(minutes: 5)));
}
