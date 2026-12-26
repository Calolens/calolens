import 'package:ai_core/ai_core.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/signs.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/secrets.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/not_opened.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/pill_label.dart';

/// Pick who finds foods, or keep everything on this phone. A provider that is
/// already set up is chosen with one tap, any other opens its setup.
class AiProvidersScreen extends ConsumerWidget {
  const AiProvidersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final saved = ref.watch(providerSetupsProvider), setups = saved.value;
    if (setups == null && saved.hasError) {
      return _notOpened(context, ref, l.aiTitle);
    }
    final chosen = AiVendor.parse(
      ref.watch(settingsProvider.select((s) => s.providerId)),
    );
    final active = (setups?[chosen]?.ready ?? false) ? chosen : null;
    final again = ref.watch(agreeAgainProvider);

    void use(AiVendor? v) {
      if (v == active && v == chosen) return;
      final settings = ref.read(settingsProvider.notifier);
      Feel.select();
      settings.change((s) => s.copyWith(providerId: () => v?.name));
      showMessage(
        context,
        v == null ? l.aiOff : l.nowInUse(vendorName(l, v)),
        action: MessageAction(
          label: l.undo,
          onPressed: () => settings.change(
            (s) => s.copyWith(providerId: () => chosen?.name),
          ),
        ),
      );
    }

    return AppPage(
      title: l.aiTitle,
      children: [
        Semantics(
          header: true,
          child: Text(l.aiQuestion, style: context.text.headlineLarge),
        ),
        const SizedBox(height: Gap.x13),
        Text(
          l.aiIntro,
          style: context.text.bodyMedium?.copyWith(color: Hue.ash),
        ),
        const SizedBox(height: Gap.x26),
        if (setups != null) ...[
          _Choice(
            icon: AppIcons.phone,
            title: l.offlineChoice,
            note: l.offlineChoiceNote,
            chosen: active == null,
            onTap: () => use(null),
          ),
          const SizedBox(height: Gap.x26),
          for (final v in AiVendor.values)
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x7),
              child: _Choice(
                icon: vendorSign(v),
                title: vendorName(l, v),
                note: v == chosen && again != null
                    ? l.agreeAgain(again.name)
                    : vendorNote(l, v),
                chosen: v == active,
                opens: !setups[v]!.ready,
                // The one in use has nothing left to choose, so it opens.
                onTap: setups[v]!.ready && v != active
                    ? () => use(v)
                    : () => context.push('/ai/${v.name}'),
                onSettings: setups[v]!.ready
                    ? () => context.push('/ai/${v.name}')
                    : null,
                settingsLabel: l.providerSettings(vendorName(l, v)),
              ),
            ),
        ],
      ],
    );
  }
}

/// Stands in for a page whose saved setups could not be read.
Widget _notOpened(BuildContext context, WidgetRef ref, String title) =>
    NotOpened(
      title: title,
      problem: context.l.aiNotOpened,
      retry: () => ref.refresh(providerSetupsProvider.future),
    );

/// One of the answers. The chosen one is white with a border, a check and the
/// words "In use".
class _Choice extends StatelessWidget {
  const _Choice({
    required this.icon,
    required this.title,
    required this.note,
    required this.chosen,
    required this.onTap,
    this.opens = false,
    this.onSettings,
    this.settingsLabel = '',
  });

  final IconData icon;
  final String title;
  final String note;
  final bool chosen;
  final VoidCallback onTap;

  /// A tap opens a page in place of choosing at once.
  final bool opens;

  /// Null while there is nothing to change.
  final VoidCallback? onSettings;
  final String settingsLabel;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      MergeSemantics(
        child: Semantics(
          button: true,
          selected: chosen,
          child: Pressable(
            color: chosen ? Hue.white : Hue.bone,
            shape: RoundedRectangleBorder(
              borderRadius: Radii.card,
              side: BorderSide(color: chosen ? Hue.carbon : Hue.bone),
            ),
            scale: 0.985,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(Gap.x18),
              child: Row(
                spacing: Gap.x13,
                children: [
                  _Logo(icon, chosen: chosen),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Gap.x4,
                      children: [
                        Wrap(
                          spacing: Gap.x9,
                          runSpacing: Gap.x4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(title, style: context.text.titleMedium),
                            if (chosen) Tag(context.l.inUse, color: Hue.bone),
                          ],
                        ),
                        Text(note, style: context.text.bodySmall),
                      ],
                    ),
                  ),
                  if (onSettings != null)
                    // Under the button.
                    const SizedBox(width: Gap.x35)
                  else if (opens)
                    const Icon(AppIcons.chevronRight, size: 18),
                ],
              ),
            ),
          ),
        ),
      ),
      if (onSettings != null)
        Positioned(
          top: 0,
          bottom: 0,
          right: Gap.x7,
          child: Center(
            child: CircleButton(
              icon: AppIcons.tune,
              label: settingsLabel,
              bare: true,
              onTap: onSettings,
            ),
          ),
        ),
    ],
  );
}

/// Who reads the meals, on a white circle. The one in use gets a small check.
class _Logo extends StatelessWidget {
  const _Logo(this.icon, {required this.chosen});

  final IconData icon;
  final bool chosen;

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        width: Gap.x42,
        height: Gap.x42,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Hue.white,
          border: Border.fromBorderSide(hairline),
        ),
        child: Icon(icon),
      ),
      Positioned(
        right: -Gap.x4,
        bottom: -Gap.x4,
        child: AnimatedScale(
          scale: chosen ? 1 : 0,
          duration: Motion.of(context, Motion.quick),
          child: Container(
            width: Gap.x18,
            height: Gap.x18,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Hue.carbon,
            ),
            child: const Icon(AppIcons.check, size: 12, color: Hue.white),
          ),
        ),
      ),
    ],
  );
}

/// An empty circle, or a check on black.
class _CheckMark extends StatelessWidget {
  const _CheckMark({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: Motion.of(context, Motion.quick),
    width: 24,
    height: 24,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: on ? Hue.carbon : Hue.white,
      border: const Border.fromBorderSide(hairline),
    ),
    child: on ? const Icon(AppIcons.check, size: 14, color: Hue.white) : null,
  );
}

String vendorName(AppLocalizations l, AiVendor v) =>
    v == AiVendor.custom ? l.customServer : v.label;

String vendorNote(AppLocalizations l, AiVendor v) => switch (v) {
  AiVendor.sarvam => l.sarvamNote,
  AiVendor.openai => l.openaiNote,
  AiVendor.anthropic => l.anthropicNote,
  AiVendor.custom => l.customNote,
};

String _dataNote(AppLocalizations l, AiVendor v) => switch (v) {
  AiVendor.sarvam => l.sarvamData,
  AiVendor.openai => l.openaiData,
  AiVendor.anthropic => l.anthropicData,
  AiVendor.custom => l.customData,
};

/// The provider's own pages about keys and data use.
const _links = {
  AiVendor.sarvam: (
    'https://dashboard.sarvam.ai',
    'https://www.sarvam.ai/privacy-policy',
  ),
  AiVendor.openai: (
    'https://platform.openai.com/api-keys',
    'https://openai.com/policies/privacy-policy/',
  ),
  AiVendor.anthropic: (
    'https://platform.claude.com/settings/keys',
    'https://www.anthropic.com/legal/privacy',
  ),
};

/// A setup as it was left, for undo. It stays in memory, because it can hold
/// a key.
typedef _Left = ({
  List<String> words,
  bool adult,
  bool agreed,
  bool showModels,
});

/// Consent, key and models for one provider.
class AiProviderScreen extends ConsumerStatefulWidget {
  const AiProviderScreen(this.vendor, {super.key});

  final AiVendor vendor;

  @override
  ConsumerState<AiProviderScreen> createState() => _AiProviderScreenState();
}

class _AiProviderScreenState extends ConsumerState<AiProviderScreen> {
  final _key = TextEditingController(), _keyFocus = FocusNode();
  final _url = TextEditingController(), _urlFocus = FocusNode();
  final _modelFocus = FocusNode();
  final _models = {for (final j in AiJob.values) j: TextEditingController()};
  bool _agreed = false, _adult = false, _loaded = false;
  bool _busy = false, _removing = false;
  bool _showKey = false, _showModels = false;

  /// Why the last try failed, when no field can put it right.
  String? _problem;
  final _problemCard = GlobalKey(), _removeCard = GlobalKey();

  /// How often the same input failed for the same reason, and how often
  /// removing failed.
  int _tries = 0, _removeTries = 0;
  String? _reason;

  /// The field that needs something, and what.
  (FocusNode, String)? _missing;

  /// What the page shows while it closes.
  ProviderSetup? _closing;

  /// The words as they were saved, to know what the user changed.
  late List<String> _stored;

  /// The setup is being saved or removed, so leaving loses nothing.
  bool _settled = false;

  AiVendor get _v => widget.vendor;
  bool get _custom => _v == AiVendor.custom;

  /// The name in a sentence: "Your server" for a server of the user.
  String _name(AppLocalizations l) => _custom ? l.yourServer : _v.label;

  /// The jobs in the "Models" row. A server of the user has one main model,
  /// which stands above it.
  Iterable<AiJob> get _jobs => _custom
      ? AiJob.values.where((j) => j != AiJob.voice && j != AiJob.photo)
      : _v.defaultModels.keys;

  @override
  void dispose() {
    for (final c in [_key, _url, ..._models.values]) {
      c.dispose();
    }
    for (final f in [_keyFocus, _urlFocus, _modelFocus]) {
      f.dispose();
    }
    super.dispose();
  }

  void _load(ProviderSetup s) {
    if (_loaded) return;
    _loaded = true;
    _url.text = s.baseUrl ?? '';
    _agreed = _adult = s.consented;
    for (final e in s.models.entries) {
      // A copy of the main model stays empty, so that it follows a change.
      final copy =
          _custom && e.key != AiJob.photo && e.value == s.models[AiJob.photo];
      _models[e.key]!.text = copy ? '' : e.value;
    }
    _stored = _words;
    // Undo after leaving opens the page again with what was typed.
    if (GoRouterState.of(context).extra case final _Left left) {
      for (final (i, c) in _fields.indexed) {
        c.text = left.words[i];
      }
      _adult = left.adult;
      _agreed = left.agreed;
      _showModels = left.showModels;
    }
  }

  List<TextEditingController> get _fields => [_url, _key, ..._models.values];
  List<String> get _words => [for (final c in _fields) c.text.trim()];

  /// Leaving never asks. The way back is in the message.
  void _left() {
    if (!_loaded || _settled || listEquals(_words, _stored)) return;
    // This page is on its way out, maybe in the middle of a build.
    final offer = _wayBack(context.l.setupLeft, context.l.undo);
    WidgetsBinding.instance.addPostFrameCallback((_) => offer());
  }

  /// Shows [text] on the page behind, with a button that opens this one again
  /// as it is now.
  VoidCallback _wayBack(String text, String label) {
    final router = GoRouter.of(context), navigator = Navigator.of(context);
    final page = '/ai/${_v.name}';
    final _Left left = (
      words: _words,
      adult: _adult,
      agreed: _agreed,
      showModels: _showModels,
    );
    return () {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        text,
        action: MessageAction(
          label: label,
          onPressed: () => router.push(page, extra: left),
        ),
      );
    };
  }

  /// The last answer was about what stood here before.
  void _changed() => setState(() {
    _missing = _problem = _reason = null;
  });

  (FocusNode, String)? _check(AppLocalizations l, ProviderSetup old) {
    if (!_custom) {
      return _key.text.trim().isEmpty && !old.hasKey
          ? (_keyFocus, l.keyNeeded)
          : null;
    }
    final u = Uri.tryParse(_url.text.trim());
    if (u == null || u.scheme != 'https' || u.host.isEmpty) {
      return (_urlFocus, l.httpsNeeded);
    }
    return _models[AiJob.photo]!.text.trim().isEmpty
        ? (_modelFocus, l.modelNeeded)
        : null;
  }

  Future<void> _use(ProviderSetup old) async {
    final l = context.l, name = _name(l);
    final missing = _check(l, old);
    setState(() {
      _missing = missing;
      _problem = null;
    });
    if (missing != null) {
      missing.$1.requestFocus();
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    final key = _key.text.trim(), url = _custom ? _url.text.trim() : null;
    final main = _models[AiJob.photo]!.text.trim();
    final models = {
      for (final j in {if (_custom) AiJob.photo, ..._jobs})
        if (_models[j]!.text.trim().isNotEmpty)
          j: _models[j]!.text.trim()
        // One model name is enough for every job except speech.
        else if (_custom && j != AiJob.speech)
          j: main,
    };
    final router = GoRouter.of(context), navigator = Navigator.of(context);
    final offer = _wayBack(l.setupNotSaved(name), l.openAgain);
    // The saved key can come after the page is gone.
    final adapter = ref.read(aiHttpAdapterProvider);
    setState(() => _busy = true);
    try {
      final used = key.isNotEmpty
          ? key
          : await ref.read(secretsProvider).read(apiKeyName(_v.name));
      await buildProvider(
        ProviderSetup(vendor: _v, hasKey: true, models: models, baseUrl: url),
        used,
        adapter: adapter,
      ).checkKey();
    } on Exception catch (e) {
      if (!leftPage(this)) _refuse(e, l, name, old);
      return;
    }
    // Leaving the page while it checks means "not now".
    if (leftPage(this)) return;
    _closing = old;
    _settled = true;
    try {
      final settings = ref.read(settingsProvider.notifier);
      await ref
          .read(providerSetupsProvider.notifier)
          .save(
            _v,
            apiKey: key.isEmpty ? null : key,
            baseUrl: url,
            models: models,
            consent: true,
          );
      await settings.change((s) => s.copyWith(providerId: () => _v.name));
    } on Exception {
      _settled = false;
      leftPage(this) ? offer() : _fail(l, l.setupNotSaved(name));
      return;
    }
    Feel.success();
    if (navigator.mounted) {
      showMessage(navigator.context, l.providerReady(name));
    }
    if (!leftPage(this)) _leave(router);
  }

  void _refuse(
    Exception error,
    AppLocalizations l,
    String name,
    ProviderSetup old,
  ) {
    // Everything a provider does wrong comes as an AiException.
    if (error is! AiException) return _fail(l, l.appFailed);
    final kind = error.kind;
    if (kind == AiErrorKind.auth) {
      // The next key typed or pasted takes its place.
      _key.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _key.text.length,
      );
      final none = _custom && _key.text.trim().isEmpty && !old.hasKey;
      return _fail(
        l,
        none ? l.serverNeedsKey : l.aiError(error, name),
        _keyFocus,
      );
    }
    // The check sends no model name, so it is the address that is wrong.
    if (_custom &&
        (kind == AiErrorKind.modelNotFound ||
            kind == AiErrorKind.badResponse)) {
      return _fail(l, l.noServerHere, _urlFocus);
    }
    _fail(
      l,
      [
        l.aiError(error, name),
        // Nothing to add to a missing connection.
        if (kind != AiErrorKind.network) ?error.detail,
      ].join('\n'),
    );
  }

  /// Says why at [field], or above all fields when none can put it right.
  void _fail(AppLocalizations l, String problem, [FocusNode? field]) {
    _tries = problem == _reason ? _tries + 1 : 1;
    _reason = problem;
    final text = l.again(_tries, problem);
    setState(() {
      _busy = false;
      _closing = null;
      if (field == null) {
        _problem = text;
      } else {
        _missing = (field, text);
      }
    });
    if (field != null) return field.requestFocus();
    _show(_problemCard);
  }

  /// Brings a card that has just come into view.
  void _show(GlobalKey key) =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final card = key.currentContext;
        if (card == null) return;
        Scrollable.ensureVisible(
          card,
          alignment: 0.1,
          duration: Motion.of(card, Motion.move),
          curve: Motion.curve,
        ).ignore();
      });

  /// Nothing is left to choose, so the list of providers closes as well.
  void _leave(GoRouter router) {
    if (!router.canPop()) return router.go('/settings');
    router.pop();
    if (router.state.matchedLocation == '/ai' && router.canPop()) router.pop();
  }

  Future<void> _paste() async {
    final l = context.l;
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    // A copied key often brings a line break along.
    final text = data?.text?.replaceAll(RegExp(r'\s'), '') ?? '';
    if (text.isEmpty) {
      showMessage(context, l.nothingToPaste);
      return;
    }
    Feel.select();
    _key.text = text;
    _changed();
  }

  Future<void> _remove(ProviderSetup old) async {
    if (_removing) return;
    // The page is gone when "Undo" is tapped.
    final l = context.l, v = _v, router = GoRouter.of(context);
    final navigator = Navigator.of(context);
    final setups = ref.read(providerSetupsProvider.notifier);
    final settings = ref.read(settingsProvider.notifier);
    final wasActive = ref.read(settingsProvider).providerId == v.name;
    setState(() {
      _removing = _settled = true;
      _closing = old;
    });
    final String? key;
    try {
      key = await ref.read(secretsProvider).read(apiKeyName(v.name));
      await setups.forget(v);
    } on Exception {
      if (leftPage(this)) {
        if (!navigator.mounted) return;
        return showMessage(
          navigator.context,
          _custom ? l.serverNotRemoved : l.keyNotRemoved,
        );
      }
      setState(() {
        _removing = _settled = false;
        _closing = null;
        _removeTries++;
      });
      _show(_removeCard);
      return;
    }
    Feel.warn();
    if (!navigator.mounted) return;
    showMessage(
      navigator.context,
      _custom ? l.serverRemoved : l.keyRemoved,
      action: MessageAction(
        label: l.undo,
        onPressed: () async {
          try {
            await setups.save(
              v,
              apiKey: key,
              baseUrl: old.baseUrl,
              models: old.models,
              consent: old.consented,
            );
            if (wasActive) {
              await settings.change(
                (s) => s.copyWith(providerId: () => v.name),
              );
            }
          } on Exception {
            final page = router.routerDelegate.navigatorKey.currentContext;
            if (page != null && page.mounted) {
              showMessage(page, l.setupNotRestored);
            }
          }
        },
      ),
    );
    if (!leftPage(this)) router.pop();
  }

  Future<void> _open(String url) async {
    if (!await launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        ) &&
        mounted) {
      showMessage(context, url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final saved = ref.watch(providerSetupsProvider);
    final setup = _closing ?? saved.value?[_v];
    if (setup == null) {
      final title = vendorName(l, _v);
      return saved.hasError
          ? _notOpened(context, ref, title)
          : AppPage(title: title, icon: vendorSign(_v));
    }
    _load(setup);
    final agreed = setup.consented || _agreed && _adult;
    final active =
        setup.ready &&
        ref.watch(settingsProvider.select((s) => s.providerId)) == _v.name;
    return PopScope(
      onPopInvokedWithResult: (didPop, _) => didPop ? _left() : null,
      child: AppPage(
        title: vendorName(l, _v),
        icon: vendorSign(_v),
        note: agreed ? null : l.tickBoth,
        action: FilledButton(
          onPressed: agreed && !_busy && !_removing ? () => _use(setup) : null,
          child: BusyLabel(
            _busy
                ? (_custom ? l.checkingServer : l.checkingKey)
                : active
                ? l.checkAndSave
                : _custom
                ? l.checkServerAndUse
                : l.checkAndUse,
            busy: _busy,
          ),
        ),
        // One column, so that a field with a problem is always built and the
        // page can scroll to it.
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Someone who comes back wants to change the key, not read again.
              if (setup.ready) ...[
                _access(setup, top: 0),
                const SizedBox(height: Gap.x42),
                _whatItGets(setup, context.text.headlineSmall),
              ] else ...[
                _whatItGets(setup, context.text.headlineLarge),
                _access(setup, top: Gap.x42),
              ],
              if (setup.hasKey || setup.consented) ...[
                const SizedBox(height: Gap.x18),
                if (_removeTries == 0)
                  OutlinedButton(
                    onPressed: _busy || _removing ? null : () => _remove(setup),
                    child: PillLabel(
                      AppIcons.delete,
                      _custom ? l.removeServer : l.removeKey,
                    ),
                  )
                else
                  Semantics(
                    key: _removeCard,
                    liveRegion: true,
                    child: AskBox.problem(
                      l.again(
                        _removeTries,
                        _custom ? l.serverNotRemoved : l.keyNotRemoved,
                      ),
                      actions: [
                        FilledButton(
                          onPressed: _busy || _removing
                              ? null
                              : () => _remove(setup),
                          child: BusyLabel(l.tryAgain, busy: _removing),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  /// What leaves the phone, and the two answers it needs.
  Widget _whatItGets(ProviderSetup setup, TextStyle? title) {
    final l = context.l, links = _links[_v];
    final to = _custom ? l.yourServer.toLowerCase() : _v.label;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            _custom ? l.whatServerGets : l.whatItGets(_v.label),
            style: title,
          ),
        ),
        const SizedBox(height: Gap.x18),
        for (final (icon, t) in [
          (AppIcons.photo, l.sendsPhoto),
          if (_v != AiVendor.anthropic) (AppIcons.mic, l.sendsVoice),
          (AppIcons.notes, l.sendsNumbers),
          (AppIcons.lock, l.neverSends),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: SignedLine(icon, t),
          ),
        const SizedBox(height: Gap.x4),
        AskBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x13,
            children: [
              Text(_dataNote(l, _v)),
              if (links != null)
                OutlinedButton(
                  style: smallPill,
                  onPressed: () => _open(links.$2),
                  child: PillLabel(AppIcons.external, l.readPrivacyPolicy),
                ),
            ],
          ),
        ),
        const SizedBox(height: Gap.x18),
        // Once given, only removing takes the answers back.
        if (setup.consented)
          for (final t in [l.adultConfirmed, l.consented(to)])
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x13),
              child: SignedLine(AppIcons.check, t),
            )
        else ...[
          _Tick(
            l.adultConfirm,
            on: _adult,
            onTap: () => setState(() => _adult = !_adult),
          ),
          const SizedBox(height: Gap.x7),
          _Tick(
            l.consent(to),
            on: _agreed,
            onTap: () => setState(() => _agreed = !_agreed),
          ),
        ],
      ],
    );
  }

  /// The address, the key and the models.
  Widget _access(ProviderSetup setup, {required double top}) {
    final l = context.l, links = _links[_v];
    final getKey = links == null
        ? null
        : OutlinedButton(
            style: smallPill,
            onPressed: () => _open(links.$1),
            child: PillLabel(AppIcons.external, l.getKey),
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          _custom ? l.yourServer : l.yourKey,
          top: top,
          action: context.largeText ? null : getKey,
        ),
        if (context.largeText && getKey != null)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: Align(alignment: Alignment.centerLeft, child: getKey),
          ),
        if (_problem case final problem?)
          Padding(
            key: _problemCard,
            padding: const EdgeInsets.only(bottom: Gap.x18),
            child: Semantics(liveRegion: true, child: AskBox.problem(problem)),
          ),
        if (_custom) ...[
          _field(
            _url,
            l.serverAddress,
            focus: _urlFocus,
            hint: 'https://…/v1',
            keyboard: TextInputType.url,
          ),
          const SizedBox(height: Gap.x18),
          _field(
            _models[AiJob.photo]!,
            l.modelName,
            focus: _modelFocus,
            helper: l.modelNameHelp,
          ),
          const SizedBox(height: Gap.x18),
        ],
        _field(
          _key,
          _custom ? l.apiKeyOptional : l.apiKey,
          focus: _keyFocus,
          keyboard: TextInputType.visiblePassword,
          hidden: !_showKey,
          helper: setup.hasKey
              ? l.keySaved
              : _custom
              ? l.serverKeyStored
              : l.keyStored,
          suffix: _key.text.isEmpty
              ? OutlinedButton(
                  style: smallPill,
                  onPressed: _paste,
                  child: Text(l.paste),
                )
              // Without a tooltip, which upsets the semantics tree when the
              // page closes over a field.
              : IconButton(
                  icon: Icon(
                    _showKey ? AppIcons.eyeOff : AppIcons.eye,
                    semanticLabel: _showKey ? l.hideKey : l.showKey,
                  ),
                  onPressed: () => setState(() => _showKey = !_showKey),
                ),
        ),
        const SizedBox(height: Gap.x18),
        AccordionRow(
          title: _custom ? l.otherModels : l.models,
          note: _custom ? null : l.modelsNote,
          open: _showModels,
          onToggle: () => setState(() => _showModels = !_showModels),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x9,
            children: [
              Text(
                _custom ? l.otherModelsHelp : l.modelsHelp,
                style: context.text.bodySmall,
              ),
              for (final j in _jobs)
                _field(
                  _models[j]!,
                  _job(l, j),
                  fill: Hue.white,
                  hint: _custom && j != AiJob.speech ? l.sameModel : null,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController c,
    String label, {
    FocusNode? focus,
    TextInputType? keyboard,
    String? hint,
    String? helper,
    Widget? suffix,
    Color? fill,
    bool hidden = false,
  }) {
    final problem = focus != null && _missing?.$1 == focus
        ? _missing!.$2
        : null;
    return TextField(
      controller: c,
      focusNode: focus,
      keyboardType: keyboard,
      obscureText: hidden,
      autocorrect: false,
      enableSuggestions: false,
      // Leaves room for a problem and its last line below the field.
      scrollPadding: EdgeInsets.fromLTRB(
        Gap.x18,
        Gap.x18,
        Gap.x18,
        problem == null ? Gap.x18 : Gap.x149 + Gap.x26,
      ),
      // Also swaps "Paste" for the eye.
      onChanged: (_) => _changed(),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helper,
        helperMaxLines: 6,
        fillColor: fill,
        suffixIcon: suffix == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(right: Gap.x9),
                child: suffix,
              ),
        error: problem == null
            ? null
            : Semantics(
                liveRegion: true,
                child: SignedLine(AppIcons.warning, problem, small: true),
              ),
      ),
    );
  }
}

String _job(AppLocalizations l, AiJob j) => switch (j) {
  AiJob.photo => l.jobPhoto,
  AiJob.text => l.jobText,
  AiJob.photoDecision => l.jobPhotoDecision,
  AiJob.textDecision => l.jobTextDecision,
  AiJob.summary => l.jobSummary,
  AiJob.speech => l.jobSpeech,
  AiJob.voice => l.jobVoice,
};

/// Something the user agrees to. The whole row answers a tap.
class _Tick extends StatelessWidget {
  const _Tick(this.text, {required this.on, required this.onTap});

  final String text;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      checked: on,
      child: Pressable(
        color: Hue.bone,
        borderRadius: Radii.card,
        scale: 0.985,
        onTap: () {
          Feel.select();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.all(Gap.x18),
          child: Row(
            spacing: Gap.x13,
            children: [
              _CheckMark(on: on),
              Expanded(child: Text(text, style: context.text.titleMedium)),
            ],
          ),
        ),
      ),
    ),
  );
}
