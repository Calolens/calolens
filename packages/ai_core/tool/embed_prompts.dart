import 'dart:io';

/// Writes `lib/src/prompts.g.dart` from the files in `/prompts`.
///
/// Run from `packages/ai_core`: `dart run tool/embed_prompts.dart`.
void main() => File('lib/src/prompts.g.dart').writeAsStringSync(render());

String render() {
  final out = StringBuffer(
    '// Generated from /prompts by tool/embed_prompts.dart. Do not edit.\n\n',
  );
  final files = Directory('../../prompts').listSync().whereType<File>().toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  for (final f in files.where((f) => f.path.endsWith('.md'))) {
    final id = f.uri.pathSegments.last.replaceAll('.md', '');
    final name = id.replaceAllMapped(
      RegExp('_(.)'),
      (m) => m[1]!.toUpperCase(),
    );
    final text = f.readAsStringSync().trim();
    if (text.contains("'''")) throw FormatException('$id contains quotes');
    out.write("const ${name}Prompt = r'''\n$text\n''';\n\n");
  }
  return '${out.toString().trimRight()}\n';
}
