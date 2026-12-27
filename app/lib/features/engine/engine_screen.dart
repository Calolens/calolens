import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/signs.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/choice_card.dart';
import '../../widgets/choice_row.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/not_opened.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import 'engine_text.dart';
import 'meal_map.dart';

/// Who does what: one tap for a good mix, a row for every job, and how it all
/// works.
class EngineScreen extends ConsumerStatefulWidget {
  const EngineScreen({super.key});

  @override
  ConsumerState<EngineScreen> createState() => _EngineScreenState();
}

class _EngineScreenState extends ConsumerState<EngineScreen> {
  bool? _showAdvice;

  void _use(Engine next, String name) {
    final settings = ref.read(settingsProvider.notifier);
    final old = ref.read(settingsProvider).engine;
    if (sameEngine(old, next)) return;
    final l = context.l;
    Feel.select();
    settings.change((s) => s.copyWith(engine: next));
    showMessage(
      context,
      next.isEmpty ? l.aiOff : l.nowInUse(name),
      action: MessageAction(
        label: l.undo,
        onPressed: () => settings.change((s) => s.copyWith(engine: old)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final saved = ref.watch(providerSetupsProvider), setups = saved.value;
    if (setups == null) {
      return saved.hasError
          ? NotOpened(
              title: l.engineTitle,
              problem: l.aiNotOpened,
              retry: () => ref.refresh(providerSetupsProvider.future),
            )
          : AppPage(title: l.engineTitle);
    }
    final engine = ref.watch(settingsProvider.select((s) => s.engine));
    final ready = {
      for (final s in setups.values)
        if (s.ready) s.vendor,
    };
    final again = ref.watch(agreeAgainProvider(null));
    return AppPage(
      title: l.engineTitle,
      children: [
        Semantics(
          header: true,
          child: WholeWords(
            l.engineQuestion,
            style: context.text.headlineLarge,
          ),
        ),
        const SizedBox(height: Gap.x13),
        Text(
          l.engineIntro,
          style: context.text.bodyMedium?.copyWith(color: Hue.ash),
        ),
        if (again != null) ...[
          const SizedBox(height: Gap.x26),
          AskBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.x13,
              children: [
                Text(l.agreeAgain(again.name)),
                FilledButton(
                  onPressed: () => context.push(again.path),
                  child: Text(l.readAgain),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: Gap.x26),
        if (ready.isNotEmpty) ...[
          SectionTitle(l.setupTitle, top: 0),
          ..._setups(engine, ready, setups),
          SectionTitle(l.jobsTitle),
          ..._jobs(engine, setups),
        ] else
          _phoneOnly(chosen: engine.vendors.isEmpty),
        SectionTitle(l.keysTitle),
        for (final v in AiVendor.values)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: RowTile(
              leading: context.largeText ? null : VendorLogo.of(v),
              title: l.vendor(v),
              note: ready.contains(v)
                  ? v == AiVendor.custom
                        ? setups[v]!.host
                        : l.keyReady
                  : _about(v),
              onTap: () => context.push('/ai/${v.name}'),
            ),
          ),
        AccordionRow(
          icon: context.largeText ? null : AppIcons.key,
          title: l.whichKey,
          open: _showAdvice ?? false,
          onToggle: () => setState(() => _showAdvice = !(_showAdvice ?? false)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x13,
            children: [
              for (final (v, text) in [
                (AiVendor.sarvam, l.whichKeySarvam),
                (AiVendor.google, l.whichKeyGoogle),
                (null, l.whichKeyTwo),
                (null, l.whichKeyOthers),
              ])
                SignedLine(v == null ? AppIcons.key : vendorSign(v), text),
              Text(l.whichKeyHonest, style: context.text.bodySmall),
            ],
          ),
        ),
        const SizedBox(height: Gap.x42),
        const _HowCard(),
      ],
    );
  }

  String _about(AiVendor v) => switch (v) {
    AiVendor.sarvam => context.l.sarvamNote,
    AiVendor.google => context.l.googleNote,
    AiVendor.openai => context.l.openaiNote,
    AiVendor.anthropic => context.l.anthropicNote,
    AiVendor.custom => context.l.customNote,
  };

  Widget _phoneOnly({required bool chosen}) => ChoiceCard(
    leading: VendorLogo(AppIcons.phone, checked: chosen),
    title: context.l.offlineChoice,
    note: context.l.offlineChoiceNote,
    chosen: chosen,
    onTap: () => _use(const {}, ''),
  );

  List<Widget> _setups(
    Engine engine,
    Set<AiVendor> ready,
    Map<AiVendor, ProviderSetup> setups,
  ) {
    final l = context.l;
    final all = suggestedSetups(
      ready,
      main: setups[AiVendor.custom]!.mainModel,
    );
    final off = engine.values.every((p) => p == null);
    final fits = all.where((s) => sameEngine(s.parts, engine)).firstOrNull;
    final single = [
      for (final s in all)
        if (s.kind == SetupKind.onlyOne) s,
    ];
    String name(EngineSetup s) => switch (s.kind) {
      SetupKind.best => l.setupBest,
      SetupKind.lowCost => l.setupLow,
      SetupKind.onlyOne => l.setupOnly(l.vendor(s.vendor!)),
    };
    Widget card(EngineSetup s) => ChoiceCard(
      leading: VendorLogo(switch (s.kind) {
        SetupKind.best => AppIcons.sparkle,
        SetupKind.lowCost => AppIcons.receipt,
        SetupKind.onlyOne => vendorSign(s.vendor!),
      }, checked: s == fits),
      title: name(s),
      note: l.whoDoesWhat(s.parts),
      chosen: s == fits,
      onTap: () => _use(s.parts, name(s)),
    );
    return [
      for (final c in [
        if (!off && fits == null)
          ChoiceCard(
            leading: const VendorLogo(AppIcons.tune, checked: true),
            title: l.setupOwn,
            note: l.whoDoesWhat(engine),
            chosen: true,
            onTap: null,
          ),
        for (final s in all)
          if (s.kind != SetupKind.onlyOne) card(s),
        if (single.length == 1)
          card(single.single)
        else if (single.isNotEmpty)
          ChoiceCard(
            leading: VendorLogo(
              fits?.vendor == null ? AppIcons.goal : vendorSign(fits!.vendor!),
              checked: fits?.vendor != null,
            ),
            title: fits?.vendor == null ? l.setupOne : name(fits!),
            note: fits?.vendor == null
                ? l.setupOneNote
                : l.whoDoesWhat(fits!.parts),
            chosen: fits?.vendor != null,
            trailing: const Icon(AppIcons.expand, size: 18),
            onTap: () async {
              final picked = await chooseOne<AiVendor?>(
                context,
                title: l.setupOne,
                options: [
                  for (final s in single)
                    (s.vendor, l.vendor(s.vendor!), vendorSign(s.vendor!)),
                ],
                value: fits?.vendor,
              );
              final s = single.where((s) => s.vendor == picked?.$1).firstOrNull;
              if (s != null && mounted) _use(s.parts, name(s));
            },
          ),
        _phoneOnly(chosen: off),
      ])
        Padding(
          padding: const EdgeInsets.only(bottom: Gap.x7),
          child: c,
        ),
    ];
  }

  List<Widget> _jobs(Engine engine, Map<AiVendor, ProviderSetup> setups) {
    final l = context.l;
    Widget row(AiJob j) {
      final p = engine[j];
      return Padding(
        padding: const EdgeInsets.only(bottom: Gap.x7),
        child: RowTile(
          leading: context.largeText ? null : VendorLogo.of(p?.vendor),
          title: l.job(j),
          note: p == null
              ? l.jobOff(j)
              : l.modelBy(l.model(p), setups[p.vendor]!.name),
          onTap: () => context.push('/engine/${j.name}'),
        ),
      );
    }

    return [
      for (final (i, (name, jobs)) in [
        (l.jobsUnderstand, understandJobs),
        (l.jobsDecide, decideJobs),
        (l.jobsTell, tellJobs),
      ].indexed) ...[
        Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : Gap.x13, bottom: Gap.x7),
          child: Semantics(
            header: true,
            child: Text(name, style: context.text.titleSmall),
          ),
        ),
        for (final j in jobs) row(j),
      ],
    ];
  }
}

/// The way to the explanation, with the diagram as its picture.
class _HowCard extends StatelessWidget {
  const _HowCard();

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: PaperCard(
      onTap: () => context.push('/how'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x18,
        children: [
          const ExcludeSemantics(child: MiniMap()),
          Row(
            spacing: Gap.x13,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Gap.x4,
                  children: [
                    Text(context.l.howTitle, style: context.text.headlineSmall),
                    Text(context.l.howNote, style: context.text.bodySmall),
                  ],
                ),
              ),
              const Icon(AppIcons.chevronRight, size: 18),
            ],
          ),
        ],
      ),
    ),
  );
}
