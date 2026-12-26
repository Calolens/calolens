import 'package:drift/drift.dart' show OrderingTerm;
import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ai_log.dart';
import '../../core/db/database.dart';
import '../../core/motion.dart';
import '../../core/settings.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/theme_mode.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../quick_match/quick_match_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(settingsProvider);
    final ai = ref.watch(activeAiProvider).value;
    final goal = ref
        .watch(goalProvider(DateUtils.dateOnly(DateTime.now())))
        .value;
    void change(AppSettings Function(AppSettings) f) =>
        ref.read(settingsProvider.notifier).change(f);

    Widget link(IconData icon, String title, String path, [String? note]) =>
        _Tile(
          icon: icon,
          title: title,
          note: note,
          onTap: () => context.push(path),
          trailing: Icon(
            Icons.chevron_right_rounded,
            color: context.colors.onSurfaceVariant,
          ),
        );
    Widget toggle(
      IconData icon,
      String title,
      String note, {
      required bool value,
      required void Function(bool) onChanged,
    }) {
      void flip() {
        Feel.select();
        onChanged(!value);
      }

      return MergeSemantics(
        child: _Tile(
          icon: icon,
          title: title,
          note: note,
          onTap: flip,
          trailing: Switch(value: value, onChanged: (_) => flip()),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageBody(
          children: [
            LargeTitle(l.settings),
            _Group([
              link(
                Icons.auto_awesome_outlined,
                l.aiTitle,
                '/ai',
                ai?.name ?? l.offlineNow,
              ),
              link(
                Icons.flag_outlined,
                l.goalTitle,
                '/goal',
                goal == null || s.hideNumbers ? null : l.kcal(fmt(goal.kcal)),
              ),
            ]),
            SectionTitle(l.appearance),
            ValueListenableBuilder(
              valueListenable: themeMode,
              builder: (context, mode, _) => Segments(
                options: [
                  (ThemeMode.system, l.themeAutomatic),
                  (ThemeMode.light, l.themeLight),
                  (ThemeMode.dark, l.themeDark),
                ],
                value: mode,
                onChanged: setThemeMode,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: Text(l.themeNote, style: context.text.bodySmall),
            ),
            SectionTitle(l.summaries),
            _Group([
              toggle(
                Icons.notes_rounded,
                l.aiSummaries,
                l.aiSummariesNote,
                value: s.aiSummaries,
                onChanged: (v) => change((s) => s.copyWith(aiSummaries: v)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                child: ChoiceField<String>(
                  label: l.summaryLanguage,
                  value: s.language,
                  options: [
                    for (final e in SarvamProvider.summaryLanguages.entries)
                      (e.key, e.value),
                  ],
                  onChanged: (v) => change((s) => s.copyWith(language: v)),
                ),
              ),
            ]),
            const SizedBox(height: 12),
            const QuickMatchCard(),
            SectionTitle(l.foodISeeMost),
            Wrap(
              spacing: 8,
              children: [
                for (final c in cuisineIds)
                  FilterChip(
                    label: Text(switch (c) {
                      'south_indian' => l.southIndian,
                      _ => l.northIndian,
                    }),
                    selected: s.cuisines.contains(c),
                    onSelected: (on) {
                      Feel.select();
                      change(
                        (s) => s.copyWith(
                          cuisines: on
                              ? {...s.cuisines, c}
                              : ({...s.cuisines}..remove(c)),
                        ),
                      );
                    },
                  ),
              ],
            ),
            SectionTitle(l.privacyAndNumbers),
            _Group([
              toggle(
                Icons.visibility_off_outlined,
                l.hideNumbers,
                l.hideNumbersNote,
                value: s.hideNumbers,
                onChanged: (v) => change((s) => s.copyWith(hideNumbers: v)),
              ),
              toggle(
                Icons.photo_outlined,
                l.keepPhotos,
                l.keepPhotosNote,
                value: s.keepPhotos,
                onChanged: (v) => change((s) => s.copyWith(keepPhotos: v)),
              ),
              toggle(
                Icons.qr_code_scanner_rounded,
                l.barcodeLookup,
                l.barcodeLookupNote,
                value: s.barcodeLookup,
                onChanged: (v) => change((s) => s.copyWith(barcodeLookup: v)),
              ),
              link(Icons.receipt_long_outlined, l.aiActivity, '/privacy'),
            ]),
            SectionTitle(l.dataTitle),
            _Group([
              link(Icons.lock_outline_rounded, l.backupTitle, '/backup'),
              link(Icons.menu_book_outlined, l.sourcesTitle, '/sources'),
            ]),
            const SizedBox(height: 24),
            Text(
              '${l.notMedical}\n\nCaloLens $appVersion',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => CloudCard(
    padding: const EdgeInsets.all(8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Each row is its own area for screen readers. Otherwise the areas of
        // the rows in a card overlap.
        for (final c in children) Semantics(container: true, child: c),
      ],
    ),
  );
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.note,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? note;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Pressable(
    borderRadius: Radii.field,
    scale: 0.985,
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          spacing: 14,
          children: [
            IconDisc(icon),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(title, style: context.text.labelLarge),
                  if (note != null) Text(note!, style: context.text.bodySmall),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    ),
  );
}

final _runsProvider = StreamProvider.autoDispose<List<AiRunRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.aiRuns,
  )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
});

/// What was sent to which provider, and what it probably cost.
class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final runs = ref.watch(_runsProvider).value ?? const <AiRunRow>[];
    final byProvider = <String, List<AiRunRow>>{};
    for (final r in runs) {
      (byProvider[r.providerId] ??= []).add(r);
    }
    String name(String id) {
      final v = AiVendor.parse(id);
      return v == null || v == AiVendor.custom ? l.customServer : v.label;
    }

    String kind(String k) => switch (k) {
      'photo' => l.kindPhoto,
      'text' => l.kindText,
      'decide' => l.kindDecide,
      'summary' => l.kindSummary,
      'speech' => l.kindSpeech,
      'voice' => l.kindVoice,
      'estimate' => l.kindEstimate,
      _ => k,
    };

    return AppPage(
      title: l.aiActivity,
      children: [
        Text(l.privacyIntro, style: context.text.bodyMedium),
        const SizedBox(height: 16),
        if (runs.isEmpty)
          CloudCard(
            child: Row(
              spacing: 14,
              children: [
                const IconDisc(Icons.check_rounded),
                Expanded(
                  child: Text(l.nothingSent, style: context.text.titleMedium),
                ),
              ],
            ),
          ),
        for (final e in byProvider.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CloudCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 4,
                children: [
                  Text(name(e.key), style: context.text.titleMedium),
                  Text(
                    l.requests(e.value.length),
                    style: context.text.bodyMedium,
                  ),
                  if (e.key == AiVendor.sarvam.name)
                    Text(
                      l.estimatedCost(
                        e.value
                            .fold(0.0, (a, r) => a + (r.costInr ?? 0))
                            .toStringAsFixed(2),
                      ),
                      style: context.text.bodySmall,
                    ),
                ],
              ),
            ),
          ),
        if (runs.isNotEmpty) ...[
          SectionTitle(l.latestRequests),
          CloudCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                for (final r in runs.take(30))
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        r.success ? kind(r.kind) : l.failed(kind(r.kind)),
                        style: context.text.labelLarge,
                      ),
                      Text(
                        [
                          name(r.providerId),
                          if (r.model.isNotEmpty) r.model,
                          '${DateFormat('d MMM', l.localeName).format(r.createdAt)}, ${l.time(r.createdAt)}',
                        ].join(' · '),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () async {
              if (await confirm(
                context,
                title: l.deleteHistoryTitle,
                body: l.deleteHistoryBody,
                action: l.delete,
              )) {
                await ref.read(aiLogProvider).clear();
                Feel.warn();
              }
            },
            child: Text(l.deleteHistory),
          ),
        ],
      ],
    );
  }
}

final _packInfoProvider = FutureProvider.autoDispose<Map<String, String>>(
  (ref) => ref.watch(foodsProvider).packInfo(),
);

class SourcesScreen extends ConsumerWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final info = ref.watch(_packInfoProvider).value ?? const {};
    return AppPage(
      title: l.sourcesTitle,
      children: [
        for (final (title, body) in [
          ('USDA FoodData Central', l.usdaBody),
          (l.recipesTitle, l.recipesBody),
          ('Open Food Facts', l.offBody),
          (l.quickMatch, l.quickMatchSource),
          (l.rangesTitle, l.rangesBody),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CloudCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 6,
                children: [
                  Semantics(
                    header: true,
                    child: Text(title, style: context.text.titleMedium),
                  ),
                  Text(body, style: context.text.bodyMedium),
                ],
              ),
            ),
          ),
        const SizedBox(height: 4),
        OutlinedButton(
          onPressed: () => showLicensePage(
            context: context,
            applicationName: 'CaloLens',
            applicationVersion: appVersion,
            applicationLegalese: l.legalese,
          ),
          child: Text(l.softwareLicences),
        ),
        const SizedBox(height: 16),
        Text(
          l.databaseVersion(info['version'] ?? ''),
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
        ),
      ],
    );
  }
}
