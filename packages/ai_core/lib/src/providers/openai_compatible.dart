import 'dart:convert';

import 'package:dio/dio.dart';

import '../decisions.dart';
import '../errors.dart';
import '../items.dart';
import '../models.dart';
import '../prompts.g.dart';
import '../provider.dart';

/// Any server with an OpenAI style chat completions endpoint: OpenAI itself,
/// Sarvam's chat API, or an address the user runs.
class OpenAiCompatibleProvider extends AiProvider {
  OpenAiCompatibleProvider({
    required this.id,
    required String baseUrl,
    required String? apiKey,
    required this.models,
    Map<String, String>? headers,
    this.chatPath = 'chat/completions',
    this.modelsPath = 'models',
    this.maxTokensField = 'max_tokens',
    this.extraBody = const {},
    this.isOpenAi = false,
    HttpClientAdapter? adapter,
  }) : http = AiHttp(
         baseUrl: baseUrl,
         headers:
             headers ??
             {
               if (apiKey != null && apiKey.isNotEmpty)
                 'Authorization': 'Bearer $apiKey',
             },
         adapter: adapter,
       );

  static const openAiModels = {
    AiJob.photo: 'gpt-6.1-terra',
    AiJob.text: 'gpt-6-luna',
    AiJob.photoDecision: 'gpt-6-luna',
    AiJob.textDecision: 'gpt-6-luna',
    AiJob.summary: 'gpt-6-luna',
    AiJob.speech: 'gpt-transcribe',
  };

  /// Read-aloud is missing on purpose. OpenAI closes its text to speech models
  /// on 6 January 2027, and what replaces them needs a live connection.
  static const knownOpenAiModels = [
    ModelInfo(
      'gpt-6.1-terra',
      imageJobs,
      name: 'GPT-6.1 Terra',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 1, output: 5),
    ),
    ModelInfo(
      'gpt-6.3-astra',
      imageJobs,
      name: 'GPT-6.3 Astra',
      trait: ModelTrait.strongest,
      price: ModelPrice('USD', 8, output: 40),
    ),
    ModelInfo(
      'gpt-6.2-sol',
      imageJobs,
      name: 'GPT-6.2 Sol',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 2, output: 10),
    ),
    ModelInfo(
      decisionModel,
      imageJobs,
      name: 'GPT-6 Luna',
      trait: ModelTrait.fast,
      price: ModelPrice('USD', 0.1, output: 0.5),
    ),
    ModelInfo(
      'gpt-transcribe',
      {AiJob.speech},
      name: 'GPT Transcribe',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 0.0045, unit: PriceUnit.minute),
    ),
  ];

  /// The only model OpenAI's Decisions API takes.
  static const decisionModel = 'gpt-6-luna';

  factory OpenAiCompatibleProvider.openAi({
    required String apiKey,
    Map<AiJob, String> models = openAiModels,
    HttpClientAdapter? adapter,
  }) => OpenAiCompatibleProvider(
    id: 'openai',
    baseUrl: 'https://api.openai.com/v1',
    apiKey: apiKey,
    models: models,
    maxTokensField: 'max_completion_tokens',
    // Naming food needs little thought, and a photo is waiting.
    extraBody: const {'reasoning_effort': 'low'},
    isOpenAi: true,
    adapter: adapter,
  );

  @override
  final String id;
  final Map<AiJob, String> models;
  final AiHttp http;
  final String chatPath;
  final String modelsPath;
  final String maxTokensField;
  final Map<String, Object?> extraBody;

  /// OpenAI itself, which has more than chat.
  final bool isOpenAi;

  /// Whether [model] gives usable answers with `response_format`.
  bool structuredFor(String model) => true;

  /// Cleared when a server rejects `response_format`, as some local ones do.
  bool _structured = true;

  String modelFor(AiJob job) =>
      models[job] ??
      (throw AiException(
        AiErrorKind.modelNotFound,
        'No model for ${job.name}',
      ));

  Future<(String, AiUsage)> chat({
    required AiJob job,
    required String system,
    required String user,
    ImageInput? image,
    (String, Map<String, Object?>)? schema,
    int maxTokens = 6000,
  }) async {
    final model = modelFor(job);
    final clock = Stopwatch()..start();
    bool structured() => schema != null && _structured && structuredFor(model);
    Future<Map<String, Object?>> send() => http.post(chatPath, {
      'model': model,
      'messages': [
        {'role': 'system', 'content': system},
        {
          'role': 'user',
          'content': image == null
              ? user
              : [
                  {
                    'type': 'image_url',
                    'image_url': {'url': image.dataUrl},
                  },
                  {'type': 'text', 'text': user},
                ],
        },
      ],
      maxTokensField: maxTokens,
      if (structured())
        'response_format': {
          'type': 'json_schema',
          'json_schema': {
            'name': schema!.$1,
            'strict': true,
            'schema': schema.$2,
          },
        },
      ...extraBody,
    });

    Map<String, Object?> reply;
    try {
      reply = await send();
    } on AiException catch (e) {
      // Retry without structured output. The prompt already asks for JSON and
      // the reply is validated either way.
      if (!structured() || e.kind != AiErrorKind.badResponse) rethrow;
      _structured = false;
      reply = await send();
    }
    final choice = (reply['choices'] as List<Object?>?)?.firstOrNull;
    final message = choice is Map ? choice['message'] : null;
    final content = message is Map ? message['content'] : null;
    if (message is Map && message['refusal'] is String) {
      throw const AiException(AiErrorKind.refused);
    }
    if (content is! String || content.trim().isEmpty) {
      final cut = choice is Map && choice['finish_reason'] == 'length';
      throw AiException(
        AiErrorKind.badResponse,
        cut ? 'The reply was cut off' : 'The reply was empty',
      );
    }
    final usage = reply['usage'];
    return (
      content,
      AiUsage(
        model: model,
        latency: clock.elapsed,
        inputTokens: usage is Map ? tokenCount(usage['prompt_tokens']) : null,
        outputTokens: usage is Map
            ? tokenCount(usage['completion_tokens'])
            : null,
        raw: content,
      ),
    );
  }

  static String withSchema(String prompt) =>
      '$prompt\n\nReply with one JSON object with the keys is_food, items and '
      'notes. Each item has all the fields listed above.';

  @override
  Future<AiResult<MealItems>> fromPhoto(
    ImageInput image,
    AnalysisContext ctx,
  ) => askTwice(
    () => chat(
      job: AiJob.photo,
      system: withSchema(namePhotoPrompt),
      user: 'List the food in this photo.\n${ctx.describe()}',
      image: image,
      schema: ('meal_items', mealItemsSchema),
    ),
    parseMealItems,
  );

  @override
  Future<AiResult<MealItems>> fromText(String text, AnalysisContext ctx) =>
      askTwice(
        () => chat(
          job: AiJob.text,
          system: withSchema(nameTextPrompt),
          user: 'Meal description: """$text"""\n${ctx.describe()}',
          schema: ('meal_items', mealItemsSchema),
        ),
        parseMealItems,
      );

  @override
  Future<AiResult<List<Decision>>> decide(
    String state,
    List<Question> questions, {
    ImageInput? image,
  }) {
    final job = image == null ? AiJob.textDecision : AiJob.photoDecision;
    if (isOpenAi && modelFor(job) == decisionModel) {
      return _typed(state, questions, image);
    }
    return askTwice(
      () => chat(
        job: job,
        system: decidePrompt,
        user: '$state\n\n${describeQuestions(questions)}',
        image: image,
        schema: ('decisions', decisionSchema(questions)),
      ),
      (t) => parseLlmDecisions(t, questions),
    );
  }

  /// OpenAI's Decisions API, which returns probabilities and no text.
  Future<AiResult<List<Decision>>> _typed(
    String state,
    List<Question> questions,
    ImageInput? image,
  ) async {
    final clock = Stopwatch()..start();
    final r = await http.post('decisions', {
      'model': decisionModel,
      'input': [
        {
          'role': 'user',
          'content': [
            {'type': 'input_text', 'text': state},
            if (image != null)
              {'type': 'input_image', 'image_url': image.dataUrl},
          ],
        },
      ],
      'questions': [
        for (final q in questions)
          {
            'name': q.id,
            'instructions': q.instructions,
            ...switch (q) {
              ChoiceQuestion(:final options) => {
                'type': 'choice',
                'choices': [
                  for (final o in options.entries)
                    {'value': o.key, 'description': o.value},
                ],
              },
              ScoreQuestion(:final levels) => {
                'type': 'score',
                'levels': [
                  for (final l in levels) {'label': l},
                ],
              },
              YesNoQuestion() => {'type': 'predicate'},
            },
          },
      ],
    });
    final answers = r['answers'], usage = r['usage'];
    return AiResult(
      // Into the shape the other decision models use.
      parseTypedDecisions({
        if (answers is List)
          for (final a in answers)
            if (a is Map)
              a['name']: {
                'noul': a['probability'],
                'probabilities': {
                  if (a['probabilities'] case final List<Object?> all)
                    for (final p in all)
                      if (p is Map) '${p['value']}': p['probability'],
                },
              },
      }, questions),
      AiUsage(
        model: decisionModel,
        latency: clock.elapsed,
        inputTokens: usage is Map ? tokenCount(usage['input_tokens']) : null,
        raw: jsonEncode(answers),
      ),
    );
  }

  @override
  Future<AiResult<String>> summarise(String facts, String language) => askTwice(
    () => chat(
      job: AiJob.summary,
      system: summaryPrompt.replaceAll('{language}', language),
      user: facts,
      schema: ('summary', summarySchema),
      maxTokens: 3000,
    ),
    parseSummary,
  );

  @override
  Future<AiResult<PrintedLabel>> copyLabel(ImageInput image) => askTwice(
    () => chat(
      job: AiJob.photo,
      system:
          '$readLabelPrompt\nReply with one JSON object with the keys '
          '${(labelSchema['required']! as List<String>).join(', ')}.',
      user: 'Copy the nutrition table in this photo.',
      image: image,
      schema: ('printed_label', labelSchema),
    ),
    parsePrintedLabel,
  );

  @override
  Future<AiResult<NutrientEstimate>> estimate(String food) => askTwice(
    () => chat(
      job: AiJob.text,
      system:
          '$estimatePrompt\nReply with one JSON object with the keys description, '
          'known, typical_serving_g, protein_g, carbs_g, fat_g, fiber_g and '
          'kcal.',
      user: 'Food: """$food"""',
      schema: ('nutrient_estimate', estimateSchema),
    ),
    parseEstimate,
  );

  @override
  Transcriber? get transcriber =>
      models[AiJob.speech] == null ? null : _OpenAiTranscriber(this);

  @override
  Future<void> checkKey() async => http.get(modelsPath);

  @override
  Future<List<ModelInfo>> listModels() async {
    final r = await http.get(modelsPath);
    return [
      if (r['data'] case final List<Object?> all)
        for (final m in all)
          if (m is Map && m['id'] is String) ?_listed(m),
    ];
  }

  /// OpenAI's list has only names. These are the general models, without the
  /// ones for code, pictures, live talk and the like.
  static final _general = RegExp(r'^gpt-[5-9](\.\d+)?(-[a-z]+)?$');
  static final _otherKinds = RegExp('codex|cyber|chat|image|audio|live|search');

  ModelInfo? _listed(Map<Object?, Object?> m) {
    final id = m['id']! as String;
    // Nobody can tell what a model on someone's own server can do.
    if (!isOpenAi) {
      return ModelInfo(id, const {...imageJobs, AiJob.speech});
    }
    // It has a day to close on.
    if (m['shutdown_date'] != null) return null;
    if (id == 'gpt-transcribe') return ModelInfo(id, const {AiJob.speech});
    return _general.hasMatch(id) && !_otherKinds.hasMatch(id)
        ? ModelInfo(id, imageJobs)
        : null;
  }
}

class _OpenAiTranscriber implements Transcriber {
  _OpenAiTranscriber(this._p);

  final OpenAiCompatibleProvider _p;

  @override
  Future<AiResult<String>> transcribe(AudioInput audio) async {
    final model = _p.modelFor(AiJob.speech);
    final clock = Stopwatch()..start();
    final language = switch (audio.languageCode?.split('-').first) {
      'od' => 'or',
      final code => code,
    };
    // One of these signs makes OpenAI refuse the whole request.
    final terms = [
      for (final t in audio.keyterms)
        if (t.isNotEmpty && !t.contains(RegExp(r'[<>\r\n]'))) t,
    ].take(50).toList();
    // The file can be sent only once, so each try gets a form of its own.
    Future<Map<String, Object?>> send(String? language) => _p.http.post(
      'audio/transcriptions',
      FormData.fromMap({
        'model': model,
        'response_format': 'json',
        // These servers expect ISO 639-1 codes, "ml" rather than "ml-IN".
        // OpenAI's own model takes a list of languages, and food names.
        if (language != null)
          if (_p.isOpenAi) 'languages[]': [language] else 'language': language,
        if (_p.isOpenAi && terms.isNotEmpty) 'keywords[]': terms,
        'file': MultipartFile.fromBytes(audio.wav, filename: 'meal.wav'),
      }, ListFormat.multi),
    );
    Map<String, Object?> r;
    try {
      r = await send(language);
    } on AiException catch (e) {
      // A language it does not know. It can still find out by itself.
      if (language == null || e.kind != AiErrorKind.badResponse) rethrow;
      r = await send(null);
    }
    final text = r['text'];
    if (text is! String || text.trim().isEmpty) {
      throw const AiException(AiErrorKind.noSpeech);
    }
    return AiResult(
      text.trim(),
      AiUsage(model: model, latency: clock.elapsed, raw: text),
    );
  }
}
