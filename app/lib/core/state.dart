import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ai_core/ai_core.dart';
import 'package:dio/dio.dart' show HttpClientAdapter;
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bootstrap.dart';
import 'db/database.dart';
import 'diary.dart';
import 'engine.dart';
import 'foods.dart';
import 'secrets.dart';
import 'settings.dart';
import 'training.dart';

export 'engine.dart';

/// Set once at startup.
final appDataProvider = Provider<AppData>((_) => throw UnimplementedError());
final secretsProvider = Provider<SecretStore>((_) => const DeviceSecretStore());

/// Replaced in tests, so they never reach a real provider.
final aiHttpAdapterProvider = Provider<HttpClientAdapter?>((_) => null);

final databaseProvider = Provider<AppDatabase>(
  (ref) => ref.watch(appDataProvider).db,
);
final appDirProvider = Provider<Directory>(
  (ref) => ref.watch(appDataProvider).dir,
);
final foodsProvider = Provider<FoodRepository>(
  (ref) => FoodRepository(
    ref.watch(databaseProvider),
    ref.watch(appDataProvider).pack,
    sources: ref.watch(settingsProvider.select((s) => s.foodSources)),
  ),
);
final diaryProvider = Provider<DiaryRepository>(
  (ref) => DiaryRepository(ref.watch(databaseProvider)),
);

final trainingProvider = Provider<TrainingRepository>(
  (ref) => TrainingRepository(ref.watch(databaseProvider)),
);

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(appDataProvider).settings;

  Future<void> change(AppSettings Function(AppSettings) edit) async {
    state = edit(state);
    await SettingsStore(ref.read(databaseProvider)).save(state);
  }

  Future<void> reload() async =>
      state = await SettingsStore(ref.read(databaseProvider)).load();
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

/// Replaced in tests.
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);

/// The date of now, without a time. It moves on by itself at midnight and when
/// the app comes back to the front.
class Today extends Notifier<DateTime> {
  Timer? _midnight;

  @override
  DateTime build() {
    final life = AppLifecycleListener(onResume: refresh);
    ref.onDispose(() {
      life.dispose();
      _midnight?.cancel();
    });
    return _read();
  }

  void refresh() => state = _read();

  DateTime _read() {
    final now = ref.read(clockProvider)();
    _midnight?.cancel();
    _midnight = Timer(
      DateTime(now.year, now.month, now.day + 1).difference(now),
      refresh,
    );
    return DateTime(now.year, now.month, now.day);
  }
}

final todayProvider = NotifierProvider<Today, DateTime>(Today.new);

/// The meal of this time of day. Like [Today] it moves on by itself.
class MealTime extends Notifier<MealSlot> {
  Timer? _next;

  @override
  MealSlot build() {
    final life = AppLifecycleListener(onResume: refresh);
    ref.onDispose(() {
      life.dispose();
      _next?.cancel();
    });
    return _read();
  }

  void refresh() => state = _read();

  MealSlot _read() {
    final now = ref.read(clockProvider)(), slot = MealSlot.at(now);
    var next = DateTime(now.year, now.month, now.day, now.hour + 1);
    while (MealSlot.at(next) == slot) {
      next = DateTime(next.year, next.month, next.day, next.hour + 1);
    }
    _next?.cancel();
    _next = Timer(next.difference(now), refresh);
    return slot;
  }
}

final mealTimeProvider = NotifierProvider<MealTime, MealSlot>(MealTime.new);

/// The day the Diary shows and logs to. Today stays today after midnight.
class SelectedDay extends Notifier<DateTime> {
  DateTime? _today;

  @override
  DateTime build() {
    final now = ref.watch(todayProvider), day = stateOrNull ?? now;
    final follows = _today == null || day == _today;
    _today = now;
    return follows ? now : day;
  }

  /// Every choice is told, also of the day that is open already, so that the
  /// week strip can come back to it.
  @override
  bool updateShouldNotify(DateTime old, DateTime now) => true;

  void set(DateTime d) => state = DateTime(d.year, d.month, d.day);
  void today() => state = ref.read(todayProvider);
}

final selectedDayProvider = NotifierProvider<SelectedDay, DateTime>(
  SelectedDay.new,
);

/// What was eaten yesterday in this meal, while the one of today is empty.
final sameAgainProvider = Provider.autoDispose.family<List<Meal>, MealSlot>((
  ref,
  slot,
) {
  final day = ref.watch(todayProvider);
  final now = ref.watch(dayMealsProvider(day)).value;
  final before = ref.watch(dayMealsProvider(addDays(day, -1))).value;
  if (now == null || before == null || now.any((m) => m.slot == slot)) {
    return const [];
  }
  return [
    for (final m in before)
      if (m.slot == slot && m.entries.isNotEmpty) m,
  ];
});

final dayMealsProvider = StreamProvider.autoDispose
    .family<List<Meal>, DateTime>(
      (ref, day) => ref.watch(diaryProvider).watchDay(day),
    );
final photosProvider = StreamProvider.autoDispose<List<Meal>>(
  (ref) => ref.watch(diaryProvider).watchPhotos(),
);
final hasPhotosProvider = StreamProvider.autoDispose<bool>(
  (ref) => ref.watch(diaryProvider).watchHasPhotos(),
);
final goalProvider = StreamProvider.autoDispose.family<GoalRow?, DateTime>(
  (ref, day) => ref.watch(diaryProvider).watchGoal(day),
);
final favouritesProvider = StreamProvider.autoDispose<Set<String>>(
  (ref) => ref.watch(foodsProvider).watchFavourites(),
);

/// Raise this when the consent text changes, so users are asked again.
const consentVersion = 2;

/// Saved setup for one provider. The key itself stays in the Keystore.
class ProviderSetup {
  const ProviderSetup({
    required this.vendor,
    required this.hasKey,
    required this.models,
    this.baseUrl,
    this.consented = false,
  });

  final AiVendor vendor;
  final bool hasKey;

  /// For a check of the key. The engine says which model does which job.
  final Map<AiJob, String> models;
  final String? baseUrl;
  final bool consented;

  bool get ready =>
      consented &&
      (vendor == AiVendor.custom
          ? baseUrl != null && models.isNotEmpty
          : hasKey);

  /// The name of the model on a server of the user.
  String? get mainModel => models[AiJob.photo];

  /// Shown to the user, for example "Sarvam AI" or the host of a server.
  String get name => vendor == AiVendor.custom ? host : vendor.label;

  /// Where requests go, shown to the user.
  String get host => vendor == AiVendor.custom
      ? Uri.tryParse(baseUrl ?? '')?.host ?? ''
      : vendor.host;
}

class ProviderSetups extends AsyncNotifier<Map<AiVendor, ProviderSetup>> {
  @override
  Future<Map<AiVendor, ProviderSetup>> build() async {
    final db = ref.watch(databaseProvider),
        secrets = ref.watch(secretsProvider);
    final rows = {
      for (final r in await db.select(db.providerConfigs).get()) r.id: r,
    };
    return {
      for (final v in AiVendor.values)
        v: _setup(
          v,
          rows[v.name],
          hasKey: await secrets.read(apiKeyName(v.name)) != null,
        ),
    };
  }

  static ProviderSetup _setup(
    AiVendor v,
    ProviderConfigRow? r, {
    required bool hasKey,
  }) {
    final saved = r == null
        ? const <String, Object?>{}
        : jsonDecode(r.modelsJson) as Map<String, Object?>;
    return ProviderSetup(
      vendor: v,
      hasKey: hasKey,
      baseUrl: r?.baseUrl,
      consented: r?.consentedAt != null && r?.consentVersion == consentVersion,
      models: {
        ...v.defaultModels,
        for (final j in AiJob.values)
          if (saved[j.name] case final String m when m.isNotEmpty) j: m,
      },
    );
  }

  /// Stores the setup. [apiKey] goes to the Keystore only.
  Future<void> save(
    AiVendor vendor, {
    String? apiKey,
    String? baseUrl,
    Map<AiJob, String>? models,
    bool? consent,
  }) async {
    final db = ref.read(databaseProvider);
    if (apiKey != null) {
      await ref.read(secretsProvider).write(apiKeyName(vendor.name), apiKey);
    }
    final old = await (db.select(
      db.providerConfigs,
    )..where((t) => t.id.equals(vendor.name))).getSingleOrNull();
    await db
        .into(db.providerConfigs)
        .insertOnConflictUpdate(
          ProviderConfigRow(
            id: vendor.name,
            baseUrl: baseUrl ?? old?.baseUrl,
            modelsJson: models == null
                ? old?.modelsJson ?? '{}'
                : jsonEncode({
                    for (final e in models.entries) e.key.name: e.value,
                  }),
            consentedAt: switch (consent) {
              true => DateTime.now(),
              false => null,
              null => old?.consentedAt,
            },
            consentVersion: consent ?? false
                ? consentVersion
                : old?.consentVersion,
            updatedAt: DateTime.now(),
          ).toCompanion(false),
        );
    ref.invalidateSelf();
    await future;
  }

  /// Removes the key and the consent. Stops using the provider at once.
  Future<void> forget(AiVendor vendor) async {
    final db = ref.read(databaseProvider);
    await ref.read(secretsProvider).delete(apiKeyName(vendor.name));
    await (db.delete(
      db.providerConfigs,
    )..where((t) => t.id.equals(vendor.name))).go();
    if (ref.read(settingsProvider).engine.vendors.contains(vendor)) {
      await ref
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(engine: s.engine.without(vendor)));
    }
    ref.invalidateSelf();
    await future;
  }
}

final providerSetupsProvider =
    AsyncNotifierProvider<ProviderSetups, Map<AiVendor, ProviderSetup>>(
      ProviderSetups.new,
    );

AiProvider buildProvider(
  ProviderSetup s,
  String? apiKey, {
  HttpClientAdapter? adapter,
}) => switch (s.vendor) {
  AiVendor.sarvam => SarvamProvider(
    apiKey: apiKey!,
    models: s.models,
    adapter: adapter,
  ),
  AiVendor.google => GoogleProvider(
    apiKey: apiKey!,
    models: s.models,
    adapter: adapter,
  ),
  AiVendor.openai => OpenAiCompatibleProvider.openAi(
    apiKey: apiKey!,
    models: s.models,
    adapter: adapter,
  ),
  AiVendor.anthropic => AnthropicProvider(
    apiKey: apiKey!,
    models: s.models,
    adapter: adapter,
  ),
  AiVendor.custom => OpenAiCompatibleProvider(
    id: 'custom',
    baseUrl: s.baseUrl!,
    apiKey: apiKey,
    models: s.models,
    adapter: adapter,
  ),
};

/// The provider that does one job, with its setup.
class ActiveAi {
  const ActiveAi(this.provider, this.setup, this.name);

  final AiProvider provider;
  final ProviderSetup setup;

  /// Shown to the user, for example "Sarvam AI" or a custom host.
  final String name;
}

/// Who does a job now, or null when it stays on this phone.
final jobAiProvider = FutureProvider.family<ActiveAi?, AiJob>((ref, job) async {
  final part = ref.watch(settingsProvider.select((s) => s.engine[job]));
  if (part == null) return null;
  final setup = (await ref.watch(providerSetupsProvider.future))[part.vendor]!;
  if (!setup.ready) return null;
  final key = await ref
      .watch(secretsProvider)
      .read(apiKeyName(part.vendor.name));
  if (key == null && part.vendor != AiVendor.custom) return null;
  final own = ProviderSetup(
    vendor: setup.vendor,
    hasKey: setup.hasKey,
    baseUrl: setup.baseUrl,
    consented: setup.consented,
    // Only its own model, so that it cannot do a job of someone else.
    models: {job: part.model},
  );
  return ActiveAi(
    buildProvider(own, key, adapter: ref.watch(aiHttpAdapterProvider)),
    own,
    setup.name,
  );
});

/// Everyone who does something now. Empty when the app stays offline.
final receiversProvider = FutureProvider<List<ProviderSetup>>((ref) async {
  final setups = await ref.watch(providerSetupsProvider.future);
  final used = ref.watch(settingsProvider.select((s) => s.engine)).vendors;
  return [
    for (final v in AiVendor.values)
      if (used.contains(v) && setups[v]!.ready) setups[v]!,
  ];
});

/// The provider for a job, or for any job, while it waits for a new agreement,
/// because the words to agree to have changed since.
final agreeAgainProvider =
    Provider.family<({String path, String name})?, AiJob?>((ref, job) {
      final engine = ref.watch(settingsProvider.select((s) => s.engine));
      final setups = ref.watch(providerSetupsProvider).value;
      if (setups == null) return null;
      for (final v in job == null ? engine.vendors : {?engine[job]?.vendor}) {
        final setup = setups[v]!;
        if (setup.consented) continue;
        if (!setup.hasKey && setup.baseUrl == null) continue;
        return (path: '/ai/${v.name}', name: setup.name);
      }
      return null;
    });

/// The models a provider offers today. Asked for when a picker opens, and kept
/// until the app closes. A list that did not load gets another try next time.
final liveModelsProvider = FutureProvider.autoDispose
    .family<List<ModelInfo>, AiVendor>((ref, vendor) async {
      final setup = (await ref.watch(providerSetupsProvider.future))[vendor]!;
      if (!setup.ready) return const [];
      final key = await ref
          .watch(secretsProvider)
          .read(apiKeyName(vendor.name));
      final models = await buildProvider(
        setup,
        key,
        adapter: ref.watch(aiHttpAdapterProvider),
      ).listModels();
      ref.keepAlive();
      return models;
    }, retry: (_, _) => null);

/// Cuisine IDs used in the food database.
const cuisineIds = ['south_indian', 'north_indian'];
