import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:meta/meta.dart';

import 'db/database.dart';
import 'engine.dart';

/// Preferences. None of these are secret.
@immutable
class AppSettings {
  const AppSettings({
    this.onboarded = false,
    this.engine = const {},
    this.hideNumbers = false,
    this.keepPhotos = true,
    this.aiSummaries = true,
    this.barcodeLookup = true,
    this.language = 'en-IN',
    this.cuisines = const {},
  });

  factory AppSettings.fromMap(Map<String, String> m) {
    bool flag(String k, bool d) => m[k] == null ? d : m[k] == '1';
    return AppSettings(
      onboarded: flag('onboarded', false),
      engine: decodeEngine(m['engine'] ?? '{}'),
      hideNumbers: flag('hide_numbers', false),
      keepPhotos: flag('save_photos', true),
      aiSummaries: flag('ai_summaries', true),
      barcodeLookup: flag('barcode_lookup', true),
      language: m['language'] ?? 'en-IN',
      cuisines: {
        for (final c in (m['cuisines'] ?? '').split(','))
          if (c.isNotEmpty) c,
      },
    );
  }

  final bool onboarded;

  /// Who does what. Empty to stay offline.
  final Engine engine;
  final bool hideNumbers;

  /// Stored as save_photos. Before 0.5.0 it was off unless chosen, and what is
  /// stored under the old name does not tell whether anyone chose it.
  final bool keepPhotos;
  final bool aiSummaries;
  final bool barcodeLookup;

  /// BCP-47 code for summaries and speech.
  final String language;
  final Set<String> cuisines;

  Map<String, String> toMap() => {
    'onboarded': onboarded ? '1' : '0',
    'engine': encodeEngine(engine),
    'hide_numbers': hideNumbers ? '1' : '0',
    'save_photos': keepPhotos ? '1' : '0',
    'ai_summaries': aiSummaries ? '1' : '0',
    'barcode_lookup': barcodeLookup ? '1' : '0',
    'language': language,
    'cuisines': cuisines.join(','),
  };

  AppSettings copyWith({
    bool? onboarded,
    Engine? engine,
    bool? hideNumbers,
    bool? keepPhotos,
    bool? aiSummaries,
    bool? barcodeLookup,
    String? language,
    Set<String>? cuisines,
  }) => AppSettings(
    onboarded: onboarded ?? this.onboarded,
    engine: engine ?? this.engine,
    hideNumbers: hideNumbers ?? this.hideNumbers,
    keepPhotos: keepPhotos ?? this.keepPhotos,
    aiSummaries: aiSummaries ?? this.aiSummaries,
    barcodeLookup: barcodeLookup ?? this.barcodeLookup,
    language: language ?? this.language,
    cuisines: cuisines ?? this.cuisines,
  );
}

class SettingsStore {
  const SettingsStore(this._db);

  final AppDatabase _db;

  Future<AppSettings> load() async {
    final all = {
      for (final r in await _db.select(_db.settings).get()) r.key: r.value,
    };
    final s = AppSettings.fromMap(all);
    if (all.containsKey('engine')) return s;
    // Before 0.6.0 one provider did everything it could.
    final v = AiVendor.parse(all['provider']);
    return v == null ? s : s.copyWith(engine: await _oldEngine(v));
  }

  /// The old setup, with the model names people could type.
  Future<Engine> _oldEngine(AiVendor v) async {
    final row = await (_db.select(
      _db.providerConfigs,
    )..where((t) => t.id.equals(v.name))).getSingleOrNull();
    final typed = row == null ? null : jsonDecode(row.modelsJson);
    return {
      ...engineOf(v),
      if (typed is Map)
        for (final j in v.jobs)
          if (typed[j.name] case final String m when m.isNotEmpty)
            j: EnginePart(v, m),
    };
  }

  Future<void> save(AppSettings s) => _db.batch((b) {
    b.insertAll(_db.settings, [
      for (final e in s.toMap().entries)
        SettingsCompanion.insert(key: e.key, value: e.value),
    ], mode: InsertMode.insertOrReplace);
  });
}
