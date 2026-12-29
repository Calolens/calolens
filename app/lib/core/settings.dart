import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:food_core/food_core.dart';
import 'package:meta/meta.dart';

import 'db/database.dart';
import 'engine.dart';
import 'food_sources.dart';
import 'reminders.dart';
import 'units.dart';

/// The nutrients that people can choose to see. The data of many foods lacks
/// some of them.
enum Extra {
  fiber,
  sugar,
  satFat,
  sodium;

  double? of(Nutrients n) => switch (this) {
    fiber => n.fiber,
    sugar => n.sugar,
    satFat => n.satFat,
    sodium => n.sodiumMg,
  };
}

/// Preferences. None of these are secret.
@immutable
class AppSettings {
  const AppSettings({
    this.onboarded = false,
    this.startPage = '',
    this.newToCalories,
    this.engine = const {},
    this.hideNumbers = false,
    this.keepPhotos = true,
    this.aiSummaries = true,
    this.barcodeLookup = true,
    this.foodPictures = true,
    this.allPictures = false,
    this.foodSources = const FoodSources(),
    this.nutrients = const {Extra.fiber},
    this.appLanguage,
    this.language,
    this.guideLanguage,
    this.typesMeals = false,
    this.units = Units.metric,
    this.lockBackup = true,
    this.photosInBackup = false,
    this.cuisines = const {},
    this.logTip = 0,
    this.reminders = const ReminderSettings(),
    this.restSeconds = 120,
    this.lastBackup,
  });

  factory AppSettings.fromMap(Map<String, String> m) {
    bool flag(String k, bool d) => m[k] == null ? d : m[k] == '1';
    return AppSettings(
      onboarded: flag('onboarded', false),
      startPage: m['start_page'] ?? '',
      newToCalories: switch (m['new_to_calories']) {
        '1' => true,
        '0' => false,
        _ => null,
      },
      engine: decodeEngine(m['engine'] ?? '{}'),
      hideNumbers: flag('hide_numbers', false),
      keepPhotos: flag('save_photos', true),
      aiSummaries: flag('ai_summaries', true),
      barcodeLookup: flag('barcode_lookup', true),
      foodPictures: flag('food_pictures', true),
      allPictures: flag('all_pictures', false),
      foodSources: FoodSources.parse(m['food_sources']),
      nutrients: {
        for (final e in Extra.values)
          if ((m['nutrients'] ?? 'fiber').split(',').contains(e.name)) e,
      },
      appLanguage: _said(m['app_language']),
      // Before 0.7.0 English was stored without anyone choosing it.
      language: m['app_language'] == null && m['language'] == 'en-IN'
          ? null
          : _said(m['language']),
      guideLanguage: _said(m['guide_language']),
      typesMeals: flag('types_meals', false),
      units: Units.values.asNameMap()[m['units']] ?? Units.metric,
      lockBackup: flag('lock_backup', true),
      photosInBackup: flag('photos_in_backup', false),
      cuisines: {
        for (final c in (m['cuisines'] ?? '').split(','))
          if (c.isNotEmpty) c,
      },
      logTip: int.tryParse(m['log_tip'] ?? '') ?? 0,
      reminders: ReminderSettings.parse(m['reminders']),
      restSeconds: switch (int.tryParse(m['rest_seconds'] ?? '')) {
        final v? when restChoices.contains(v) => v,
        _ => 120,
      },
      lastBackup: DateTime.tryParse(m['last_backup'] ?? ''),
    );
  }

  static String? _said(String? v) => v == null || v.isEmpty ? null : v;

  final bool onboarded;

  /// The page of the onboarding that is open, to go on there after the app was
  /// closed.
  final String startPage;

  /// Whether the onboarding explains calories. Null until someone answered.
  final bool? newToCalories;

  /// Who does what. Empty to stay offline.
  final Engine engine;
  final bool hideNumbers;

  /// Stored as save_photos. Before 0.5.0 it was off unless chosen, and what is
  /// stored under the old name does not tell whether anyone chose it.
  final bool keepPhotos;
  final bool aiSummaries;
  final bool barcodeLookup;

  /// Whether pictures of foods may be downloaded. The small ones in the app are
  /// shown either way.
  final bool foodPictures;

  /// Whether all large pictures are kept on the phone, and new ones too.
  final bool allPictures;
  final FoodSources foodSources;

  /// What foods and meals show besides protein, carbs and fat.
  final Set<Extra> nutrients;

  /// The code of an app language. Null to follow the phone.
  final String? appLanguage;

  /// BCP-47 code for summaries and speech. Null to follow the app.
  final String? language;

  /// The code of the language of the guides. Null to follow the app.
  final String? guideLanguage;

  /// "Say or type" was last used with the keyboard, so it opens with it.
  final bool typesMeals;

  /// How amounts are shown and typed. They are always stored in metric units.
  final Units units;

  /// The last choices for a backup: a passphrase, and the photos of meals.
  final bool lockBackup, photosInBackup;
  final Set<String> cuisines;

  /// How often the Log sheet was opened, to say at some point that the button
  /// can be held. -1 for people who know.
  final int logTip;
  final ReminderSettings reminders;

  /// How long a rest between two sets lasts.
  final int restSeconds;
  static const restChoices = [60, 90, 120, 180];

  /// When a backup was last saved on this phone.
  final DateTime? lastBackup;

  Map<String, String> toMap() => {
    'onboarded': onboarded ? '1' : '0',
    'start_page': startPage,
    'new_to_calories': switch (newToCalories) {
      true => '1',
      false => '0',
      null => '',
    },
    'engine': encodeEngine(engine),
    'hide_numbers': hideNumbers ? '1' : '0',
    'save_photos': keepPhotos ? '1' : '0',
    'ai_summaries': aiSummaries ? '1' : '0',
    'barcode_lookup': barcodeLookup ? '1' : '0',
    'food_pictures': foodPictures ? '1' : '0',
    'all_pictures': allPictures ? '1' : '0',
    'food_sources': '$foodSources',
    'nutrients': [for (final e in nutrients) e.name].join(','),
    'app_language': appLanguage ?? '',
    'language': language ?? '',
    'guide_language': guideLanguage ?? '',
    'types_meals': typesMeals ? '1' : '0',
    'units': units.name,
    'lock_backup': lockBackup ? '1' : '0',
    'photos_in_backup': photosInBackup ? '1' : '0',
    'cuisines': cuisines.join(','),
    'log_tip': '$logTip',
    'reminders': reminders.encode(),
    'rest_seconds': '$restSeconds',
    'last_backup': lastBackup?.toIso8601String() ?? '',
  };

  AppSettings copyWith({
    bool? onboarded,
    String? startPage,
    bool? newToCalories,
    Engine? engine,
    bool? hideNumbers,
    bool? keepPhotos,
    bool? aiSummaries,
    bool? barcodeLookup,
    bool? foodPictures,
    bool? allPictures,
    FoodSources? foodSources,
    Set<Extra>? nutrients,
    String? language,
    String? guideLanguage,
    bool? typesMeals,
    Units? units,
    bool? lockBackup,
    bool? photosInBackup,
    Set<String>? cuisines,
    int? logTip,
    ReminderSettings? reminders,
    int? restSeconds,
    DateTime? lastBackup,
  }) => AppSettings(
    onboarded: onboarded ?? this.onboarded,
    startPage: startPage ?? this.startPage,
    newToCalories: newToCalories ?? this.newToCalories,
    engine: engine ?? this.engine,
    hideNumbers: hideNumbers ?? this.hideNumbers,
    keepPhotos: keepPhotos ?? this.keepPhotos,
    aiSummaries: aiSummaries ?? this.aiSummaries,
    barcodeLookup: barcodeLookup ?? this.barcodeLookup,
    foodPictures: foodPictures ?? this.foodPictures,
    allPictures: allPictures ?? this.allPictures,
    foodSources: foodSources ?? this.foodSources,
    nutrients: nutrients ?? this.nutrients,
    appLanguage: appLanguage,
    language: language ?? this.language,
    guideLanguage: guideLanguage ?? this.guideLanguage,
    typesMeals: typesMeals ?? this.typesMeals,
    units: units ?? this.units,
    lockBackup: lockBackup ?? this.lockBackup,
    photosInBackup: photosInBackup ?? this.photosInBackup,
    cuisines: cuisines ?? this.cuisines,
    logTip: logTip ?? this.logTip,
    reminders: reminders ?? this.reminders,
    restSeconds: restSeconds ?? this.restSeconds,
    lastBackup: lastBackup ?? this.lastBackup,
  );

  /// With the app in another language, or as the phone when null.
  AppSettings inLanguage(String? app, {required String? summaries}) =>
      AppSettings.fromMap({
        ...toMap(),
        'app_language': app ?? '',
        'language': summaries ?? '',
      });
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
