import 'dart:io';

import 'package:calolens/core/temp_files.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('picked photos do not stay in the temporary folder', () async {
    final dir = await Directory.systemTemp.createTemp('calolens');
    addTearDown(() => dir.delete(recursive: true));
    final old = File(p.join(dir.path, 'scaled_lunch.jpg'))
      ..writeAsStringSync('x')
      ..setLastModifiedSync(DateTime.now().subtract(const Duration(hours: 1)));
    final picked = File(p.join(dir.path, 'some-id', 'lunch.jpg'))
      ..createSync(recursive: true);

    await clearFolder(dir, olderThan: const Duration(minutes: 10));
    expect(old.existsSync(), isFalse);
    expect(picked.existsSync(), isTrue);

    await clearFolder(dir);
    expect(dir.listSync(), isEmpty);
  });
}
