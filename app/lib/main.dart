import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/bootstrap.dart';
import 'core/db/database.dart';
import 'core/language.dart';
import 'core/router.dart';
import 'core/secrets.dart';
import 'core/state.dart';
import 'core/text.dart';
import 'core/theme.dart';
import 'core/units.dart';
import 'features/log/doors.dart';
import 'features/reminders/reminder_keeper.dart';
import 'l10n/app_localizations.dart';
import 'widgets/common.dart' as ui;
import 'widgets/opening.dart';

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

  /// The start is over and only the app is left.
  bool _opened = false;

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
      if (!mounted) return;
      setState(() {
        _data = data;
        // After a problem the app comes at once.
        _opened = _failures > 0;
      });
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
    final data = _data;
    return Stack(
      textDirection: TextDirection.ltr,
      fit: StackFit.expand,
      children: [
        if (data != null)
          ProviderScope(
            key: const ValueKey('app'),
            // Errors are shown at once. Retrying by itself could send data
            // twice.
            retry: (_, _) => null,
            overrides: [
              appDataProvider.overrideWithValue(data),
              secretsProvider.overrideWithValue(widget.secrets),
            ],
            child: const CaloLensApp(),
          ),
        // Above the app, which shows through once the lens opens. It then no
        // longer takes a touch or speaks.
        if (!_opened)
          IgnorePointer(
            key: const ValueKey('start'),
            ignoring: data != null,
            child: ExcludeSemantics(
              excluding: data != null,
              child: _Shell(
                home: _failures == 0
                    ? Opening(
                        ready: data != null,
                        onDone: () => setState(() => _opened = true),
                      )
                    : _StartFailed(
                        keyLost: _problem is DatabaseKeyException,
                        tries: _failures,
                        busy: _busy,
                        onRetry: _open,
                        onStartOver: () => _open(startOver: true),
                      ),
              ),
            ),
          ),
      ],
    );
  }
}

class CaloLensApp extends ConsumerWidget {
  const CaloLensApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final language = ref.watch(appLanguageProvider);
    final units = ref.watch(settingsProvider.select((s) => s.units));
    return MaterialApp.router(
      title: 'CaloLens',
      debugShowCheckedModeBanner: false,
      theme: themeFor(language.code),
      locale: language.locale,
      localizationsDelegates: localizationDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => UnitsScope(
        units: units,
        child: ReminderKeeper(
          router: router,
          child: Doors(router: router, child: _withBars(context, child)),
        ),
      ),
    );
  }
}

/// Clear bars on every page. MaterialApp alone would make the bottom bar black.
/// With large text the name of a field stands above its text from the start,
/// where it has more room.
Widget _withBars(BuildContext context, Widget? child) {
  clock24 = MediaQuery.alwaysUse24HourFormatOf(context);
  final theme = Theme.of(context);
  return AnnotatedRegion<SystemUiOverlayStyle>(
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

class _Shell extends StatelessWidget {
  const _Shell({required this.home});

  final Widget home;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: themeFor(phoneLanguage().code),
    locale: phoneLanguage().locale,
    localizationsDelegates: localizationDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: _withBars,
    home: home,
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
