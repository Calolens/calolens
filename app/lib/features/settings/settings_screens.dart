import 'package:ai_core/ai_core.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/dishes.dart';
import '../../core/signs.dart';
import '../../core/ai_log.dart';
import '../../core/db/database.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/settings.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/food_picture.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/not_opened.dart';
import '../../widgets/surfaces.dart';
import '../quick_match/quick_match_card.dart';
import '../../widgets/choice_row.dart';
import '../../widgets/pill_label.dart';

/// Every choice of the app, the ones people change most at the top.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(settingsProvider);
    final ai = ref.watch(activeAiProvider);
    final again = ref.watch(agreeAgainProvider);
    final goal = ref.watch(goalProvider(ref.watch(todayProvider)));
    void change(AppSettings Function(AppSettings) f) =>
        ref.read(settingsProvider.notifier).change(f);
    // Large words need the room of the icon.
    IconData? sign(IconData icon) => context.largeText ? null : icon;

    Widget link(IconData icon, String title, String path, [String? note]) =>
        RowTile(
          icon: sign(icon),
          title: title,
          note: note,
          onTap: () => context.push(path),
        );
    Widget toggle(
      IconData icon,
      String title,
      String note, {
      required bool value,
      required AppSettings Function(AppSettings, bool) set,
    }) {
      void flip() {
        Feel.select();
        change((s) => set(s, !value));
      }

      return MergeSemantics(
        child: RowTile(
          icon: sign(icon),
          title: title,
          note: note,
          onTap: flip,
          isButton: false,
          trailing: Switch(value: value, onChanged: (_) => flip()),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PageBody(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Gap.x18),
              child: Semantics(
                header: true,
                // One long word, which must not break on a small phone.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(l.settings, style: context.text.displaySmall),
                ),
              ),
            ),
            _Rows([
              link(
                AppIcons.goal,
                l.goalTitle,
                '/goal',
                goal.value == null
                    ? goal.hasValue
                          ? l.goalNotSet
                          : null
                    : s.hideNumbers
                    ? null
                    : l.perDay(fmt(goal.value!.kcal)),
              ),
              link(
                ai.value == null
                    ? AppIcons.sparkle
                    : vendorSign(ai.value!.setup.vendor),
                l.aiTitle,
                again?.path ?? '/ai',
                again != null
                    ? l.agreeAgain(again.name)
                    : ai.value?.name ?? (ai.hasValue ? l.offlineNow : null),
              ),
            ]),
            SectionTitle(l.summaries),
            _Rows([
              toggle(
                AppIcons.notes,
                l.aiSummaries,
                ai.hasValue && ai.value == null
                    ? l.aiSummariesOffline
                    : l.aiSummariesNote,
                value: s.aiSummaries,
                set: (s, v) => s.copyWith(aiSummaries: v),
              ),
              ChoiceRow<String>(
                icon: sign(AppIcons.translate),
                title: l.summaryLanguage,
                value: s.language,
                options: [
                  for (final e in SarvamProvider.summaryLanguages.entries)
                    (e.key, e.value),
                ],
                onChanged: (v) => change((s) => s.copyWith(language: v)),
              ),
            ]),
            SectionTitle(l.foodISeeMost),
            Wrap(
              spacing: Gap.x9,
              runSpacing: Gap.x7,
              children: [
                for (final c in cuisineIds)
                  _CuisineChip(
                    switch (c) {
                      'south_indian' => l.southIndian,
                      _ => l.northIndian,
                    },
                    on: s.cuisines.contains(c),
                    onChanged: (on) => change(
                      (s) => s.copyWith(
                        cuisines: on
                            ? {...s.cuisines, c}
                            : ({...s.cuisines}..remove(c)),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Gap.x7),
            Text(l.foodISeeMostNote, style: context.text.bodySmall),
            const SizedBox(height: Gap.x42),
            const QuickMatchCard(),
            SectionTitle(l.privacyAndNumbers),
            _Rows([
              toggle(
                AppIcons.eyeOff,
                l.hideNumbers,
                l.hideNumbersNote,
                value: s.hideNumbers,
                set: (s, v) => s.copyWith(hideNumbers: v),
              ),
              toggle(
                AppIcons.photo,
                l.keepPhotos,
                l.keepPhotosNote,
                value: s.keepPhotos,
                set: (s, v) => s.copyWith(keepPhotos: v),
              ),
              link(AppIcons.gallery, l.photosTitle, '/photos', l.photosNote),
              toggle(
                AppIcons.barcode,
                l.barcodeLookup,
                l.barcodeLookupNote,
                value: s.barcodeLookup,
                set: (s, v) => s.copyWith(barcodeLookup: v),
              ),
              link(
                AppIcons.receipt,
                l.aiActivity,
                '/privacy',
                l.aiActivityNote,
              ),
            ]),
            SectionTitle(l.dataTitle),
            _Rows([
              link(AppIcons.lock, l.backupTitle, '/backup', l.backupNote),
              link(AppIcons.book, l.sourcesTitle, '/sources'),
            ]),
            const SizedBox(height: Gap.x42),
            Text(l.notMedical, style: context.text.bodySmall),
            const SizedBox(height: Gap.x9),
            Text('CaloLens $appVersion', style: context.text.bodySmall),
          ],
        ),
      ),
    );
  }
}

/// Rows that belong together.
class _Rows extends StatelessWidget {
  const _Rows(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Gap.x7,
    children: [
      // Each row is its own area for screen readers.
      for (final c in children) Semantics(container: true, child: c),
    ],
  );
}

class _CuisineChip extends StatelessWidget {
  const _CuisineChip(this.name, {required this.on, required this.onChanged});

  final String name;
  final bool on;
  final void Function(bool) onChanged;

  @override
  Widget build(BuildContext context) => FilterChip(
    label: Text(name),
    selected: on,
    onSelected: (v) {
      Feel.select();
      onChanged(v);
    },
  );
}

final _runsProvider = StreamProvider.autoDispose<List<AiRunRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.aiRuns,
  )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
});

String _provider(BuildContext context, String id) {
  final v = AiVendor.parse(id);
  return v == null || v == AiVendor.custom ? context.l.customServer : v.label;
}

/// What was sent to which provider, and what it probably cost.
class PrivacyScreen extends ConsumerStatefulWidget {
  const PrivacyScreen({super.key});

  @override
  ConsumerState<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends ConsumerState<PrivacyScreen> {
  /// How many requests the list shows.
  int _shown = 30;

  Future<void> _clear() async {
    final l = context.l, db = ref.read(databaseProvider);
    final runs = await db.select(db.aiRuns).get();
    final corrections = await db.select(db.corrections).get();
    await ref.read(aiLogProvider).clear();
    Feel.warn();
    if (!mounted) return;
    showMessage(
      context,
      l.historyDeleted,
      action: MessageAction(
        label: l.undo,
        onPressed: () => db.batch(
          (b) => b
            ..insertAll(db.aiRuns, runs)
            ..insertAll(db.corrections, corrections),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, loaded = ref.watch(_runsProvider);
    final runs = loaded.value;
    if (loaded.hasError) {
      return NotOpened(
        title: l.aiActivity,
        problem: l.historyFailed,
        retry: () => ref.refresh(_runsProvider.future),
      );
    }
    return AppPage(
      title: l.aiActivity,
      children: [
        if (runs == null)
          const TextShimmer()
        else ...[
          _Total(runs),
          if (runs.isNotEmpty) ...[
            const SizedBox(height: Gap.x31),
            _receivers(runs),
            SectionTitle(l.latestRequests),
            ..._list(runs),
            const SizedBox(height: Gap.x31),
            OutlinedButton(
              onPressed: _clear,
              child: PillLabel(AppIcons.delete, l.deleteHistory),
            ),
            const SizedBox(height: Gap.x11),
          ],
          Text(
            [
              l.privacyIntro,
              if (runs.isNotEmpty) l.deleteHistoryBody,
            ].join(' '),
            textAlign: TextAlign.center,
            style: context.text.bodySmall,
          ),
        ],
      ],
    );
  }

  /// Who got something, the one that got the most first.
  Widget _receivers(List<AiRunRow> runs) {
    final counts = <String, int>{};
    for (final r in runs) {
      counts.update(r.providerId, (n) => n + 1, ifAbsent: () => 1);
    }
    final most = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Sticker(
      color: Hue.info,
      padding: const EdgeInsets.all(Gap.x18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x11,
        children: [
          for (final e in most)
            MergeSemantics(
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: Gap.x9,
                runSpacing: Gap.x4,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: Gap.x9,
                    children: [
                      Icon(
                        vendorSign(AiVendor.parse(e.key) ?? AiVendor.custom),
                      ),
                      Flexible(
                        child: Text(
                          _provider(context, e.key),
                          style: context.text.titleLarge,
                        ),
                      ),
                    ],
                  ),
                  Tag(context.l.requests(e.value)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _list(List<AiRunRow> runs) {
    final rows = <Widget>[];
    String? day;
    for (final r in runs.take(_shown)) {
      final d = context.l.day(r.createdAt);
      if (d != day) {
        rows.add(
          Padding(
            padding: EdgeInsets.only(
              top: day == null ? 0 : Gap.x13,
              bottom: Gap.x7,
            ),
            child: Semantics(
              header: true,
              child: Text(d, style: context.text.titleSmall),
            ),
          ),
        );
        day = d;
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: Gap.x4),
          child: _RunRow(r),
        ),
      );
    }
    if (runs.length > _shown) {
      rows.add(
        Padding(
          padding: const EdgeInsets.only(top: Gap.x9),
          child: Center(
            child: OutlinedButton(
              style: smallPill,
              onPressed: () => setState(() => _shown += 30),
              child: Text(context.l.showOlder),
            ),
          ),
        ),
      );
    }
    return rows;
  }
}

/// The estimated cost in rupees, or null when it is unknown or next to nothing.
String? _cost(BuildContext context, double? inr) => inr == null || inr < 0.005
    ? null
    : context.l.rupees(inr.toStringAsFixed(2));

/// The estimated cost as the one big number. Without a known price it is the
/// number of requests.
class _Total extends StatelessWidget {
  const _Total(this.runs);

  final List<AiRunRow> runs;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final cost = runs.fold(0.0, (a, r) => a + (r.costInr ?? 0));
    final priced = _cost(context, cost) != null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Gap.x18),
      child: Column(
        children: [
          MergeSemantics(
            child: Column(
              children: [
                Eyebrow(priced ? l.costSoFar : l.requestsSoFar),
                const SizedBox(height: Gap.x18),
                Display.number(
                  priced ? cost : runs.length.toDouble(),
                  format: (v) =>
                      priced ? l.rupees(v.toStringAsFixed(2)) : fmt(v),
                ),
              ],
            ),
          ),
          if (priced || runs.isEmpty) ...[
            const SizedBox(height: Gap.x18),
            Text(
              priced ? l.costNote : l.nothingSent,
              textAlign: TextAlign.center,
              style: priced ? context.text.bodySmall : context.text.titleMedium,
            ),
          ],
        ],
      ),
    );
  }
}

/// One request: what was sent, to whom and when.
class _RunRow extends StatelessWidget {
  const _RunRow(this.run);

  final AiRunRow run;

  @override
  Widget build(BuildContext context) {
    final l = context.l, large = context.largeText;
    final (icon, kind) = switch (run.kind) {
      'photo' => (AppIcons.photo, l.kindPhoto),
      'text' => (AppIcons.keyboard, l.kindText),
      'decide' => (AppIcons.tune, l.kindDecide),
      'summary' => (AppIcons.notes, l.kindSummary),
      'speech' => (AppIcons.mic, l.kindSpeech),
      'voice' => (AppIcons.speaker, l.kindVoice),
      'estimate' => (AppIcons.idea, l.kindEstimate),
      _ => (AppIcons.cloud, run.kind),
    };
    return MergeSemantics(
      child: RowTile(
        icon: large ? null : icon,
        title: kind,
        note: [
          l.time(run.createdAt),
          _provider(context, run.providerId),
          if (run.model.isNotEmpty) run.model,
          ?_cost(context, run.costInr),
        ].join(' · '),
        trailing: run.success
            ? null
            : Tag(l.failed, color: Hue.problem, icon: AppIcons.warning),
      ),
    );
  }
}

final _packInfoProvider = FutureProvider.autoDispose<Map<String, String>>(
  (ref) => ref.watch(foodsProvider).packInfo(),
);

/// Where the numbers come from, and the licences.
class SourcesScreen extends ConsumerStatefulWidget {
  const SourcesScreen({super.key});

  @override
  ConsumerState<SourcesScreen> createState() => _SourcesScreenState();
}

class _SourcesScreenState extends ConsumerState<SourcesScreen> {
  final _open = <int>{};

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final version = ref.watch(_packInfoProvider).value?['version'];
    final large = context.largeText;
    return AppPage(
      title: l.sourcesTitle,
      children: [
        Text(l.sourcesIntro, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        for (final (i, (icon, title, body)) in [
          (AppIcons.tune, l.rangesTitle, l.rangesBody),
          (AppIcons.bowl, l.recipesTitle, l.recipesBody),
          (AppIcons.book, 'USDA FoodData Central', l.usdaBody),
          (AppIcons.barcode, 'Open Food Facts', l.offBody),
          (AppIcons.phone, l.quickMatch, l.quickMatchSource),
        ].indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: AccordionRow(
              icon: large ? null : icon,
              title: title,
              open: _open.contains(i),
              onToggle: () => setState(
                () => _open.contains(i) ? _open.remove(i) : _open.add(i),
              ),
              child: Text(
                body,
                style: context.text.bodyMedium?.copyWith(color: Hue.ash),
              ),
            ),
          ),
        if (dishPictures.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: RowTile(
              icon: large ? null : AppIcons.photo,
              title: l.picturesTitle,
              note: l.picturesNote,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const PicturesScreen()),
              ),
            ),
          ),
        RowTile(
          icon: large ? null : AppIcons.receipt,
          title: l.softwareLicences,
          note: l.legalese,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const LicencesScreen()),
          ),
        ),
        if (version != null) ...[
          const SizedBox(height: Gap.x26),
          Text(l.databaseVersion(version), style: context.text.bodySmall),
        ],
      ],
    );
  }
}

/// Who took each picture of a dish, and its licence.
class PicturesScreen extends StatefulWidget {
  const PicturesScreen({super.key});

  @override
  State<PicturesScreen> createState() => _PicturesScreenState();
}

class _PicturesScreenState extends State<PicturesScreen> {
  String? _open;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return AppPage(
      title: l.picturesTitle,
      children: [
        Text(l.picturesIntro, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        for (final MapEntry(key: slug, value: p) in dishPictures.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: AccordionRow(
              leading: context.largeText
                  ? null
                  : FoodPicture(p.dish, id: 'recipe:$slug'),
              title: p.dish,
              note: '${p.author}, ${p.licence}',
              open: _open == slug,
              onToggle: () =>
                  setState(() => _open = _open == slug ? null : slug),
              child: SelectableText(
                [p.page, ?p.licenceUrl].join('\n\n'),
                style: context.text.bodyMedium?.copyWith(color: Hue.ash),
              ),
            ),
          ),
      ],
    );
  }
}

/// The licences of each package, in the order of the alphabet.
final _licencesProvider =
    FutureProvider.autoDispose<List<(String, List<LicenseEntry>)>>((_) async {
      final packages = <String, List<LicenseEntry>>{};
      await for (final e in LicenseRegistry.licenses) {
        for (final p in e.packages) {
          (packages[p] ??= []).add(e);
        }
      }
      return [for (final e in packages.entries) (e.key, e.value)]
        ..sort((a, b) => a.$1.toLowerCase().compareTo(b.$1.toLowerCase()));
    });

/// The licences of all software in the app.
class LicencesScreen extends ConsumerStatefulWidget {
  const LicencesScreen({super.key});

  @override
  ConsumerState<LicencesScreen> createState() => _LicencesScreenState();
}

class _LicencesScreenState extends ConsumerState<LicencesScreen> {
  final _open = <String>{};

  @override
  Widget build(BuildContext context) {
    final l = context.l, loaded = ref.watch(_licencesProvider);
    final packages = loaded.value;
    if (loaded.hasError) {
      return NotOpened(
        title: l.softwareLicences,
        problem: l.historyFailed,
        retry: () => ref.refresh(_licencesProvider.future),
      );
    }
    return AppPage(
      title: l.softwareLicences,
      children: [
        if (packages == null)
          const TextShimmer()
        else
          for (final (name, licences) in packages)
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x7),
              child: AccordionRow(
                // Long names wrap after an underscore, not inside a word.
                title: name.replaceAll('_', '_\u200b'),
                open: _open.contains(name),
                onToggle: () => setState(
                  () => _open.contains(name)
                      ? _open.remove(name)
                      : _open.add(name),
                ),
                child: _open.contains(name)
                    ? _LicenceText(licences)
                    : const SizedBox.shrink(),
              ),
            ),
      ],
    );
  }
}

class _LicenceText extends StatelessWidget {
  const _LicenceText(this.licences);

  final List<LicenseEntry> licences;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: Gap.x9,
    children: [
      for (final e in licences)
        for (final p in e.paragraphs)
          Text(
            p.text,
            textAlign: p.indent == LicenseParagraph.centeredIndent
                ? TextAlign.center
                : null,
            style: context.text.bodySmall,
          ),
    ],
  );
}
