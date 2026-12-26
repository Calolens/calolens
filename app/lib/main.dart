import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/bootstrap.dart';
import 'core/db/database.dart';
import 'core/router.dart';
import 'core/secrets.dart';
import 'core/state.dart';
import 'core/text.dart';
import 'core/theme.dart';
import 'core/theme_mode.dart';
import 'l10n/app_localizations.dart';
import 'widgets/common.dart' as ui;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Figtree',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
  });
  await loadThemeMode();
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
  late Future<AppData> _data = openAppData(widget.secrets);

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _data,
    builder: (context, s) {
      if (s.connectionState != ConnectionState.done) {
        return const _Shell(home: Scaffold(body: SizedBox.expand()));
      }
      if (s.hasError) {
        return _Shell(
          home: _StartFailed(
            keyLost: s.error is DatabaseKeyException,
            onRetry: () => setState(() => _data = openAppData(widget.secrets)),
            onStartOver: () async {
              await setDiaryAside(widget.secrets);
              setState(() => _data = openAppData(widget.secrets));
            },
          ),
        );
      }
      return ProviderScope(
        // Errors are shown at once. Retrying by itself could send data twice.
        retry: (_, _) => null,
        overrides: [
          appDataProvider.overrideWithValue(s.data!),
          secretsProvider.overrideWithValue(widget.secrets),
        ],
        child: const CaloLensApp(),
      );
    },
  );
}

class CaloLensApp extends ConsumerWidget {
  const CaloLensApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return ValueListenableBuilder(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp.router(
        title: 'CaloLens',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: mode,
        // Cards have a theme of their own, which cannot fade with the page.
        themeAnimationStyle: AnimationStyle.noAnimation,
        localizationsDelegates: localizationDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: _withBars,
      ),
    );
  }
}

/// Clear bars on every page. MaterialApp alone would make the bottom bar black.
Widget _withBars(BuildContext context, Widget? child) => ValueListenableBuilder(
  valueListenable: darkPageOpen,
  builder: (context, dark, child) => AnnotatedRegion(
    value: systemBars(dark ? Brightness.dark : Theme.of(context).brightness),
    child: child!,
  ),
  child: child,
);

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
    theme: buildTheme(Brightness.light),
    darkTheme: buildTheme(Brightness.dark),
    themeMode: themeMode.value,
    localizationsDelegates: localizationDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: _withBars,
    home: home,
  );
}

class _StartFailed extends StatelessWidget {
  const _StartFailed({
    required this.keyLost,
    required this.onRetry,
    required this.onStartOver,
  });

  final bool keyLost;
  final VoidCallback onRetry;
  final VoidCallback onStartOver;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      body: SafeArea(
        child: ui.PageBody(
          children: [
            const SizedBox(height: 48),
            Text(l.startFailedTitle, style: context.text.headlineSmall),
            const SizedBox(height: 12),
            Text(keyLost ? l.startKeyLost : l.startFailed),
            const SizedBox(height: 24),
            FilledButton(onPressed: onRetry, child: Text(l.tryAgain)),
            if (keyLost) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () async {
                  if (await ui.confirm(
                    context,
                    title: l.startOverTitle,
                    body: l.startOverBody,
                    action: l.startOver,
                  )) {
                    onStartOver();
                  }
                },
                child: Text(l.startOver),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
