import 'package:drift/drift.dart' show OrderingTerm;
import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ai_log.dart';
import '../../core/db/database.dart';
import '../../core/settings.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../quick_match/quick_match_card.dart';

const appVersion = '0.1.0';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(settingsProvider);
    final ai = ref.watch(activeAiProvider).value;
    void change(AppSettings Function(AppSettings) f) =>
        ref.read(settingsProvider.notifier).change(f);

    Widget link(IconData icon, String title, String path, [String? note]) =>
        ListTile(
          leading: Icon(icon),
          title: Text(title),
          subtitle: note == null ? null : Text(note),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(path),
        );
    Widget toggle(
      String title,
      String note, {
      required bool value,
      required void Function(bool) onChanged,
    }) => SwitchListTile(
      title: Text(title),
      subtitle: Text(note),
      value: value,
      onChanged: onChanged,
    );
    // Each row is its own area for screen readers. Otherwise the areas of the
    // rows in a card overlap.
    Widget group(List<Widget> children) => Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final c in children) Semantics(container: true, child: c),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: PageBody(
        children: [
          group([
            link(
              Icons.auto_awesome_outlined,
              l.aiTitle,
              '/ai',
              ai?.name ?? l.offlineNow,
            ),
            link(Icons.flag_outlined, l.goalTitle, '/goal'),
          ]),
          SectionTitle(l.summaries),
          group([
            toggle(
              l.aiSummaries,
              l.aiSummariesNote,
              value: s.aiSummaries,
              onChanged: (v) => change((s) => s.copyWith(aiSummaries: v)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: DropdownButtonFormField<String>(
                initialValue: s.language,
                decoration: InputDecoration(labelText: l.summaryLanguage),
                items: [
                  for (final e in SarvamProvider.summaryLanguages.entries)
                    DropdownMenuItem(value: e.key, child: Text(e.value)),
                ],
                onChanged: (v) => change((s) => s.copyWith(language: v)),
              ),
            ),
          ]),
          const SizedBox(height: 16),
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
                  onSelected: (on) => change(
                    (s) => s.copyWith(
                      cuisines: on
                          ? {...s.cuisines, c}
                          : ({...s.cuisines}..remove(c)),
                    ),
                  ),
                ),
            ],
          ),
          SectionTitle(l.privacyAndNumbers),
          group([
            toggle(
              l.hideNumbers,
              l.hideNumbersNote,
              value: s.hideNumbers,
              onChanged: (v) => change((s) => s.copyWith(hideNumbers: v)),
            ),
            toggle(
              l.keepPhotos,
              l.keepPhotosNote,
              value: s.keepPhotos,
              onChanged: (v) => change((s) => s.copyWith(keepPhotos: v)),
            ),
            toggle(
              l.barcodeLookup,
              l.barcodeLookupNote,
              value: s.barcodeLookup,
              onChanged: (v) => change((s) => s.copyWith(barcodeLookup: v)),
            ),
            link(Icons.receipt_long_outlined, l.aiActivity, '/privacy'),
          ]),
          SectionTitle(l.dataTitle),
          group([
            link(Icons.save_outlined, l.backupTitle, '/backup'),
            link(Icons.source_outlined, l.sourcesTitle, '/sources'),
          ]),
          const SizedBox(height: 24),
          Text(
            '${l.notMedical}\n\nCaloLens $appVersion',
            style: context.text.bodySmall,
          ),
        ],
      ),
    );
  }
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

    return Scaffold(
      appBar: AppBar(title: Text(l.aiActivity)),
      body: PageBody(
        children: [
          Text(l.privacyIntro),
          if (runs.isEmpty) ...[
            const SizedBox(height: 24),
            Text(l.nothingSent, style: context.text.titleMedium),
          ],
          for (final e in byProvider.entries) ...[
            SectionTitle(name(e.key)),
            Text(l.requests(e.value.length)),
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
          if (runs.isNotEmpty) ...[
            SectionTitle(l.latestRequests),
            Card(
              child: Column(
                children: [
                  for (final r in runs.take(30))
                    ListTile(
                      dense: true,
                      title: Text(
                        r.success ? kind(r.kind) : l.failed(kind(r.kind)),
                      ),
                      subtitle: Text(
                        [
                          name(r.providerId),
                          if (r.model.isNotEmpty) r.model,
                          DateFormat(
                            'd MMM, HH:mm',
                            l.localeName,
                          ).format(r.createdAt),
                        ].join(' · '),
                      ),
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
                }
              },
              child: Text(l.deleteHistory),
            ),
          ],
        ],
      ),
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
    return Scaffold(
      appBar: AppBar(title: Text(l.sourcesTitle)),
      body: PageBody(
        children: [
          for (final (title, body) in [
            ('USDA FoodData Central', l.usdaBody),
            (l.recipesTitle, l.recipesBody),
            ('Open Food Facts', l.offBody),
            (l.quickMatch, l.quickMatchSource),
          ]) ...[SectionTitle(title), Text(body)],
          SectionTitle(l.rangesTitle),
          Text(l.rangesBody),
          const SizedBox(height: 24),
          Text(
            l.databaseVersion(info['version'] ?? ''),
            style: context.text.bodySmall,
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => showLicensePage(
              context: context,
              applicationName: 'CaloLens',
              applicationVersion: appVersion,
              applicationLegalese: l.legalese,
            ),
            child: Text(l.softwareLicences),
          ),
        ],
      ),
    );
  }
}
