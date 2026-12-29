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
import '../../widgets/choice_row.dart';
import '../../widgets/common.dart';
import '../../widgets/not_opened.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/whole_words.dart';
import '../engine/engine_text.dart';

/// Stands in for a page whose saved setups could not be read.
Widget _notOpened(BuildContext context, WidgetRef ref, String title) =>
    NotOpened(
      title: title,
      problem: context.l.aiNotOpened,
      retry: () => ref.refresh(providerSetupsProvider.future),
    );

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

String _dataNote(AppLocalizations l, AiVendor v) => switch (v) {
  AiVendor.sarvam => l.sarvamData,
  AiVendor.google => l.googleData,
  AiVendor.openai => l.openaiData,
  AiVendor.anthropic => l.anthropicData,
  AiVendor.custom => l.customData,
};

/// The provider's own pages about keys and data use. Google keeps the part
/// about data in the terms of its API.
const _links = {
  AiVendor.sarvam: (
    'https://dashboard.sarvam.ai',
    'https://www.sarvam.ai/privacy-policy',
  ),
  AiVendor.google: (
    'https://aistudio.google.com/apikey',
    'https://ai.google.dev/gemini-api/terms',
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
typedef _Left = ({List<String> words, bool adult, bool agreed});

/// Consent and key for one provider. The engine says which model does what.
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
  final _model = TextEditingController();
  bool _agreed = false, _adult = false, _loaded = false;
  bool _busy = false, _removing = false;
  bool _showKey = false;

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

  @override
  void dispose() {
    for (final c in [_key, _url, _model]) {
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
    if (_custom) _model.text = s.mainModel ?? '';
    _stored = _words;
    // Undo after leaving opens the page again with what was typed.
    if (GoRouterState.of(context).extra case final _Left left) {
      for (final (i, c) in _fields.indexed) {
        c.text = left.words[i];
      }
      _adult = left.adult;
      _agreed = left.agreed;
    }
  }

  List<TextEditingController> get _fields => [_url, _key, _model];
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
    final _Left left = (words: _words, adult: _adult, agreed: _agreed);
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
    return null;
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
    var main = _custom ? _model.text.trim() : null;
    final router = GoRouter.of(context), navigator = Navigator.of(context);
    final offer = _wayBack(l.setupNotSaved(name), l.openAgain);
    // The saved key can come after the page is gone.
    final adapter = ref.read(aiHttpAdapterProvider);
    setState(() => _busy = true);
    try {
      final used = key.isNotEmpty
          ? key
          : await ref.read(secretsProvider).read(apiKeyName(_v.name));
      final provider = buildProvider(
        ProviderSetup(
          vendor: _v,
          hasKey: true,
          models: _v.defaultModels,
          baseUrl: url,
        ),
        used,
        adapter: adapter,
      );
      await provider.checkKey();
      if (main != null && main.isEmpty) {
        final all = await provider.listModels();
        if (leftPage(this)) return;
        if (all.isEmpty) return _fail(l, l.modelNeeded, _modelFocus);
        main = all.length == 1 ? all.single.id : await _pickMain(all);
        if (main == null) return mounted ? setState(() => _busy = false) : null;
        _model.text = main;
      }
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
            models: {AiJob.photo: ?main},
            consent: true,
          );
      await settings.change(
        (s) => s.copyWith(engine: _withIt(s.engine, main, old.mainModel)),
      );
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

  Future<String?> _pickMain(List<ModelInfo> all) async => (await chooseOne(
    context,
    title: context.l.pickMainModel,
    options: [for (final m in all) (m.id, m.name, null)],
    value: '',
  ))?.$1;

  /// The first key does everything it can. A later one only gets the jobs that
  /// nobody has, and the engine page suggests a better mix.
  Engine _withIt(Engine now, String? main, String? oldMain) {
    final own = engineOf(_v, main: main);
    if (now.vendors.isEmpty) return own;
    return {
      for (final e in now.entries)
        e.key:
            _custom && main != null && e.value == EnginePart(_v, oldMain ?? '')
            ? EnginePart(_v, main)
            : e.value,
    }.filledWith(own);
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

  /// With one provider nothing is left to choose, so the engine closes as well.
  void _leave(GoRouter router) {
    if (!router.canPop()) return router.go('/settings');
    router.pop();
    final ready = ref.read(providerSetupsProvider).value?.values;
    if ((ready?.where((s) => s.ready).length ?? 0) > 1) return;
    if (router.state.matchedLocation == '/engine' && router.canPop()) {
      router.pop();
    }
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
    final jobs = {
      for (final e in ref.read(settingsProvider).engine.entries)
        if (e.value?.vendor == v) e.key: e.value,
    };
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
    Feel.gone();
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
            await settings.change(
              (s) => s.copyWith(engine: {...s.engine, ...jobs}),
            );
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
      final title = l.vendor(_v);
      return saved.hasError
          ? _notOpened(context, ref, title)
          : AppPage(title: title, icon: vendorSign(_v));
    }
    _load(setup);
    final agreed = setup.consented || _agreed && _adult;
    final active =
        setup.ready &&
        ref.watch(
          settingsProvider.select((s) => s.engine.vendors.contains(_v)),
        );
    return PopScope(
      onPopInvokedWithResult: (didPop, _) => didPop ? _left() : null,
      child: AppPage(
        title: l.vendor(_v),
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
          child: WholeWords(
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
                  child: PillLabel(
                    AppIcons.external,
                    _v == AiVendor.google ? l.readTerms : l.readPrivacyPolicy,
                  ),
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
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: getKey,
            ),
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
            _model,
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
    bool hidden = false,
  }) {
    final problem = focus != null && _missing?.$1 == focus
        ? _missing!.$2
        : null;
    // Beside a button a long name would get too small to read.
    final room = MediaQuery.sizeOf(context).width - 2 * Gap.page - 2 * Gap.x18;
    final style = context.text.bodyLarge!;
    final above =
        suffix is OutlinedButton &&
        textSize(context, label, style).width +
                textSize(
                  context,
                  context.l.paste,
                  context.text.labelMedium!,
                ).width +
                2 * Gap.x18 +
                Gap.x9 >
            room;
    final field = TextField(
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
        // Long in some languages, and there is only one line.
        label: above
            ? null
            : FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
        hintText: hint,
        helperText: helper,
        helperMaxLines: 12,
        suffixIcon: suffix == null
            ? null
            : Padding(
                padding: const EdgeInsetsDirectional.only(end: Gap.x9),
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
    if (!above) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x7,
      children: [
        ExcludeSemantics(child: Text(label, style: context.text.titleMedium)),
        Semantics(label: label, child: field),
      ],
    );
  }
}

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
