import 'package:ai_core/ai_core.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'db/database.dart';
import 'state.dart';

/// Rupees per 1M tokens in and out. Copied from Sarvam's price list in
/// December 2026, before GST. Used only for the estimate on the privacy
/// screen.
const _sarvamTokenPrices = <String, (double, double)>{
  'gemma4': (35, 90),
  'sarvam-105b': (10, 25),
  'sarvam-prism': (4, 0),
  'clef': (20, 0),
};

/// Rs 0.49 per minute of speech and Rs 2 per 1,000 characters read aloud.
double speechCost(Duration d) => 0.49 * d.inMilliseconds / 60000;
double voiceCost(int characters) => 2 * characters / 1000;

double? tokenCost(String providerId, AiUsage u) {
  final p = providerId == 'sarvam' ? _sarvamTokenPrices[u.model] : null;
  if (p == null || (u.inputTokens == null && u.outputTokens == null)) {
    return null;
  }
  return ((u.inputTokens ?? 0) * p.$1 + (u.outputTokens ?? 0) * p.$2) / 1e6;
}

/// Runs AI calls and records what was sent where. Photos, audio and keys are
/// never recorded.
class AiLog {
  AiLog(this._db);

  final AppDatabase _db;

  Future<(AiResult<T>, String)> run<T>(
    String providerId,
    String kind,
    Future<AiResult<T>> Function() call, {
    double? cost,
  }) async {
    final id = const Uuid().v4();
    final clock = Stopwatch()..start();
    Future<void> record({AiUsage? usage, String? error}) => _db
        .into(_db.aiRuns)
        .insert(
          AiRunsCompanion.insert(
            id: id,
            kind: kind,
            providerId: providerId,
            model: usage?.model ?? '',
            latencyMs: clock.elapsedMilliseconds,
            inputTokens: Value(usage?.inputTokens),
            outputTokens: Value(usage?.outputTokens),
            costInr: Value(
              usage == null ? null : cost ?? tokenCost(providerId, usage),
            ),
            success: error == null,
            rawResponse: Value(usage?.raw ?? error),
            createdAt: DateTime.now(),
          ),
        );
    try {
      final r = await call();
      await record(usage: r.usage);
      return (r, id);
    } on Object catch (e) {
      final error = AiException.from(e);
      await record(error: error.kind.name);
      throw error;
    }
  }

  Future<void> correct(
    String runId,
    String field,
    String? ai,
    String? user,
  ) async {
    await _db
        .into(_db.corrections)
        .insert(
          CorrectionsCompanion.insert(
            id: const Uuid().v4(),
            aiRunId: runId,
            field: field,
            aiValue: Value(ai),
            userValue: Value(user),
            createdAt: DateTime.now(),
          ),
        );
    await (_db.update(_db.aiRuns)..where((t) => t.id.equals(runId))).write(
      const AiRunsCompanion(edited: Value(true)),
    );
  }

  Future<void> clear() => _db.transaction(() async {
    await _db.delete(_db.corrections).go();
    await _db.delete(_db.aiRuns).go();
  });
}

final aiLogProvider = Provider<AiLog>(
  (ref) => AiLog(ref.watch(databaseProvider)),
);
