// ignore_for_file: depend_on_referenced_packages, for the fake folder

import 'dart:io';

import 'package:calolens/core/temp_files.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.dir);

  final Directory dir;

  @override
  Future<String?> getTemporaryPath() async => dir.path;
}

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

  test('a picked photo is deleted as soon as it is read', () async {
    final dir = await Directory.systemTemp.createTemp('calolens');
    final paths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _Paths(dir);
    addTearDown(() {
      PathProviderPlatform.instance = paths;
      return dir.delete(recursive: true);
    });
    final picked = File(p.join(dir.path, 'some-id', 'label.jpg'))
      ..createSync(recursive: true)
      ..writeAsBytesSync([1, 2, 3]);

    expect(await takePhoto(XFile(picked.path)), [1, 2, 3]);
    expect(dir.listSync(), isEmpty);
  });
}
