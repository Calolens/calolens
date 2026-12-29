import 'package:dio/dio.dart';

import '../decisions.dart';
import '../errors.dart';
import '../items.dart';
import '../models.dart';
import '../prompts.g.dart';
import '../provider.dart';

/// Anthropic's Messages API over HTTP, as there is no official Dart SDK.
class AnthropicProvider extends AiProvider {
  AnthropicProvider({
    required String apiKey,
    this.models = defaultModels,
    HttpClientAdapter? adapter,
  }) : _http = AiHttp(
         baseUrl: 'https://api.anthropic.com/v1',
         headers: {
           'x-api-key': apiKey,
           'anthropic-version': '2026-10-21',
           'anthropic-beta': 'server-side-fallback-2026-07-01',
         },
         adapter: adapter,
       );

  static const defaultModels = {
    AiJob.photo: 'claude-opus-5-6',
    AiJob.text: 'claude-opus-5-6',
    AiJob.photoDecision: 'claude-opus-5-6',
    AiJob.textDecision: 'claude-opus-5-6',
    AiJob.summary: 'claude-opus-5-6',
  };

  static const knownModels = [
    ModelInfo(
      'claude-opus-5-6',
      imageJobs,
      name: 'Claude Opus 5.6',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 4, output: 20),
    ),
    ModelInfo(
      'claude-fable-5-2',
      imageJobs,
      name: 'Claude Fable 5.2',
      trait: ModelTrait.strongest,
      price: ModelPrice('USD', 8, output: 40),
    ),
    ModelInfo(
      'claude-sonnet-5-6',
      imageJobs,
      name: 'Claude Sonnet 5.6',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 2, output: 10),
    ),
    ModelInfo(
      'claude-haiku-5-5',
      imageJobs,
      name: 'Claude Haiku 5.5',
      trait: ModelTrait.fast,
      price: ModelPrice('USD', 0.1, output: 0.5),
    ),
  ];

  @override
  String get id => 'anthropic';
  final Map<AiJob, String> models;
  final AiHttp _http;

  Future<(String, AiUsage)> _ask({
    required AiJob job,
    required String system,
    required String user,
    ImageInput? image,
    Map<String, Object?>? schema,
  }) async {
    final model =
        models[job] ??
        (throw AiException(
          AiErrorKind.modelNotFound,
          'No model for ${job.name}',
        ));
    final clock = Stopwatch()..start();
    final r = await _http.post('messages', {
      'model': model,
      'max_tokens': 16000,
      'system': system,
      'messages': [
        {
          'role': 'user',
          'content': [
            if (image != null)
              {
                'type': 'image',
                'source': {
                  'type': 'base64',
                  'media_type': 'image/jpeg',
                  'data': image.base64,
                },
              },
            {'type': 'text', 'text': user},
          ],
        },
      ],
      'output_config': {
        'effort': 'low',
        if (schema != null) 'format': {'type': 'json_schema', 'schema': schema},
      },
      // If a safety check declines a harmless meal, retry on another model.
      // Haiku has none to fall back on.
      if (!model.contains('haiku')) 'fallbacks': 'default',
    });
    // Always check why the reply ended before reading it.
    switch (r['stop_reason']) {
      case 'refusal':
        throw const AiException(AiErrorKind.refused);
      case 'schema_enforcement_failed':
        throw const AiException(AiErrorKind.badResponse, 'Unusable reply');
      case 'max_tokens':
        throw const AiException(
          AiErrorKind.badResponse,
          'The reply was cut off',
        );
    }
    final text = [
      if (r['content'] case final List<Object?> blocks)
        for (final b in blocks)
          if (b is Map && b['type'] == 'text' && b['text'] is String)
            b['text'] as String,
    ].join();
    if (text.trim().isEmpty) {
      throw const AiException(AiErrorKind.badResponse, 'The reply was empty');
    }
    final usage = r['usage'];
    return (
      text,
      AiUsage(
        model: r['model'] is String ? r['model']! as String : model,
        latency: clock.elapsed,
        inputTokens: usage is Map ? tokenCount(usage['input_tokens']) : null,
        outputTokens: usage is Map ? tokenCount(usage['output_tokens']) : null,
        raw: text,
      ),
    );
  }

  @override
  Future<AiResult<MealItems>> fromPhoto(
    ImageInput image,
    AnalysisContext ctx,
  ) => askTwice(
    () => _ask(
      job: AiJob.photo,
      system: namePhotoPrompt,
      user: 'List the food in this photo.\n${ctx.describe()}',
      image: image,
      schema: mealItemsSchema,
    ),
    parseMealItems,
  );

  @override
  Future<AiResult<MealItems>> fromText(String text, AnalysisContext ctx) =>
      askTwice(
        () => _ask(
          job: AiJob.text,
          system: nameTextPrompt,
          user: 'Meal description: """$text"""\n${ctx.describe()}',
          schema: mealItemsSchema,
        ),
        parseMealItems,
      );

  @override
  Future<AiResult<List<Decision>>> decide(
    String state,
    List<Question> questions, {
    ImageInput? image,
  }) => askTwice(
    () => _ask(
      job: image == null ? AiJob.textDecision : AiJob.photoDecision,
      system: decidePrompt,
      user: '$state\n\n${describeQuestions(questions)}',
      image: image,
      schema: decisionSchema(questions),
    ),
    (t) => parseLlmDecisions(t, questions),
  );

  @override
  Future<AiResult<String>> summarise(String facts, String language) => askTwice(
    () => _ask(
      job: AiJob.summary,
      system: summaryPrompt.replaceAll('{language}', language),
      user: facts,
      schema: summarySchema,
    ),
    parseSummary,
  );

  @override
  Future<AiResult<PrintedLabel>> copyLabel(ImageInput image) => askTwice(
    () => _ask(
      job: AiJob.photo,
      system: readLabelPrompt,
      user: 'Copy the nutrition table in this photo.',
      image: image,
      schema: labelSchema,
    ),
    parsePrintedLabel,
  );

  @override
  Future<AiResult<NutrientEstimate>> estimate(String food) => askTwice(
    () => _ask(
      job: AiJob.text,
      system: estimatePrompt,
      user: 'Food: """$food"""',
      schema: estimateSchema,
    ),
    parseEstimate,
  );

  @override
  Future<void> checkKey() async => _http.get('models?limit=1');

  @override
  Future<List<ModelInfo>> listModels() async {
    final r = await _http.get('models?limit=1000&lifecycle[]=active');
    return [
      if (r['data'] case final List<Object?> all)
        for (final m in all)
          if (m is Map && m['id'] is String) ?_listed(m),
    ];
  }

  /// Every request here sets an effort and a schema, so a model needs both.
  static ModelInfo? _listed(Map<Object?, Object?> m) {
    final can = m['capabilities'];
    bool has(String k) {
      final c = can is Map ? can[k] : null;
      return c is Map && c['supported'] == true;
    }

    if (!has('effort') || !has('structured_outputs')) return null;
    return ModelInfo(
      m['id']! as String,
      has('image_input') ? imageJobs : textJobs,
      name: m['display_name'] as String?,
    );
  }
}
