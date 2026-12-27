import 'package:ai_core/ai_core.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'db/database.dart';
import 'state.dart';

/// Costs in rupees, from the list prices the app was built with and before tax.
/// Used only for the estimate on the privacy screen. Null for providers that
/// charge in another currency.
ModelPrice? _rupees(AiVendor? v, String model, PriceUnit unit) {
  final p = v?.model(model)?.price;
  return p != null && p.currency == 'INR' && p.unit == unit ? p : null;
}

double? speechCost(AiVendor v, String model, Duration d) =>
    switch (_rupees(v, model, PriceUnit.minute)) {
      final p? => p.input * d.inMilliseconds / 60000,
      null => null,
    };

double? voiceCost(AiVendor v, String model, int characters) =>
    switch (_rupees(v, model, PriceUnit.thousandCharacters)) {
      final p? => p.input * characters / 1000,
      null => null,
    };

double? tokenCost(String providerId, AiUsage u) {
  final p = _rupees(
    AiVendor.parse(providerId),
    u.model,
    PriceUnit.millionTokens,
  );
  if (p == null || (u.inputTokens == null && u.outputTokens == null)) {
    return null;
  }
  return ((u.inputTokens ?? 0) * p.input +
          (u.outputTokens ?? 0) * (p.output ?? 0)) /
      1e6;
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
