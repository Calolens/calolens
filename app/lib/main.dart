import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/bootstrap.dart';
import 'core/db/database.dart';
import 'core/motion.dart';
import 'core/router.dart';
import 'core/secrets.dart';
import 'core/state.dart';
import 'core/text.dart';
import 'core/theme.dart';
import 'l10n/app_localizations.dart';
import 'widgets/common.dart' as ui;
import 'widgets/surfaces.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Space Grotesk',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
    yield LicenseEntryWithLineBreaks([
      'Phosphor Icons',
    ], await rootBundle.loadString('assets/fonts/icons-licence.txt'));
    yield LicenseEntryWithLineBreaks([
      'Lucide',
    ], await rootBundle.loadString('assets/fonts/lucide-licence.txt'));
    yield LicenseEntryWithLineBreaks([
      'Lobe Icons',
    ], await rootBundle.loadString('assets/fonts/lobe-icons-licence.txt'));
  });
  runApp(const Bootstrap());
}

/// Opens the data, then starts the app. Shows a way out when that fails.
class Bootstrap extends StatefulWidget {
  const Bootstrap({super.key, this.secrets = const DeviceSecretStore()});

  final SecretStore secrets;

  @override
  State<Bootstrap> createState() => _BootstrapState();
}

class _BootstrapState extends State<Bootstrap> {
  AppData? _data;
  Object? _problem;
  int _failures = 0;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open({bool startOver = false}) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final data = await (startOver ? startNewDiary : openAppData)(
        widget.secrets,
      );
      if (mounted) setState(() => _data = data);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _problem = e;
        // Starting over is a new try, not the same one again.
        _failures = startOver ? 1 : _failures + 1;
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_data case final data?) {
      return ProviderScope(
        // Errors are shown at once. Retrying by itself could send data twice.
        retry: (_, _) => null,
        overrides: [
          appDataProvider.overrideWithValue(data),
          secretsProvider.overrideWithValue(widget.secrets),
        ],
        child: const CaloLensApp(),
      );
    }
    return _Shell(
      home: _failures == 0
          ? const _Opening()
          : _StartFailed(
              keyLost: _problem is DatabaseKeyException,
              tries: _failures,
              busy: _busy,
              onRetry: _open,
              onStartOver: () => _open(startOver: true),
            ),
    );
  }
}

class CaloLensApp extends ConsumerWidget {
  const CaloLensApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'CaloLens',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      localizationsDelegates: localizationDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: _withBars,
    );
  }
}

/// Clear bars on every page. MaterialApp alone would make the bottom bar black.
/// With large text the name of a field stands above its text from the start,
/// where it has more room.
Widget _withBars(BuildContext context, Widget? child) {
  final theme = Theme.of(context);
  return AnnotatedRegion(
    value: systemBars,
    child: context.largeText
        ? Theme(
            data: theme.copyWith(
              inputDecorationTheme: theme.inputDecorationTheme.copyWith(
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            child: child!,
          )
        : child!,
  );
}

const localizationDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

class _Shell extends StatelessWidget {
  const _Shell({required this.home});

  final Widget home;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    localizationsDelegates: localizationDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: _withBars,
    home: home,
  );
}

/// The name of the app and what it is doing, once that takes long enough to
/// be noticed. The first start copies the food database.
class _Opening extends StatefulWidget {
  const _Opening();

  @override
  State<_Opening> createState() => _OpeningState();
}

class _OpeningState extends State<_Opening> {
  bool _slow = false;
  late final _wait = Timer(
    const Duration(milliseconds: 400),
    () => setState(() => _slow = true),
  );

  @override
  void initState() {
    super.initState();
    _wait;
  }

  @override
  void dispose() {
    _wait.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: AnimatedOpacity(
        opacity: _slow ? 1 : 0,
        duration: Motion.of(context, Motion.quick),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: Gap.x13,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: Gap.x7,
              children: [
                const ConfettiDots(),
                Text('CaloLens', style: context.text.titleMedium),
              ],
            ),
            if (_slow)
              Semantics(
                liveRegion: true,
                child: Text(
                  context.l.openingDiary,
                  style: context.text.bodyMedium?.copyWith(color: Hue.ash),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

class _StartFailed extends StatelessWidget {
  const _StartFailed({
    required this.keyLost,
    required this.tries,
    required this.busy,
    required this.onRetry,
    required this.onStartOver,
  });

  final bool keyLost;

  final int tries;
  final bool busy;
  final VoidCallback onRetry;
  final VoidCallback onStartOver;

  Future<void> _askStartOver(BuildContext context) async {
    final l = context.l;
    if (await ui.confirm(
      context,
      title: l.startOverTitle,
      body: l.startOverBody,
      action: l.startOver,
    )) {
      onStartOver();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      body: SafeArea(
        child: ui.PageBody(
          top: Gap.x53,
          children: [
            Semantics(
              header: true,
              child: Text(
                l.startFailedTitle,
                style: context.text.headlineLarge,
              ),
            ),
            const SizedBox(height: Gap.x26),
            Semantics(
              liveRegion: true,
              child: ui.AskBox.problem(
                l.again(
                  tries,
                  keyLost
                      ? l.startKeyLost
                      : tries > 1
                      ? l.startFailedAgain
                      : l.startFailed,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ui.BottomAction(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x9,
          children: [
            FilledButton(
              onPressed: busy ? null : onRetry,
              child: ui.BusyLabel(
                busy ? l.openingDiary : l.tryAgain,
                busy: busy,
              ),
            ),
            if (keyLost)
              OutlinedButton(
                onPressed: busy ? null : () => _askStartOver(context),
                child: Text(l.startOver),
              ),
          ],
        ),
      ),
    );
  }
}
