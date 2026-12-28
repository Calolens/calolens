import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../decisions.dart';
import '../errors.dart';
import '../items.dart';
import '../models.dart';
import '../prompts.g.dart';
import '../provider.dart';

/// Google's Gemini API. Request shapes follow the Interactions and Decisions
/// guides on aistudio.google.com, read in December 2026.
class GoogleProvider extends AiProvider {
  GoogleProvider({
    required String apiKey,
    this.models = defaultModels,
    HttpClientAdapter? adapter,
  }) : _http = AiHttp(
         baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
         headers: {'x-goog-api-key': apiKey},
         adapter: adapter,
       );

  static const defaultModels = {
    AiJob.photo: 'gemini-helium',
    AiJob.text: 'gemini-helium',
    AiJob.photoDecision: 'gemini-decision-2',
    AiJob.textDecision: 'gemini-decision-2',
    AiJob.summary: 'gemini-helium',
    AiJob.speech: 'gemini-transcribe-1',
    AiJob.voice: 'gemini-3.8-flash-tts',
  };

  static const knownModels = [
    ModelInfo(
      'gemini-helium',
      imageJobs,
      name: 'Gemini Helium',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 1.5, output: 7.5),
      free: true,
    ),
    ModelInfo(
      'gemini-4-neon',
      imageJobs,
      name: 'Gemini Neon',
      trait: ModelTrait.strongest,
      price: ModelPrice('USD', 3, output: 15),
    ),
    ModelInfo(
      'gemini-3.5-flash-lite',
      imageJobs,
      name: 'Gemini 3.5 Flash-Lite',
      trait: ModelTrait.fast,
      price: ModelPrice('USD', 0.3, output: 2.5),
      free: true,
    ),
    ModelInfo(
      'gemini-decision-2',
      decisionJobs,
      name: 'Gemini Decision 2',
      trait: ModelTrait.decides,
      price: ModelPrice('USD', 0.1),
      free: true,
    ),
    ModelInfo(
      'gemini-transcribe-1',
      {AiJob.speech},
      name: 'Gemini Transcribe 1',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 0.0032, unit: PriceUnit.minute),
      free: true,
    ),
    // Prices from 1 January 2027. They are half of that before.
    ModelInfo(
      'gemini-3.8-flash-tts',
      {AiJob.voice},
      name: 'Gemini 3.8 Flash TTS',
      trait: ModelTrait.balanced,
      price: ModelPrice('USD', 0.027, unit: PriceUnit.minute),
      free: true,
    ),
    ModelInfo(
      'gemini-3.8-flash-lite-tts',
      {AiJob.voice},
      name: 'Gemini 3.8 Flash-Lite TTS',
      trait: ModelTrait.fast,
      price: ModelPrice('USD', 0.018, unit: PriceUnit.minute),
      free: true,
    ),
  ];

  @override
  String get id => 'google';
  final Map<AiJob, String> models;
  final AiHttp _http;

  String _modelFor(AiJob job) =>
      models[job] ??
      (throw AiException(
        AiErrorKind.modelNotFound,
        'No model for ${job.name}',
      ));

  /// One request that Google is asked not to keep. Returns the reply once it
  /// is known to be complete.
  Future<Map<String, Object?>> _interact(Map<String, Object?> body) async {
    final r = await _http.post('interactions', {...body, 'store': false});
    switch (r['status']) {
      case 'completed' || null:
        return r;
      case 'incomplete':
        throw const AiException(
          AiErrorKind.badResponse,
          'The reply was cut off',
        );
      default:
        throw AiException.fromReply(r);
    }
  }

  /// Everything of [type] in the model's own answer. Its thoughts are left out.
  static Iterable<Map<Object?, Object?>> _output(
    Map<String, Object?> reply,
    String type,
  ) sync* {
    final steps = reply['steps'];
    if (steps is! List) return;
    for (final s in steps) {
      if (s is! Map || s['type'] != 'model_output') continue;
      final content = s['content'];
      if (content is! List) continue;
      yield* content.whereType<Map<Object?, Object?>>().where(
        (c) => c['type'] == type,
      );
    }
  }

  static String _text(Map<String, Object?> reply) => [
    for (final c in _output(reply, 'text'))
      if (c['text'] case final String t) t,
  ].join();

  static AiUsage _usage(
    String model,
    Stopwatch clock,
    Map<String, Object?> reply, {
    String? raw,
  }) {
    final u = reply['usage'];
    int? count(String k) => u is Map && u[k] is int ? u[k] as int : null;
    final out = count('total_output_tokens');
    final thought = count('total_thought_tokens');
    return AiUsage(
      model: model,
      latency: clock.elapsed,
      inputTokens: count('total_input_tokens'),
      // Thinking costs the same as the reply.
      outputTokens: out == null && thought == null
          ? null
          : (out ?? 0) + (thought ?? 0),
      raw: raw,
    );
  }

  static Map<String, Object?> _image(ImageInput image) => {
    'type': 'image',
    'data': image.base64,
    'mime_type': 'image/jpeg',
  };

  Future<(String, AiUsage)> _ask({
    required AiJob job,
    required String system,
    required String user,
    required Map<String, Object?> schema,
    ImageInput? image,
  }) async {
    final model = _modelFor(job), clock = Stopwatch()..start();
    final r = await _interact({
      'model': model,
      'system_instruction': system,
      'input': [
        if (image != null) _image(image),
        {'type': 'text', 'text': user},
      ],
      'response_format': {
        'type': 'text',
        'mime_type': 'application/json',
        'schema': schema,
      },
      'generation_config': {'thinking_level': 'low', 'max_output_tokens': 8000},
    });
    final text = _text(r);
    if (text.trim().isEmpty) {
      throw const AiException(AiErrorKind.badResponse, 'The reply was empty');
    }
    return (text, _usage(model, clock, r, raw: text));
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

  /// A decision model answers with probabilities, any other in JSON.
  @override
  Future<AiResult<List<Decision>>> decide(
    String state,
    List<Question> questions, {
    ImageInput? image,
  }) async {
    final job = image == null ? AiJob.textDecision : AiJob.photoDecision;
    final model = _modelFor(job);
    if (!model.contains('decision')) {
      return askTwice(
        () => _ask(
          job: job,
          system: decidePrompt,
          user: '$state\n\n${describeQuestions(questions)}',
          image: image,
          schema: decisionSchema(questions),
        ),
        (t) => parseLlmDecisions(t, questions),
      );
    }
    final clock = Stopwatch()..start();
    final r = await _http.post('decisions', {
      'model': model,
      'input': [
        {'type': 'text', 'text': state},
        if (image != null) _image(image),
      ],
      'questions': {for (final q in questions) q.id: typedQuestion(q)},
    });
    return AiResult(
      parseTypedDecisions(r['answers'], questions),
      _usage(model, clock, r, raw: jsonEncode(r['answers'])),
    );
  }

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
  Transcriber? get transcriber =>
      models[AiJob.speech] == null ? null : _GoogleTranscriber(this);

  @override
  Speaker? get speaker =>
      models[AiJob.voice] == null ? null : _GoogleSpeaker(this);

  @override
  Future<void> checkKey() async => _http.get('models?pageSize=1');

  @override
  Future<List<ModelInfo>> listModels() async {
    final r = await _http.get('models?pageSize=1000');
    return [
      if (r['models'] case final List<Object?> all)
        for (final m in all)
          if (m is Map && m['name'] is String) ?_listed(m),
    ];
  }

  /// Models for pictures, films, live talk and the like are no use here.
  static final _otherKinds = RegExp(
    'image|banana|live|robotics|computer|embedding|omni|veo|lyria|audio|'
    'customtools|translate',
  );

  static ModelInfo? _listed(Map<Object?, Object?> m) {
    final id = (m['name']! as String).replaceFirst('models/', '');
    if (!id.startsWith('gemini-') || _otherKinds.hasMatch(id)) return null;
    final methods = m['supportedGenerationMethods'];
    final Set<AiJob> jobs;
    if (id.contains('decision')) {
      jobs = decisionJobs;
    } else if (id.contains('transcribe')) {
      jobs = const {AiJob.speech};
    } else if (id.contains('tts')) {
      jobs = const {AiJob.voice};
    } else if (methods is List && methods.contains('generateContent')) {
      jobs = imageJobs;
    } else {
      return null;
    }
    return ModelInfo(id, jobs, name: m['displayName'] as String?);
  }
}

class _GoogleTranscriber implements Transcriber {
  _GoogleTranscriber(this._p);

  final GoogleProvider _p;

  @override
  Future<AiResult<String>> transcribe(AudioInput audio) async {
    final model = _p._modelFor(AiJob.speech), clock = Stopwatch()..start();
    final language = switch (audio.languageCode) {
      // Sarvam's code for Odia, which the app uses throughout.
      'od-IN' => 'or-IN',
      final code => code,
    };
    final terms = [
      for (final t in audio.keyterms)
        if (t.isNotEmpty) t,
    ].take(200).toList();
    final config = {
      if (language != null) 'language_codes': [language],
      if (terms.isNotEmpty) 'custom_vocabulary': terms,
    };
    final r = await _p._interact({
      'model': model,
      'input': [
        {
          'type': 'audio',
          'data': base64Encode(audio.wav),
          'mime_type': 'audio/wav',
        },
      ],
      if (config.isNotEmpty)
        'generation_config': {'transcription_config': config},
    });
    final text = GoogleProvider._text(r).trim();
    if (text.isEmpty) throw const AiException(AiErrorKind.noSpeech);
    return AiResult(text, GoogleProvider._usage(model, clock, r, raw: text));
  }
}

class _GoogleSpeaker implements Speaker {
  _GoogleSpeaker(this._p);

  final GoogleProvider _p;

  /// The model hears the language from the text itself.
  @override
  Future<AiResult<Uint8List>> speak(String text, String languageCode) async {
    final model = _p._modelFor(AiJob.voice), clock = Stopwatch()..start();
    final r = await _p._interact({
      'model': model,
      'input': [
        {'type': 'text', 'text': text},
      ],
      'response_format': {'type': 'audio', 'mime_type': 'audio/wav'},
      'generation_config': {
        'speech_config': [
          {'voice': 'Kore'},
        ],
      },
    });
    final data = GoogleProvider._output(r, 'audio').lastOrNull?['data'];
    if (data is! String || data.isEmpty) {
      throw const AiException(AiErrorKind.badResponse, 'No audio');
    }
    try {
      return AiResult(
        base64Decode(data),
        GoogleProvider._usage(model, clock, r),
      );
    } on FormatException {
      throw const AiException(AiErrorKind.badResponse, 'Audio was unreadable');
    }
  }
}
