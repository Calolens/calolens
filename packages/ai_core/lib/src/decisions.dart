import 'package:meta/meta.dart';

import 'errors.dart';
import 'items.dart';

/// A fixed question for a decision model.
@immutable
sealed class Question {
  const Question(this.id, this.instructions);

  final String id;
  final String instructions;

  /// Option IDs, in order.
  List<String> get optionIds;
}

/// Pick one option. Keys of [options] are IDs, values describe them.
class ChoiceQuestion extends Question {
  const ChoiceQuestion(super.id, super.instructions, this.options);

  final Map<String, String> options;

  @override
  List<String> get optionIds => options.keys.toList();
}

/// Pick a level on an ordered scale, lowest first. IDs are "0", "1" and so on.
class ScoreQuestion extends Question {
  const ScoreQuestion(super.id, super.instructions, this.levels);

  final List<String> levels;

  @override
  List<String> get optionIds => [for (var i = 0; i < levels.length; i++) '$i'];
}

class YesNoQuestion extends Question {
  const YesNoQuestion(super.id, super.instructions);

  @override
  List<String> get optionIds => const ['yes', 'no'];
}

/// Probabilities for every option of one question.
@immutable
class Decision {
  const Decision(this.questionId, this.probabilities, {this.calibrated = true});

  final String questionId;
  final Map<String, double> probabilities;

  /// False when an ordinary LLM stated the numbers itself. Those are treated
  /// as weaker evidence.
  final bool calibrated;

  String get top =>
      probabilities.entries.reduce((a, b) => b.value > a.value ? b : a).key;
  double get topProbability => probabilities[top]!;

  /// Builds a decision only when the options match the question and the
  /// probabilities are usable.
  static Decision? tryParse(
    Question q,
    Object? probabilities, {
    bool calibrated = true,
  }) {
    if (probabilities is! Map) return null;
    final out = <String, double>{};
    for (final id in q.optionIds) {
      final p = probabilities[id];
      if (p == null) {
        out[id] = 0;
      } else if (p is num && p.isFinite && p >= 0 && p <= 1.001) {
        out[id] = p.toDouble();
      } else {
        return null;
      }
    }
    final sum = out.values.fold(0.0, (a, b) => a + b);
    if (sum < 0.5 || sum > 1.5) return null;
    return Decision(
      q.id,
      out.map((k, v) => MapEntry(k, v / sum)),
      calibrated: calibrated,
    );
  }
}

/// The JSON Schema for [questions] when an ordinary LLM answers them.
Map<String, Object?> decisionSchema(List<Question> questions) {
  Map<String, Object?> object(Map<String, Object?> props) => {
    'type': 'object',
    'additionalProperties': false,
    'required': props.keys.toList(),
    'properties': props,
  };
  return object({
    for (final q in questions)
      q.id: object({
        for (final o in q.optionIds) o: const {'type': 'number'},
      }),
  });
}

/// The question text given to an ordinary LLM.
String describeQuestions(List<Question> questions) {
  final out = StringBuffer();
  for (final q in questions) {
    out.writeln('Question ${q.id}: ${q.instructions}');
    switch (q) {
      case ChoiceQuestion(:final options):
        options.forEach((id, text) => out.writeln('- $id: $text'));
      case ScoreQuestion(:final levels):
        for (var i = 0; i < levels.length; i++) {
          out.writeln('- $i: ${levels[i]}');
        }
      case YesNoQuestion():
        out.writeln('- yes\n- no');
    }
  }
  out.write(
    'Reply with one JSON object: question ID to an object of option ID to '
    'probability.',
  );
  return out.toString();
}

/// Reads an ordinary LLM's answers. Questions it answered badly are left out.
List<Decision> parseLlmDecisions(String text, List<Question> questions) {
  final j = extractJson(text);
  final out = [
    for (final q in questions)
      ?Decision.tryParse(q, j[q.id], calibrated: false),
  ];
  if (out.isEmpty) {
    throw const AiException(AiErrorKind.badResponse, 'No usable answers');
  }
  return out;
}

/// A question for a decision model. Sarvam and Google take the same shape.
Map<String, Object?> typedQuestion(Question q) => switch (q) {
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

/// Reads the [answers] to [typedQuestion]s. Unusable ones are left out.
List<Decision> parseTypedDecisions(Object? answers, List<Question> questions) {
  if (answers is! Map) {
    throw const AiException(AiErrorKind.badResponse, 'No answers');
  }
  final out = <Decision>[];
  for (final q in questions) {
    final a = answers[q.id];
    if (a is! Map) continue;
    final yes = a['noul'];
    final d = Decision.tryParse(
      q,
      q is! YesNoQuestion
          ? a['probabilities']
          : yes is num
          ? {'yes': yes, 'no': 1 - yes}
          : null,
    );
    if (d != null) out.add(d);
  }
  if (out.isEmpty) {
    throw const AiException(AiErrorKind.badResponse, 'No usable answers');
  }
  return out;
}
