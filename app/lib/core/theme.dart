import 'package:material_ui/material_ui.dart';

/// Colours with a fixed meaning in this app. Named after the kitchen: a steel
/// thali, brinjal, turmeric, curry leaf and tamarind.
@immutable
class Palette extends ThemeExtension<Palette> {
  const Palette({
    required this.steel,
    required this.steelEdge,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.ask,
    required this.onAsk,
  });

  /// The plate and its rim.
  final Color steel;
  final Color steelEdge;

  /// Checked with a colour-blindness and contrast validator for both themes.
  final Color protein;
  final Color carbs;
  final Color fat;

  /// Background and text of anything the app wants the user to check.
  final Color ask;
  final Color onAsk;

  static const light = Palette(
    steel: Color(0xFFE9ECF1),
    steelEdge: Color(0xFFCCD2DC),
    protein: Color(0xFF17805A),
    carbs: Color(0xFFBD7A00),
    fat: Color(0xFFA8402A),
    ask: Color(0xFFFFF0CC),
    onAsk: Color(0xFF4A3300),
  );

  static const dark = Palette(
    steel: Color(0xFF2B2733),
    steelEdge: Color(0xFF484252),
    protein: Color(0xFF2FA878),
    carbs: Color(0xFFC98F1E),
    fat: Color(0xFFBE4B3A),
    ask: Color(0xFF3F3010),
    onAsk: Color(0xFFFFE2A3),
  );

  @override
  Palette copyWith() => this;

  @override
  Palette lerp(Palette? other, double t) => t < 0.5 ? this : other ?? this;
}

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: const Color(0xFF4B2560),
        brightness: brightness,
      ).copyWith(
        primary: dark ? const Color(0xFFD9B8EA) : const Color(0xFF4B2560),
        onPrimary: dark ? const Color(0xFF331545) : Colors.white,
        surface: dark ? const Color(0xFF17141C) : const Color(0xFFF6F7F9),
        surfaceContainerLowest: dark ? const Color(0xFF211D28) : Colors.white,
        surfaceContainerLow: dark ? const Color(0xFF211D28) : Colors.white,
        outlineVariant: dark
            ? const Color(0xFF3A3543)
            : const Color(0xFFDDE1E8),
      );
  final base = ThemeData(colorScheme: scheme, brightness: brightness);
  final text = base.textTheme;
  return base.copyWith(
    extensions: [dark ? Palette.dark : Palette.light],
    scaffoldBackgroundColor: scheme.surface,
    textTheme: text.copyWith(
      displaySmall: text.displaySmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: text.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLowest,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surfaceContainerLowest,
      height: 68,
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

extension ThemeLookup on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  Palette get palette => Theme.of(this).extension<Palette>()!;
}
