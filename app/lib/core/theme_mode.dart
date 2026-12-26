import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Light, dark, or the same as the phone.
///
/// The choice is in a small file of its own, because the first frame needs it
/// before the encrypted diary is open. MainActivity.kt reads that file too.
final themeMode = ValueNotifier(ThemeMode.system);

const _channel = MethodChannel('app.calolens/theme');

Future<File> _file() async =>
    File(p.join((await getApplicationSupportDirectory()).path, 'theme'));

/// Reads the choice. The app must start even when that fails.
Future<void> loadThemeMode() async {
  try {
    final f = await _file();
    if (!f.existsSync()) return;
    themeMode.value =
        ThemeMode.values.asNameMap()[f.readAsStringSync().trim()] ??
        ThemeMode.system;
  } on Exception catch (_) {
    themeMode.value = ThemeMode.system;
  }
}

Future<void> setThemeMode(ThemeMode mode) async {
  themeMode.value = mode;
  await (await _file()).writeAsString(mode.name, flush: true);
  // Tells Android, so that its own start screen has the same colour.
  if (defaultTargetPlatform == TargetPlatform.android) {
    await _channel.invokeMethod<void>('apply');
  }
}
