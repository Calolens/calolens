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
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/not_opened.dart';
import 'engine_text.dart';

/// The models that can do one job, from every provider with a key.
class ModelScreen extends ConsumerStatefulWidget {
  const ModelScreen(this.job, {super.key});

  final AiJob job;

  @override
  ConsumerState<ModelScreen> createState() => _ModelScreenState();
}

class _ModelScreenState extends ConsumerState<ModelScreen> {
  final _open = <AiVendor>{};
  final _typed = TextEditingController();

  @override
  void dispose() {
    _typed.dispose();
    super.dispose();
  }

  void _pick(EnginePart? part) {
    final l = context.l, job = widget.job, router = GoRouter.of(context);
    final navigator = Navigator.of(context);
    final settings = ref.read(settingsProvider.notifier);
    final old = ref.read(settingsProvider).engine;
    Feel.select();
    if (old[job] != part) {
      settings.change((s) => s.copyWith(engine: s.engine.withPart(job, part)));
    }
    router.canPop() ? router.pop() : router.go('/engine');
    if (old[job] == part) return;
    showMessage(
      navigator.context,
      part == null
          ? l.jobIsOff(l.job(job))
          : l.jobNowBy(l.job(job), l.model(part)),
      action: MessageAction(
        label: l.undo,
        onPressed: () => settings.change((s) => s.copyWith(engine: old)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, job = widget.job;
    final saved = ref.watch(providerSetupsProvider), setups = saved.value;
    if (setups == null) {
      return saved.hasError
          ? NotOpened(
              title: l.job(job),
              problem: l.aiNotOpened,
              retry: () => ref.refresh(providerSetupsProvider.future),
            )
          : AppPage(title: l.job(job));
    }
    final now = ref.watch(settingsProvider.select((s) => s.engine[job]));
    final ready = [
      for (final v in AiVendor.values)
        if (setups[v]!.ready) v,
    ];
    final waiting = [
      for (final v in AiVendor.values)
        if (!setups[v]!.ready && v.jobs.contains(job)) v,
    ];
    return AppPage(
      title: l.job(job),
      icon: jobSign(job),
      children: [
        Text(l.jobAbout(job), style: context.text.bodyLarge),
        const SizedBox(height: Gap.x26),
        for (final v in ready) ..._provider(v, setups[v]!, now),
        SectionTitle(l.withoutAi, top: ready.isEmpty ? 0 : Gap.x26),
        ChoiceCard(
          leading: VendorLogo(AppIcons.phone, checked: now == null),
          title: l.offlineChoice,
          note: l.jobOff(job),
          chosen: now == null,
          onTap: () => _pick(null),
        ),
        if (waiting.isNotEmpty) ...[
          SectionTitle(l.moreProviders, top: Gap.x26),
          for (final v in waiting)
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x7),
              child: RowTile(
                leading: context.largeText ? null : VendorLogo.of(v),
                title: l.vendor(v),
                note: v == AiVendor.custom ? l.addServer : l.addKey,
                onTap: () => context.push('/ai/${v.name}'),
              ),
            ),
        ],
        if (ready.any((v) => v != AiVendor.custom)) ...[
          const SizedBox(height: Gap.x18),
          Text(
            job == AiJob.speech || job == AiJob.voice
                ? l.priceNote
                : '${l.priceNoteTokens} ${l.priceNote}',
            style: context.text.bodySmall,
          ),
        ],
      ],
    );
  }

  List<Widget> _provider(AiVendor v, ProviderSetup setup, EnginePart? now) {
    final l = context.l, job = widget.job;
    final title = Padding(
      padding: const EdgeInsets.only(bottom: Gap.x9),
      child: Semantics(
        header: true,
        child: Row(
          spacing: Gap.x9,
          children: [
            Icon(vendorSign(v)),
            Expanded(
              child: Text(setup.name, style: context.text.headlineSmall),
            ),
          ],
        ),
      ),
    );
    if (!v.jobs.contains(job)) {
      return [
        title,
        Text(
          v == AiVendor.openai && job == AiJob.voice
              ? l.openaiNoVoice
              : l.cannotDo(setup.name),
          style: context.text.bodySmall,
        ),
        const SizedBox(height: Gap.x26),
      ];
    }
    final live = ref.watch(liveModelsProvider(v));
    final all = modelsFor(job, v.knownModels, live.value);
    // One that is in use stays in sight, even when the list no longer has it.
    final used = now?.vendor == v ? now!.model : null;
    final lost =
        used != null && ![...all.known, ...all.more].any((m) => m.id == used);
    Widget card(ModelInfo m, {String? note}) => Padding(
      padding: const EdgeInsets.only(bottom: Gap.x7),
      child: ChoiceCard(
        title: m.name,
        note:
            note ??
            [
              if (m.trait case final t?) l.trait(t),
              if (m.price case final p?) l.price(p),
              if (m.trait == null && m.price == null) m.id,
            ].join('\n'),
        tags: [
          if (v.defaultModels[job] == m.id) l.suggested,
          if (m.free) l.freeTier,
        ],
        chosen: m.id == used,
        onTap: () => _pick(EnginePart(v, m.id)),
      ),
    );
    final more = [
      for (final m in all.more)
        if (m.id != used) m,
    ];
    return [
      title,
      if (lost)
        card(
          v.model(used) ?? ModelInfo(used, {job}),
          note: live.hasValue && v != AiVendor.custom ? l.modelGone : used,
        ),
      for (final m in all.known) card(m),
      for (final m in all.more)
        if (m.id == used) card(m),
      if (v == AiVendor.custom) ...[
        for (final m in more) card(m),
        if (live.hasValue || live.hasError) _typedName(setup),
      ] else if (more.isNotEmpty)
        AccordionRow(
          title: l.otherModelsOf(setup.name),
          note: l.modelCount(more.length),
          open: _open.contains(v),
          onToggle: () => setState(
            () => _open.contains(v) ? _open.remove(v) : _open.add(v),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: Gap.x13),
                child: Text(l.otherModelsNote, style: context.text.bodySmall),
              ),
              for (final m in more) _line(v, m),
            ],
          ),
        ),
      if (live.isLoading)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Gap.x7),
          child: Text(l.loadingModels, style: context.text.bodySmall),
        ),
      if (live.hasError && !live.isLoading)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Gap.x7),
          child: Text(
            v == AiVendor.custom ? l.serverNoList : l.listNotLoaded,
            style: context.text.bodySmall,
          ),
        ),
      const SizedBox(height: Gap.x26),
    ];
  }

  /// One of many models that this version does not know.
  Widget _line(AiVendor v, ModelInfo m) => Semantics(
    button: true,
    child: InkWell(
      onTap: () => _pick(EnginePart(v, m.id)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: Gap.x53),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(m.name, style: context.text.labelLarge),
            Text(
              m.price == null ? m.id : context.l.price(m.price!),
              style: context.text.bodySmall,
            ),
          ],
        ),
      ),
    ),
  );

  /// Not every server has a list, and speech is often not on it.
  Widget _typedName(ProviderSetup setup) => Padding(
    padding: const EdgeInsets.only(top: Gap.x7),
    child: TextField(
      controller: _typed,
      autocorrect: false,
      enableSuggestions: false,
      textInputAction: TextInputAction.done,
      onChanged: (_) => setState(() {}),
      onSubmitted: (_) => _useTyped(),
      decoration: InputDecoration(
        labelText: context.l.modelName,
        helperText: context.l.modelNameServer,
        helperMaxLines: 6,
        suffixIcon: _typed.text.trim().isEmpty
            ? null
            : Padding(
                padding: const EdgeInsetsDirectional.only(end: Gap.x9),
                child: OutlinedButton(
                  style: smallPill,
                  onPressed: _useTyped,
                  child: Text(context.l.useIt),
                ),
              ),
      ),
    ),
  );

  void _useTyped() {
    final name = _typed.text.trim();
    if (name.isNotEmpty) _pick(EnginePart(AiVendor.custom, name));
  }
}
