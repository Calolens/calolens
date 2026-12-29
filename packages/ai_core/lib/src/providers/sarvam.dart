import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../decisions.dart';
import '../errors.dart';
import '../models.dart';
import '../provider.dart';
import 'openai_compatible.dart';

/// Sarvam AI. Request shapes follow the official `sarvamai` SDK 0.1.52.
class SarvamProvider extends OpenAiCompatibleProvider {
  SarvamProvider({
    required String apiKey,
    super.models = defaultModels,
    super.adapter,
  }) : super(
         id: 'sarvam',
         baseUrl: 'https://api.sarvam.ai',
         apiKey: null,
         headers: {'api-subscription-key': apiKey},
         chatPath: 'v2/chat/completions',
         modelsPath: 'v2/models',
       );

  /// Gemma 4 reads meals and writes summaries because it did better than
  /// Sarvam 105B in our checks. See docs/model-checks.md.
  static const defaultModels = {
    AiJob.photo: 'gemma4',
    AiJob.text: 'gemma4',
    AiJob.photoDecision: 'clef',
    AiJob.textDecision: 'sarvam-prism',
    AiJob.summary: 'gemma4',
    AiJob.speech: 'saaras:v4',
    AiJob.voice: 'bulbul:v4-flash',
  };

  /// Languages that both the summary and voice models cover, by BCP-47 code.
  static const summaryLanguages = {
    'en-IN': 'English',
    'hi-IN': 'Hindi',
    'ml-IN': 'Malayalam',
    'ta-IN': 'Tamil',
    'te-IN': 'Telugu',
    'kn-IN': 'Kannada',
    'bn-IN': 'Bengali',
    'mr-IN': 'Marathi',
    'gu-IN': 'Gujarati',
    'pa-IN': 'Punjabi',
    'od-IN': 'Odia',
  };

  static const _decisionModels = {'clef', 'sarvam-prism'};

  /// Uses the decision models, which return probabilities and no text.
  @override
  Future<AiResult<List<Decision>>> decide(
    String state,
    List<Question> questions, {
    ImageInput? image,
  }) async {
    final model = modelFor(
      image == null ? AiJob.textDecision : AiJob.photoDecision,
    );
    // A chat model that was picked for this job answers in JSON.
    if (!_decisionModels.contains(model)) {
      return super.decide(state, questions, image: image);
    }
    final clock = Stopwatch()..start();
    final r = await http.post('v2/systemone', {
      'model': model,
      'state': state,
      'questions': {for (final q in questions) q.id: typedQuestion(q)},
      if (image != null) 'images': [image.dataUrl],
    });
    final out = parseTypedDecisions(r['answers'], questions);
    final usage = r['usage'];
    return AiResult(
      out,
      AiUsage(
        model: model,
        latency: clock.elapsed,
        inputTokens: usage is Map
            ? tokenCount(usage['input_tokens'] ?? usage['prompt_tokens'])
            : null,
        raw: jsonEncode(r['answers']),
      ),
    );
  }

  /// In JSON mode Sarvam 105B mostly answers with "...". It writes good JSON
  /// when only the prompt asks for it. See docs/model-checks.md.
  @override
  bool structuredFor(String model) => model != 'sarvam-105b';

  static const knownModels = [
    ModelInfo(
      'gemma4',
      imageJobs,
      name: 'Gemma 4 31B',
      trait: ModelTrait.balanced,
      price: ModelPrice('INR', 35, output: 90),
    ),
    ModelInfo(
      'glm5.3-flash',
      imageJobs,
      name: 'GLM 5.3 Flash',
      trait: ModelTrait.fast,
      price: ModelPrice('INR', 13.5, output: 45),
    ),
    ModelInfo(
      'sarvam-105b-conversations',
      textJobs,
      name: 'Sarvam 105B Conversations',
      trait: ModelTrait.indian,
      price: ModelPrice('INR', 10, output: 25),
    ),
    ModelInfo(
      'sarvam-105b',
      textJobs,
      name: 'Sarvam 105B',
      trait: ModelTrait.indian,
      price: ModelPrice('INR', 10, output: 25),
    ),
    ModelInfo(
      'clef',
      decisionJobs,
      name: 'Clef',
      trait: ModelTrait.decides,
      price: ModelPrice('INR', 20),
    ),
    ModelInfo(
      'sarvam-prism',
      {AiJob.textDecision},
      name: 'Sarvam Prism',
      trait: ModelTrait.decides,
      price: ModelPrice('INR', 4),
    ),
    ModelInfo(
      'saaras:v4',
      {AiJob.speech},
      name: 'Saaras v4',
      trait: ModelTrait.indian,
      price: ModelPrice('INR', 0.49, unit: PriceUnit.minute),
      listed: false,
    ),
    ModelInfo(
      'bulbul:v4-flash',
      {AiJob.voice},
      name: 'Bulbul v4 Flash',
      trait: ModelTrait.indian,
      price: ModelPrice('INR', 2, unit: PriceUnit.thousandCharacters),
      listed: false,
    ),
  ];

  @override
  Future<List<ModelInfo>> listModels() async {
    final r = await http.get(modelsPath);
    return [
      if (r['data'] case final List<Object?> all)
        for (final m in all)
          if (m is Map && m['id'] is String && m['status'] == 'ga') ?_listed(m),
    ];
  }

  static ModelInfo? _listed(Map<Object?, Object?> m) {
    final paths = m['endpoints'];
    if (paths is! List) return null;
    final Set<AiJob> jobs;
    if (paths.contains('/v2/systemone')) {
      jobs = const {AiJob.textDecision};
    } else if (paths.contains('/v2/chat/completions')) {
      jobs = m['supports_image_input'] == true ? imageJobs : textJobs;
    } else {
      return null;
    }
    final p = m['pricing'], input = p is Map ? p['input'] : null;
    return ModelInfo(
      m['id']! as String,
      jobs,
      name: m['display_name'] as String?,
      price: p is Map && input is num && p['currency'] is String
          ? ModelPrice(
              p['currency'] as String,
              input.toDouble(),
              output: (p['output'] as num?)?.toDouble(),
            )
          : null,
    );
  }

  @override
  Transcriber get transcriber => _SarvamTranscriber(this);

  @override
  Speaker get speaker => _SarvamSpeaker(this);
}

class _SarvamTranscriber implements Transcriber {
  _SarvamTranscriber(this._p);

  final SarvamProvider _p;

  @override
  Future<AiResult<String>> transcribe(AudioInput audio) async {
    final model = _p.modelFor(AiJob.speech);
    final clock = Stopwatch()..start();
    final terms = [
      for (final t in audio.keyterms)
        if (t.isNotEmpty && t.length <= 64) t,
    ].take(50).toList();
    final r = await _p.http.post(
      'speech-to-text',
      FormData.fromMap({
        'model': model,
        // English words stay in Latin script and Indian words in their own.
        'mode': 'codemix',
        'language_code': audio.languageCode ?? 'unknown',
        if (terms.isNotEmpty) 'keyterms': jsonEncode(terms),
        'file': MultipartFile.fromBytes(
          audio.wav,
          filename: 'meal.wav',
          contentType: DioMediaType('audio', 'wav'),
        ),
      }),
    );
    final text = r['transcript'];
    if (text is! String || text.trim().isEmpty) {
      throw const AiException(AiErrorKind.noSpeech);
    }
    return AiResult(
      text.trim(),
      AiUsage(model: model, latency: clock.elapsed, raw: text),
    );
  }
}

class _SarvamSpeaker implements Speaker {
  _SarvamSpeaker(this._p);

  final SarvamProvider _p;

  @override
  Future<AiResult<Uint8List>> speak(String text, String languageCode) async {
    final model = _p.modelFor(AiJob.voice);
    final clock = Stopwatch()..start();
    final r = await _p.http.post('text-to-speech', {
      'text': text.length > 2500 ? text.substring(0, 2500) : text,
      'language_code': languageCode,
      'model': model,
    });
    final audios = r['audios'];
    final first = audios is List ? audios.firstOrNull : null;
    if (first is! String || first.isEmpty) {
      throw const AiException(AiErrorKind.badResponse, 'No audio');
    }
    try {
      return AiResult(
        base64Decode(first),
        AiUsage(model: model, latency: clock.elapsed),
      );
    } on FormatException {
      throw const AiException(AiErrorKind.badResponse, 'Audio was unreadable');
    }
  }
}
