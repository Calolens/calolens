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
import 'foods.dart';
import 'secrets.dart';
import 'settings.dart';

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
  ),
);
final diaryProvider = Provider<DiaryRepository>(
  (ref) => DiaryRepository(ref.watch(databaseProvider)),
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

/// Providers the user can pick. IDs are stored, so never rename them.
enum AiVendor {
  sarvam('Sarvam AI', 'api.sarvam.ai'),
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
    openai => OpenAiCompatibleProvider.openAiModels,
    anthropic => AnthropicProvider.defaultModels,
    custom => const {},
  };
}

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
  final Map<AiJob, String> models;
  final String? baseUrl;
  final bool consented;

  bool get ready =>
      consented &&
      (vendor == AiVendor.custom
          ? baseUrl != null && models.isNotEmpty
          : hasKey);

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
    if (ref.read(settingsProvider).providerId == vendor.name) {
      await ref
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(providerId: () => null));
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

/// The provider in use with its setup, or null when the app stays offline.
class ActiveAi {
  const ActiveAi(this.provider, this.setup, this.name);

  final AiProvider provider;
  final ProviderSetup setup;

  /// Shown to the user, for example "Sarvam AI" or a custom host.
  final String name;
}

final activeAiProvider = FutureProvider<ActiveAi?>((ref) async {
  final vendor = AiVendor.parse(
    ref.watch(settingsProvider.select((s) => s.providerId)),
  );
  if (vendor == null) return null;
  final setup = (await ref.watch(providerSetupsProvider.future))[vendor]!;
  if (!setup.ready) return null;
  final key = await ref.watch(secretsProvider).read(apiKeyName(vendor.name));
  if (key == null && vendor != AiVendor.custom) return null;
  return ActiveAi(
    buildProvider(setup, key, adapter: ref.watch(aiHttpAdapterProvider)),
    setup,
    vendor == AiVendor.custom ? setup.host : vendor.label,
  );
});

/// The chosen provider while it waits for a new agreement, because the words to
/// agree to have changed since.
final agreeAgainProvider = Provider<({String path, String name})?>((ref) {
  final vendor = AiVendor.parse(
    ref.watch(settingsProvider.select((s) => s.providerId)),
  );
  final setup = ref.watch(providerSetupsProvider).value?[vendor];
  if (setup == null || setup.consented) return null;
  if (!setup.hasKey && setup.baseUrl == null) return null;
  return (
    path: '/ai/${setup.vendor.name}',
    name: setup.vendor == AiVendor.custom ? setup.host : setup.vendor.label,
  );
});

/// Cuisine IDs used in the food database.
const cuisineIds = ['south_indian', 'north_indian'];
