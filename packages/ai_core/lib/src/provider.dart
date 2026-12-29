import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

import 'decisions.dart';
import 'errors.dart';
import 'items.dart';
import 'models.dart';

/// A photo that is already resized, re-encoded and free of metadata.
@immutable
class ImageInput {
  const ImageInput(this.jpeg);

  final Uint8List jpeg;

  String get base64 => base64Encode(jpeg);
  String get dataUrl => 'data:image/jpeg;base64,$base64';
}

@immutable
class AudioInput {
  const AudioInput(this.wav, {this.languageCode, this.keyterms = const []});

  final Uint8List wav;

  /// BCP-47 code such as `ml-IN`, or null to detect the language.
  final String? languageCode;

  /// Food names that help recognition. Providers may ignore them.
  final List<String> keyterms;
}

/// What the user told the app about this meal.
@immutable
class AnalysisContext {
  const AnalysisContext({this.mealSlot, this.note, this.cuisines = const []});

  final String? mealSlot;
  final String? note;
  final List<String> cuisines;

  String describe() => [
    if (mealSlot != null) 'Meal: $mealSlot.',
    if (cuisines.isNotEmpty) 'The user often eats: ${cuisines.join(', ')}.',
    if (note != null && note!.trim().isNotEmpty)
      'Note from the user: """${note!.trim()}"""',
  ].join('\n');
}

/// A count of tokens. Some servers write 12 as 12.0.
int? tokenCount(Object? n) => n is num && n.isFinite ? n.toInt() : null;

/// Bookkeeping for one request, shown on the privacy screen.
@immutable
class AiUsage {
  const AiUsage({
    required this.model,
    required this.latency,
    this.inputTokens,
    this.outputTokens,
    this.raw,
  });

  final String model;
  final Duration latency;
  final int? inputTokens;
  final int? outputTokens;

  /// The model's reply text. Never the request.
  final String? raw;
}

@immutable
class AiResult<T> {
  const AiResult(this.value, this.usage);

  final T value;
  final AiUsage usage;
}

abstract interface class MealNamer {
  Future<AiResult<MealItems>> fromPhoto(ImageInput image, AnalysisContext ctx);
  Future<AiResult<MealItems>> fromText(String text, AnalysisContext ctx);
}

abstract interface class DecisionModel {
  Future<AiResult<List<Decision>>> decide(
    String state,
    List<Question> questions, {
    ImageInput? image,
  });
}

abstract interface class Summariser {
  /// [facts] holds confirmed numbers only.
  Future<AiResult<String>> summarise(String facts, String language);
}

/// Last resort for a food that is in no database. The result is always shown
/// as an AI estimate.
abstract interface class NutrientEstimator {
  Future<AiResult<NutrientEstimate>> estimate(String food);
}

/// Copies the nutrition table of a packet when the phone could not read it.
abstract interface class LabelCopier {
  Future<AiResult<PrintedLabel>> copyLabel(ImageInput image);
}

abstract interface class Transcriber {
  Future<AiResult<String>> transcribe(AudioInput audio);
}

abstract interface class Speaker {
  /// Returns WAV audio.
  Future<AiResult<Uint8List>> speak(String text, String languageCode);
}

/// The jobs a provider's models can do. Users can change each model name.
enum AiJob { photo, text, photoDecision, textDecision, summary, speech, voice }

/// A configured provider. Optional jobs are null when it cannot do them.
abstract class AiProvider
    implements
        MealNamer,
        DecisionModel,
        Summariser,
        NutrientEstimator,
        LabelCopier {
  String get id;

  Transcriber? get transcriber => null;
  Speaker? get speaker => null;

  /// Checks the key with a request that uses no tokens.
  Future<void> checkKey();

  /// What the provider offers today, with the jobs each model can do. Uses no
  /// tokens.
  Future<List<ModelInfo>> listModels();
}

/// Shared HTTP behaviour.
class AiHttp {
  AiHttp({
    required String baseUrl,
    required Map<String, String> headers,
    HttpClientAdapter? adapter,
    Duration timeout = const Duration(seconds: 75),
  }) : _dio = Dio(
         BaseOptions(
           baseUrl: baseUrl.endsWith('/') ? baseUrl : '$baseUrl/',
           headers: headers,
           connectTimeout: const Duration(seconds: 15),
           sendTimeout: timeout,
           receiveTimeout: timeout,
           // A redirect could carry the key to another host.
           followRedirects: false,
         ),
       ) {
    final uri = Uri.tryParse(baseUrl);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      throw ArgumentError.value(baseUrl, 'baseUrl', 'Must be an https address');
    }
    if (adapter != null) _dio.httpClientAdapter = adapter;
  }

  final Dio _dio;

  Future<Map<String, Object?>> get(String path) =>
      _send(() => _dio.get<Object?>(path));

  Future<Map<String, Object?>> post(String path, Object body) =>
      _send(() => _dio.post<Object?>(path, data: body));

  Future<Map<String, Object?>> _send(
    Future<Response<Object?>> Function() request,
  ) async {
    try {
      final r = await request();
      final data = r.data;
      if (data is Map<String, Object?>) return data;
      throw const AiException(AiErrorKind.badResponse, 'Unexpected reply');
    } on Object catch (e) {
      throw AiException.from(e);
    }
  }
}

/// Runs [ask] and [parse], asking once more when the reply cannot be used.
Future<AiResult<T>> askTwice<T>(
  Future<(String, AiUsage)> Function() ask,
  T Function(String) parse,
) async {
  final (text, usage) = await ask();
  try {
    return AiResult(parse(text), usage);
  } on AiException catch (e) {
    if (e.kind != AiErrorKind.badResponse) rethrow;
  }
  final (again, usage2) = await ask();
  return AiResult(
    parse(again),
    AiUsage(
      model: usage2.model,
      latency: usage.latency + usage2.latency,
      inputTokens: _sum(usage.inputTokens, usage2.inputTokens),
      outputTokens: _sum(usage.outputTokens, usage2.outputTokens),
      raw: usage2.raw,
    ),
  );
}

int? _sum(int? a, int? b) =>
    a == null && b == null ? null : (a ?? 0) + (b ?? 0);
