import 'package:ai_core/ai_core.dart';
import 'package:calolens/core/engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const sarvam = AiVendor.sarvam, google = AiVendor.google;
  const openai = AiVendor.openai, anthropic = AiVendor.anthropic;
  Engine best(Set<AiVendor> ready) => suggestedSetups(ready).first.parts;

  test('one key gets every job it can do', () {
    expect(engineOf(sarvam).keys, unorderedEquals(AiJob.values));
    expect(engineOf(google).keys, unorderedEquals(AiJob.values));
    expect(engineOf(openai).containsKey(AiJob.voice), isFalse);
    expect(engineOf(anthropic).containsKey(AiJob.speech), isFalse);
    expect(engineOf(anthropic).containsKey(AiJob.voice), isFalse);
  });

  test('two keys share the jobs', () {
    final e = best({sarvam, google});
    expect(e[AiJob.photo]!.vendor, google);
    // The photo is not shown to a second company.
    expect(e[AiJob.photoDecision]!.vendor, google);
    for (final j in [
      AiJob.text,
      AiJob.textDecision,
      AiJob.summary,
      AiJob.speech,
      AiJob.voice,
    ]) {
      expect(e[j]!.vendor, sarvam, reason: j.name);
    }
  });

  test('the lowest price with one key still reads meals well', () {
    final low = suggestedSetups({sarvam})
        .firstWhere((s) => s.kind == SetupKind.lowCost)
        .parts;
    expect(low[AiJob.photo]!.model, 'glm5.3-flash');
    expect(low[AiJob.text]!.model, 'glm5.3-flash');
    expect(low[AiJob.summary]!.model, 'sarvam-105b-conversations');
  });

  test('every suggestion names models its provider has for the job', () {
    for (var mask = 1; mask < 16; mask++) {
      final ready = {
        for (final (i, v) in [sarvam, google, openai, anthropic].indexed)
          if (mask & (1 << i) != 0) v,
      };
      final all = suggestedSetups(ready);
      expect(all, isNotEmpty);
      for (final s in all) {
        for (final MapEntry(key: job, value: p) in s.parts.entries) {
          expect(ready, contains(p!.vendor));
          final m = p.vendor.model(p.model);
          expect(m, isNotNull, reason: '${p.vendor} ${p.model}');
          expect(m!.jobs, contains(job), reason: '${p.model} $job');
        }
      }
      // No two cards do the same.
      for (final (i, a) in all.indexed) {
        for (final b in all.skip(i + 1)) {
          expect(sameEngine(a.parts, b.parts), isFalse);
        }
      }
    }
    expect(suggestedSetups({}), isEmpty);
  });

  test('the engine survives being saved', () {
    final e = best({sarvam, openai})
        .withPart(AiJob.voice, null)
        .withPart(
          AiJob.photo,
          const EnginePart(AiVendor.custom, 'my/model:7b'),
        );
    expect(decodeEngine(encodeEngine(e)), e);
    expect(decodeEngine(encodeEngine(const {})), isEmpty);
    // A broken or newer value never stops the app.
    expect(decodeEngine('not json'), isEmpty);
    expect(
      decodeEngine('{"photo":{"vendor":"nobody","model":"x"},"dance":null}'),
      isEmpty,
    );
  });

  test('a later key only gets the jobs that nobody has', () {
    final e = engineOf(anthropic).withPart(AiJob.summary, null);
    final more = e.filledWith(engineOf(sarvam));
    expect(more[AiJob.photo]!.vendor, anthropic);
    expect(more[AiJob.speech]!.vendor, sarvam);
    // Switched off by choice stays off.
    expect(more[AiJob.summary], isNull);
  });
}
