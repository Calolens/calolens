import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
