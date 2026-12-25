import 'package:dio/dio.dart';

import '../decisions.dart';
import '../errors.dart';
import '../items.dart';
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
    AiJob.photo: 'gpt-6-luna',
    AiJob.text: 'gpt-6-luna',
    AiJob.photoDecision: 'gpt-6-luna',
    AiJob.textDecision: 'gpt-6-luna',
    AiJob.summary: 'gpt-6-luna',
    AiJob.speech: 'gpt-transcribe',
  };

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
      if (schema != null && _structured)
        'response_format': {
          'type': 'json_schema',
          'json_schema': {
            'name': schema.$1,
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
      if (schema == null || !_structured || e.kind != AiErrorKind.badResponse) {
        rethrow;
      }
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
        inputTokens: usage is Map ? usage['prompt_tokens'] as int? : null,
        outputTokens: usage is Map ? usage['completion_tokens'] as int? : null,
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
  }) => askTwice(
    () => chat(
      job: image == null ? AiJob.textDecision : AiJob.photoDecision,
      system: decidePrompt,
      user: '$state\n\n${describeQuestions(questions)}',
      image: image,
      schema: ('decisions', decisionSchema(questions)),
    ),
    (t) => parseLlmDecisions(t, questions),
  );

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
}

class _OpenAiTranscriber implements Transcriber {
  _OpenAiTranscriber(this._p);

  final OpenAiCompatibleProvider _p;

  @override
  Future<AiResult<String>> transcribe(AudioInput audio) async {
    final model = _p.modelFor(AiJob.speech);
    final clock = Stopwatch()..start();
    final r = await _p.http.post(
      'audio/transcriptions',
      FormData.fromMap({
        'model': model,
        'response_format': 'json',
        // OpenAI expects ISO 639-1 codes, "ml" rather than "ml-IN".
        if (audio.languageCode != null)
          'language': audio.languageCode!.split('-').first,
        'file': MultipartFile.fromBytes(audio.wav, filename: 'meal.wav'),
      }),
    );
    final text = r['text'];
    if (text is! String || text.trim().isEmpty) {
      throw const AiException(AiErrorKind.badResponse, 'No speech was heard');
    }
    return AiResult(
      text.trim(),
      AiUsage(model: model, latency: clock.elapsed, raw: text),
    );
  }
}
