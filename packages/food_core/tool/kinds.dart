import 'dart:convert';
import 'dart:io';

import 'package:food_core/food_core.dart';

/// Gives the kind of each food for the food database. Reads one name on each
/// line and writes one kind on each line.
Future<void> main() async {
  final names = stdin.transform(utf8.decoder).transform(const LineSplitter());
  await for (final name in names) {
    stdout.writeln(FoodKind.of(name).name);
  }
}
