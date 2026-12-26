import 'dart:convert';

import 'package:ai_core/ai_core.dart';
import 'package:flutter/foundation.dart' show immutable, mapEquals;

/// Providers the user can pick. IDs are stored, so never rename them.
enum AiVendor {
  sarvam('Sarvam AI', 'api.sarvam.ai'),
  google('Google', 'generativelanguage.googleapis.com'),
  openai('OpenAI', 'api.openai.com'),
  anthropic('Anthropic', 'api.anthropic.com'),
  custom('', '');

  const AiVendor(this.label, this.host);

  /// Product name, not translated. Empty for a custom address.
  final String label;
  final String host;

  static AiVendor? parse(String? id) =>
      values.where((v) => v.name == id).firstOrNull;

  Map<AiJob, String> get defaultModels => switch (this) {
    sarvam => SarvamProvider.defaultModels,
    google => GoogleProvider.defaultModels,
    openai => OpenAiCompatibleProvider.openAiModels,
    anthropic => AnthropicProvider.defaultModels,
    custom => const {},
  };

  /// The models the app was built with, best first.
  List<ModelInfo> get knownModels => switch (this) {
    sarvam => SarvamProvider.knownModels,
    google => GoogleProvider.knownModels,
    openai => OpenAiCompatibleProvider.knownOpenAiModels,
    anthropic => AnthropicProvider.knownModels,
    custom => const [],
  };

  ModelInfo? model(String id) =>
      knownModels.where((m) => m.id == id).firstOrNull;

  /// The jobs this provider has a model for. A server of the user could do
  /// everything except reading aloud, which the app cannot ask it for.
  Set<AiJob> get jobs => this == custom
      ? {...AiJob.values}.difference({AiJob.voice})
      : defaultModels.keys.toSet();
}

/// Who does one job, with which model.
@immutable
class EnginePart {
  const EnginePart(this.vendor, this.model);

  final AiVendor vendor;
  final String model;

  @override
  bool operator ==(Object other) =>
      other is EnginePart && other.vendor == vendor && other.model == model;

  @override
  int get hashCode => Object.hash(vendor, model);
}

/// Who does what. A job that is missing was never given to anyone. A job with
/// null was switched off, so a new key does not switch it on again. An empty
/// engine keeps everything on this phone.
typedef Engine = Map<AiJob, EnginePart?>;

String encodeEngine(Engine e) => jsonEncode({
  for (final p in e.entries)
    p.key.name: p.value == null ? null : [p.value!.vendor.name, p.value!.model],
});

/// Leaves out what this version does not know.
Engine decodeEngine(String json) {
  final Object? all;
  try {
    all = jsonDecode(json);
  } on FormatException {
    return const {};
  }
  if (all is! Map) return const {};
  final out = <AiJob, EnginePart?>{};
  for (final j in AiJob.values) {
    if (!all.containsKey(j.name)) continue;
    final p = all[j.name];
    if (p == null) {
      out[j] = null;
    } else if (p case [final String id, final String model]) {
      if (AiVendor.parse(id) case final v?) out[j] = EnginePart(v, model);
    }
  }
  return out;
}

/// Everything done by one provider, as far as it can. [main] is the model of a
/// server of the user.
Engine engineOf(AiVendor v, {String? main}) => v == AiVendor.custom
    ? {
        if (main != null)
          for (final j in v.jobs)
            // A model that chats seldom listens too.
            if (j != AiJob.speech) j: EnginePart(v, main),
      }
    : {for (final e in v.defaultModels.entries) e.key: EnginePart(v, e.value)};

extension EngineChanges on Engine {
  Set<AiVendor> get vendors => {for (final p in values) ?p?.vendor};

  Engine withPart(AiJob job, EnginePart? part) => {...this, job: part};

  /// Without [v]. Its jobs wait for someone else.
  Engine without(AiVendor v) => {
    for (final e in entries)
      if (e.value?.vendor != v) e.key: e.value,
  };

  /// Gives [other] only the jobs that nobody has and nobody switched off.
  Engine filledWith(Engine other) => {...other, ...this};
}

/// What a suggested setup is good at.
enum SetupKind { best, lowCost, onlyOne }

@immutable
class EngineSetup {
  const EngineSetup(this.kind, this.parts, {this.vendor});

  final SetupKind kind;
  final Engine parts;

  /// The one company of [SetupKind.onlyOne].
  final AiVendor? vendor;
}

/// Who to ask first for each job when several keys are there.
///
/// Speech, words and summaries go to Sarvam, which is made for Indian
/// languages and is the one tested here, see docs/model-checks.md. Photos go
/// to the larger general models. That order is a judgement from the
/// providers' own descriptions, not from a comparison.
const _best = <AiJob, List<AiVendor>>{
  AiJob.photo: [
    AiVendor.google,
    AiVendor.openai,
    AiVendor.anthropic,
    AiVendor.sarvam,
  ],
  AiJob.text: [
    AiVendor.sarvam,
    AiVendor.google,
    AiVendor.openai,
    AiVendor.anthropic,
  ],
  AiJob.textDecision: [
    AiVendor.sarvam,
    AiVendor.google,
    AiVendor.openai,
    AiVendor.anthropic,
  ],
  AiJob.summary: [
    AiVendor.sarvam,
    AiVendor.google,
    AiVendor.anthropic,
    AiVendor.openai,
  ],
  AiJob.speech: [AiVendor.sarvam, AiVendor.google, AiVendor.openai],
  AiJob.voice: [AiVendor.sarvam, AiVendor.google],
};

/// The cheapest models that can do a job, by list price in December 2026.
/// Sarvam 105B Conversations costs less than GLM 5.3 Flash, but it joined foods
/// and lost amounts when it read typed meals, so it only writes the summary.
const _cheap = <AiJob, List<EnginePart>>{
  AiJob.photo: _cheapChat,
  AiJob.text: _cheapChat,
  AiJob.summary: [
    EnginePart(AiVendor.openai, 'gpt-6-luna'),
    EnginePart(AiVendor.anthropic, 'claude-haiku-5-5'),
    EnginePart(AiVendor.sarvam, 'sarvam-105b-conversations'),
    EnginePart(AiVendor.google, 'gemini-3.5-flash-lite'),
  ],
  AiJob.photoDecision: [
    EnginePart(AiVendor.google, 'gemini-decision-2'),
    EnginePart(AiVendor.openai, 'gpt-6-luna'),
    EnginePart(AiVendor.sarvam, 'clef'),
    EnginePart(AiVendor.anthropic, 'claude-haiku-5-5'),
  ],
  AiJob.textDecision: [
    EnginePart(AiVendor.sarvam, 'sarvam-prism'),
    EnginePart(AiVendor.google, 'gemini-decision-2'),
    EnginePart(AiVendor.openai, 'gpt-6-luna'),
    EnginePart(AiVendor.anthropic, 'claude-haiku-5-5'),
  ],
  AiJob.speech: [
    EnginePart(AiVendor.google, 'gemini-transcribe-1'),
    EnginePart(AiVendor.openai, 'gpt-transcribe'),
    EnginePart(AiVendor.sarvam, 'saaras:v4'),
  ],
  AiJob.voice: [
    EnginePart(AiVendor.google, 'gemini-3.8-flash-lite-tts'),
    EnginePart(AiVendor.sarvam, 'bulbul:v4-flash'),
  ],
};

const _cheapChat = [
  EnginePart(AiVendor.openai, 'gpt-6-luna'),
  EnginePart(AiVendor.anthropic, 'claude-haiku-5-5'),
  EnginePart(AiVendor.sarvam, 'glm5.3-flash'),
  EnginePart(AiVendor.google, 'gemini-3.5-flash-lite'),
];

/// Setups worth offering to someone whose keys for [ready] work. [main] is the
/// model of a server of the user. Two setups are never the same.
List<EngineSetup> suggestedSetups(Set<AiVendor> ready, {String? main}) {
  final cloud = ready.difference({AiVendor.custom});
  final all = <EngineSetup>[
    if (cloud.isNotEmpty) ...[
      EngineSetup(SetupKind.best, _bestOf(cloud)),
      EngineSetup(SetupKind.lowCost, {
        for (final e in _cheap.entries)
          e.key: ?e.value.where((p) => cloud.contains(p.vendor)).firstOrNull,
      }),
    ],
    for (final v in AiVendor.values)
      if (ready.contains(v))
        EngineSetup(SetupKind.onlyOne, engineOf(v, main: main), vendor: v),
  ];
  final out = <EngineSetup>[];
  for (final s in all) {
    if (s.parts.isEmpty) continue;
    if (!out.any((o) => sameEngine(o.parts, s.parts))) out.add(s);
  }
  return out;
}

Engine _bestOf(Set<AiVendor> ready) {
  EnginePart? first(AiJob j) =>
      switch (_best[j]!.where(ready.contains).firstOrNull) {
        final v? => EnginePart(v, v.defaultModels[j]!),
        null => null,
      };
  final photo = first(AiJob.photo)!;
  // The photo stays with the one company that has it, unless that has no
  // decision model and another does.
  final decides = [
    photo.vendor,
    ..._best[AiJob.textDecision]!.where(ready.contains),
  ];
  final judge = decides.firstWhere(
    (v) => v != AiVendor.anthropic,
    orElse: () => photo.vendor,
  );
  return {
    AiJob.photo: photo,
    AiJob.photoDecision: EnginePart(
      judge,
      judge.defaultModels[AiJob.photoDecision]!,
    ),
    for (final j in [
      AiJob.text,
      AiJob.textDecision,
      AiJob.summary,
      AiJob.speech,
      AiJob.voice,
    ])
      j: ?first(j),
  };
}

/// Whether two engines give every job to the same model. A job that is off
/// counts like one that nobody has.
bool sameEngine(Engine a, Engine b) {
  Map<AiJob, EnginePart> on(Engine e) => {
    for (final p in e.entries) p.key: ?p.value,
  };
  return mapEquals(on(a), on(b));
}
