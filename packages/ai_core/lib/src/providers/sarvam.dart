import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../decisions.dart';
import '../errors.dart';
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
    final clock = Stopwatch()..start();
    final r = await http.post('v2/systemone', {
      'model': model,
      'state': state,
      'questions': {for (final q in questions) q.id: _question(q)},
      if (image != null) 'images': [image.dataUrl],
    });
    final answers = r['answers'];
    if (answers is! Map) {
      throw const AiException(AiErrorKind.badResponse, 'No answers');
    }
    final out = <Decision>[];
    for (final q in questions) {
      final a = answers[q.id];
      if (a is! Map) continue;
      final Object? probabilities;
      if (q is YesNoQuestion) {
        final yes = a['noul'];
        probabilities = yes is num ? {'yes': yes, 'no': 1 - yes} : null;
      } else {
        probabilities = a['probabilities'];
      }
      final d = Decision.tryParse(q, probabilities);
      if (d != null) out.add(d);
    }
    if (out.isEmpty) {
      throw const AiException(AiErrorKind.badResponse, 'No usable answers');
    }
    final usage = r['usage'];
    return AiResult(
      out,
      AiUsage(
        model: model,
        latency: clock.elapsed,
        inputTokens: usage is Map
            ? (usage['input_tokens'] ?? usage['prompt_tokens']) as int?
            : null,
        raw: jsonEncode(answers),
      ),
    );
  }

  static Map<String, Object?> _question(Question q) => switch (q) {
    ChoiceQuestion(:final options) => {
      'type': 'choice',
      'instructions': q.instructions,
      'criteria': options,
    },
    ScoreQuestion(:final levels) => {
      'type': 'score',
      'instructions': q.instructions,
      'criteria': levels,
    },
    YesNoQuestion() => {'type': 'noul', 'instructions': q.instructions},
  };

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
      throw const AiException(AiErrorKind.badResponse, 'No speech was heard');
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
