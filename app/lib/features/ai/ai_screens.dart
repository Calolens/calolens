import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/secrets.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../log/ai_failure.dart';

/// Pick who analyses meals, or stay offline.
class AiProvidersScreen extends ConsumerWidget {
  const AiProvidersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final active = ref.watch(settingsProvider.select((s) => s.providerId));
    final setups = ref.watch(providerSetupsProvider).value;
    return Scaffold(
      appBar: AppBar(title: Text(l.aiTitle)),
      body: PageBody(
        children: [
          Text(l.aiIntro),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final v in AiVendor.values)
                  ListTile(
                    title: Text(vendorName(l, v)),
                    subtitle: Text(vendorNote(l, v)),
                    isThreeLine: true,
                    trailing: active == v.name && (setups?[v]?.ready ?? false)
                        ? Icon(
                            Icons.check_circle,
                            color: context.colors.primary,
                            semanticLabel: l.inUse,
                          )
                        : const Icon(Icons.chevron_right),
                    onTap: () => context.push('/ai/${v.name}'),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: active == null
                ? null
                : () => ref
                      .read(settingsProvider.notifier)
                      .change((s) => s.copyWith(providerId: () => null)),
            child: Text(active == null ? l.offlineNow : l.goOffline),
          ),
        ],
      ),
    );
  }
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

/// Consent, key and models for one provider.
class AiProviderScreen extends ConsumerStatefulWidget {
  const AiProviderScreen(this.vendor, {super.key});

  final AiVendor vendor;

  @override
  ConsumerState<AiProviderScreen> createState() => _AiProviderScreenState();
}

class _AiProviderScreenState extends ConsumerState<AiProviderScreen> {
  final _key = TextEditingController();
  final _url = TextEditingController();
  final _models = {for (final j in AiJob.values) j: TextEditingController()};
  bool _agreed = false, _adult = false, _busy = false, _loaded = false;
  Object? _error;
  String? _problem;

  AiVendor get _v => widget.vendor;

  Iterable<AiJob> get _jobs => _v == AiVendor.custom
      ? AiJob.values.where((j) => j != AiJob.voice)
      : _v.defaultModels.keys;

  @override
  void dispose() {
    _key.dispose();
    _url.dispose();
    for (final c in _models.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _load(ProviderSetup s) {
    if (_loaded) return;
    _loaded = true;
    _url.text = s.baseUrl ?? '';
    _agreed = _adult = s.consented;
    for (final e in s.models.entries) {
      _models[e.key]!.text = e.value;
    }
  }

  Future<void> _use(ProviderSetup old) async {
    final l = context.l, name = vendorName(l, _v);
    FocusScope.of(context).unfocus();
    setState(() {
      _problem = null;
      _error = null;
    });
    final key = _key.text.trim(), url = _url.text.trim();
    if (_v == AiVendor.custom) {
      final u = Uri.tryParse(url);
      if (u == null || u.scheme != 'https' || u.host.isEmpty) {
        setState(() => _problem = l.httpsNeeded);
        return;
      }
      // One model name is enough for every job except speech.
      final main = _models[AiJob.photo]!.text.trim();
      if (main.isEmpty) {
        setState(() => _problem = l.modelNeeded);
        return;
      }
    } else if (key.isEmpty && !old.hasKey) {
      setState(() => _problem = l.keyNeeded);
      return;
    }
    final models = {
      for (final j in _jobs)
        if (_models[j]!.text.trim().isNotEmpty)
          j: _models[j]!.text.trim()
        else if (_v == AiVendor.custom && j != AiJob.speech)
          j: _models[AiJob.photo]!.text.trim(),
    };
    setState(() => _busy = true);
    try {
      final used = key.isNotEmpty
          ? key
          : await ref.read(secretsProvider).read(apiKeyName(_v.name));
      await buildProvider(
        ProviderSetup(
          vendor: _v,
          hasKey: true,
          models: models,
          baseUrl: _v == AiVendor.custom ? url : null,
        ),
        used,
        adapter: ref.read(aiHttpAdapterProvider),
      ).checkKey();
      await ref
          .read(providerSetupsProvider.notifier)
          .save(
            _v,
            apiKey: key.isEmpty ? null : key,
            baseUrl: _v == AiVendor.custom ? url : null,
            models: models,
            consent: true,
          );
      await ref
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(providerId: () => _v.name));
      _key.clear();
      if (!mounted) return;
      showMessage(context, l.providerReady(name));
      context.pop();
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, name = vendorName(l, _v);
    final setup = ref.watch(providerSetupsProvider).value?[_v];
    if (setup == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    _load(setup);
    final links = _links[_v];
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: PageBody(
        children: [
          Text(l.whatIsSent, style: context.text.titleMedium),
          const SizedBox(height: 8),
          for (final t in [
            l.sendsPhoto,
            if (_v != AiVendor.anthropic) l.sendsVoice,
            l.sendsNumbers,
            l.neverSends,
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(child: Text(t)),
                ],
              ),
            ),
          const SizedBox(height: 8),
          AskBox(child: Text(_dataNote(l, _v))),
          if (links != null)
            Wrap(
              children: [
                TextButton(
                  onPressed: () => _open(links.$1),
                  child: Text(l.getKey),
                ),
                TextButton(
                  onPressed: () => _open(links.$2),
                  child: Text(l.readPrivacyPolicy),
                ),
              ],
            ),
          const SizedBox(height: 12),
          if (_v == AiVendor.custom) ...[
            TextField(
              controller: _url,
              keyboardType: TextInputType.url,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l.serverAddress,
                hintText: 'https://ai.example.org/v1',
              ),
            ),
            const SizedBox(height: 12),
          ],
          TextField(
            controller: _key,
            obscureText: true,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.visiblePassword,
            decoration: InputDecoration(
              labelText: _v == AiVendor.custom ? l.apiKeyOptional : l.apiKey,
              helperText: setup.hasKey ? l.keySaved : l.keyStored,
              helperMaxLines: 2,
            ),
          ),
          const SizedBox(height: 8),
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            shape: const Border(),
            initiallyExpanded: _v == AiVendor.custom,
            title: Text(l.models),
            subtitle: Text(l.modelsHelp),
            children: [
              for (final j in _jobs)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: TextField(
                    controller: _models[j],
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: switch (j) {
                        AiJob.photo => l.jobPhoto,
                        AiJob.text => l.jobText,
                        AiJob.photoDecision => l.jobPhotoDecision,
                        AiJob.textDecision => l.jobTextDecision,
                        AiJob.summary => l.jobSummary,
                        AiJob.speech => l.jobSpeech,
                        AiJob.voice => l.jobVoice,
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 12),
            ],
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _adult,
            onChanged: (v) => setState(() => _adult = v!),
            title: Text(l.adultConfirm),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _agreed,
            onChanged: (v) => setState(() => _agreed = v!),
            title: Text(l.consent(name)),
          ),
          if (_problem != null) ...[
            const SizedBox(height: 8),
            AskBox(child: Text(_problem!)),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            AiFailure(error: _error!, provider: name),
          ],
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _agreed && _adult && !_busy ? () => _use(setup) : null,
            child: Text(_busy ? l.checkingKey : l.checkAndUse),
          ),
          if (setup.hasKey || setup.consented) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: _busy
                  ? null
                  : () async {
                      await ref
                          .read(providerSetupsProvider.notifier)
                          .forget(_v);
                      if (context.mounted) {
                        showMessage(context, l.keyRemoved);
                        context.pop();
                      }
                    },
              child: Text(l.removeKey),
            ),
          ],
        ],
      ),
    );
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
}
