import 'package:drift/drift.dart';
import 'package:meta/meta.dart';

import 'db/database.dart';

/// Preferences. None of these are secret.
@immutable
class AppSettings {
  const AppSettings({
    this.onboarded = false,
    this.providerId,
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
      providerId: m['provider']?.isEmpty ?? true ? null : m['provider'],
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

  /// The active AI provider, or null to stay offline.
  final String? providerId;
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
    'provider': providerId ?? '',
    'hide_numbers': hideNumbers ? '1' : '0',
    'save_photos': keepPhotos ? '1' : '0',
    'ai_summaries': aiSummaries ? '1' : '0',
    'barcode_lookup': barcodeLookup ? '1' : '0',
    'language': language,
    'cuisines': cuisines.join(','),
  };

  AppSettings copyWith({
    bool? onboarded,
    String? Function()? providerId,
    bool? hideNumbers,
    bool? keepPhotos,
    bool? aiSummaries,
    bool? barcodeLookup,
    String? language,
    Set<String>? cuisines,
  }) => AppSettings(
    onboarded: onboarded ?? this.onboarded,
    providerId: providerId == null ? this.providerId : providerId(),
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

  Future<AppSettings> load() async => AppSettings.fromMap({
    for (final r in await _db.select(_db.settings).get()) r.key: r.value,
  });

  Future<void> save(AppSettings s) => _db.batch((b) {
    b.insertAll(_db.settings, [
      for (final e in s.toMap().entries)
        SettingsCompanion.insert(key: e.key, value: e.value),
    ], mode: InsertMode.insertOrReplace);
  });
}
