/// Calls the real Sarvam API once per job, to check that the request shapes
/// still match. It costs a little, so it is not part of the tests.
///
///     SARVAM_API_KEY=... dart run tool/live_check.dart meal.jpg [out.wav]
library;

import 'dart:io';

import 'package:ai_core/ai_core.dart';

Future<void> main(List<String> args) async {
  final proxyCa = Platform.environment['SSL_CERT_FILE'];
  await HttpOverrides.runWithHttpOverrides(
    () => _run(args),
    _Proxy(proxyCa == null ? null : File(proxyCa)),
  );
}

/// Honours HTTPS_PROXY and a custom certificate file, as curl does.
class _Proxy extends HttpOverrides {
  _Proxy(this.ca);

  final File? ca;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final c = context ?? SecurityContext(withTrustedRoots: true);
    if (ca != null) c.setTrustedCertificates(ca!.path);
    return super.createHttpClient(c)
      ..findProxy = HttpClient.findProxyFromEnvironment;
  }
}

Future<void> _run(List<String> args) async {
  final key = Platform.environment['SARVAM_API_KEY'];
  if (key == null) {
    stderr.writeln('Set SARVAM_API_KEY.');
    exit(2);
  }
  final ai = SarvamProvider(apiKey: key);
  var failed = false;
  Future<T?> step<T>(
    String name,
    Future<AiResult<T>> Function() call,
    String Function(T) show,
  ) async {
    try {
      final r = await call();
      stdout.writeln(
        '$name [${r.usage.model}, ${r.usage.latency.inMilliseconds} ms, '
        'in ${r.usage.inputTokens}, out ${r.usage.outputTokens}]\n'
        '  ${show(r.value)}',
      );
      return r.value;
    } on AiException catch (e) {
      failed = true;
      stdout.writeln('$name FAILED: ${e.kind.name} ${e.detail}');
      return null;
    }
  }

  String items(MealItems m) => [
    for (final i in m.items)
      '${i.name} (${i.localName}) ${i.portionValue} ${i.portionUnit} '
          '${i.estimatedGrams} g',
  ].join('\n  ');
  String decisions(List<Decision> d) => [
    for (final x in d)
      '${x.questionId}: ${x.top} ${x.topProbability.toStringAsFixed(2)}',
  ].join(', ');

  await ai.checkKey();
  stdout.writeln('Key accepted');

  const spoken = 'രണ്ട് ഇഡ്ഡലി, ഒരു കടോറി സാമ്പാർ, ഒരു ഫിൽറ്റർ കോഫി';
  const questions = [
    ChoiceQuestion('food_0', 'Which food is the first food?', {
      'c0': 'Idli',
      'c1': 'Plain dosa',
      'none': 'None of these',
    }),
    ScoreQuestion('amount', 'How much sambar was there?', [
      'half a katori',
      'one katori',
      'two katoris',
    ]),
    YesNoQuestion('hidden', 'Is part of the food hidden?'),
  ];

  final wav = await step(
    'Voice',
    () => ai.speaker.speak(spoken, 'ml-IN'),
    (b) => '${b.length} bytes',
  );
  if (wav != null) {
    if (args.length > 1) File(args[1]).writeAsBytesSync(wav);
    await step(
      'Speech',
      () => ai.transcriber.transcribe(
        AudioInput(wav, keyterms: const ['idli', 'sambar', 'filter coffee']),
      ),
      (t) => t,
    );
  }
  await step(
    'Text',
    () => ai.fromText(spoken, const AnalysisContext(mealSlot: 'breakfast')),
    items,
  );
  await step(
    'Text decisions',
    () => ai.decide('The user said: $spoken', questions),
    decisions,
  );
  if (args.isNotEmpty) {
    final photo = ImageInput(File(args.first).readAsBytesSync());
    await step(
      'Photo',
      () => ai.fromPhoto(photo, const AnalysisContext()),
      items,
    );
    await step(
      'Photo decisions',
      () => ai.decide('A meal photo.', questions, image: photo),
      decisions,
    );
  }
  const facts =
      'Meal: breakfast\nFoods: Idli (80 g); Sambar (150 g)\n'
      'This meal: 200 kcal, protein 7.4 g, carbohydrate 37 g, fat 3 g\n'
      'The day so far: 200 kcal. That is 1800 kcal below the daily goal of '
      '2000 kcal.';
  for (final language in ['Malayalam', 'English']) {
    await step(
      'Summary, $language',
      () => ai.summarise(facts, language),
      (t) =>
          '${summaryKeepsNumbers(t, facts) && summaryIsInLanguage(t, language) ? 'ok' : 'BAD'}: $t',
    );
  }
  await step(
    'Estimate',
    () => ai.estimate('jackfruit seed curry'),
    (e) =>
        '${e.kcal} kcal, protein ${e.protein}, carbs ${e.carbs}, '
        'fat ${e.fat}, serving ${e.servingGrams} g',
  );
  exit(failed ? 1 : 0);
}
