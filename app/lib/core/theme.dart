import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'motion.dart';

/// Colours with a fixed meaning. See docs/design-system.md.
@immutable
class Palette extends ThemeExtension<Palette> {
  const Palette({
    required this.card,
    required this.control,
    required this.track,
    required this.skyTop,
    required this.skyBottom,
    required this.plate,
    required this.bar,
    required this.shadow,
    required this.energy,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.good,
    required this.ask,
    required this.onAsk,
  });

  /// Cards. They have no border and no shadow.
  final Color card;

  /// Quiet controls. White on a card, the card colour on the page.
  final Color control;

  /// The empty part of a ring, a bar or a switch.
  final Color track;

  final Color skyTop;
  final Color skyBottom;
  final Color plate;

  /// The floating navigation bar, over a blur.
  final Color bar;
  final Color shadow;

  /// Colours for health data. A name or number always stands beside them.
  final Color energy;
  final Color protein;
  final Color carbs;
  final Color fat;
  final Color good;

  /// Anything the app wants the user to check.
  final Color ask;
  final Color onAsk;

  /// The darkest colour, for signs on a bright colour in both themes.
  static const charcoal = Color(0xFF1F2025);

  static const light = Palette(
    card: Color(0xFFEBF0F8),
    control: Color(0xFFEBF0F8),
    track: Color(0xFFDCE3EE),
    skyTop: Color(0xFFD2E5FF),
    skyBottom: Color(0xFFFFF9EE),
    plate: Color(0xFFFFFFFF),
    bar: Color(0xE6FFFFFF),
    shadow: Color(0x26000000),
    energy: Color(0xFF415EEE),
    protein: Color(0xFFB9A6FF),
    carbs: Color(0xFFFFCA00),
    fat: Color(0xFFFFAB94),
    good: Color(0xFF31CE01),
    ask: Color(0xFFFFF1C2),
    onAsk: Color(0xFF3D3100),
  );

  static const dark = Palette(
    card: Color(0xFF1B2029),
    control: Color(0xFF1B2029),
    track: Color(0xFF38414F),
    skyTop: Color(0xFF1F3560),
    skyBottom: Color(0xFF141821),
    plate: Color(0xFF1D232D),
    bar: Color(0xE6262D39),
    shadow: Color(0x66000000),
    energy: Color(0xFF7D92FF),
    protein: Color(0xFFB9A6FF),
    carbs: Color(0xFFFFCA00),
    fat: Color(0xFFFFAB94),
    good: Color(0xFF31CE01),
    ask: Color(0xFF2F2B20),
    onAsk: Color(0xFFFFE08A),
  );

  /// The same colours for the inside of a card.
  Palette get onCard => Palette(
    card: card,
    control: this == light ? const Color(0xFFFFFFFF) : const Color(0xFF2B323F),
    track: track,
    skyTop: skyTop,
    skyBottom: skyBottom,
    plate: plate,
    bar: bar,
    shadow: shadow,
    energy: energy,
    protein: protein,
    carbs: carbs,
    fat: fat,
    good: good,
    ask: ask,
    onAsk: onAsk,
  );

  @override
  Palette copyWith() => this;

  @override
  Palette lerp(Palette? other, double t) => t < 0.5 ? this : other ?? this;
}

/// Corner sizes. Cards are the largest, buttons are always pills.
abstract final class Radii {
  static const card = BorderRadius.all(Radius.circular(28));
  static const image = BorderRadius.all(Radius.circular(24));
  static const field = BorderRadius.all(Radius.circular(20));
  static const sheet = BorderRadius.vertical(top: Radius.circular(32));
}

/// A round field that keeps its label inside, above the text, and never cuts
/// its outline open for it.
class _FieldBorder extends OutlineInputBorder {
  const _FieldBorder({super.borderSide}) : super(borderRadius: Radii.field);

  @override
  bool get isOutline => false;

  @override
  _FieldBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
  }) => _FieldBorder(borderSide: borderSide ?? this.borderSide);

  @override
  _FieldBorder scale(double t) => _FieldBorder(borderSide: borderSide.scale(t));

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) => a is _FieldBorder
      ? _FieldBorder(borderSide: BorderSide.lerp(a.borderSide, borderSide, t))
      : super.lerpFrom(a, t);

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) => b is _FieldBorder
      ? _FieldBorder(borderSide: BorderSide.lerp(borderSide, b.borderSide, t))
      : super.lerpTo(b, t);

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0,
    double gapPercentage = 0,
    TextDirection? textDirection,
  }) => super.paint(canvas, rect, textDirection: textDirection);
}

final _themes = <(Brightness, bool), ThemeData>{};

/// The theme of a page, or with [onCard] of the inside of a card.
ThemeData buildTheme(Brightness brightness, {bool onCard = false}) =>
    _themes[(brightness, onCard)] ??= _build(brightness, onCard);

/// Figtree for Latin text. Other scripts use the phone's own fonts, and running
/// text keeps its normal spacing so that joined letters stay joined.
TextTheme _type(Color ink, Color quiet) {
  TextStyle s(
    double size,
    double height,
    FontWeight w, {
    double tight = 0,
    Color? color,
  }) => TextStyle(
    fontFamily: 'Figtree',
    fontSize: size,
    height: height,
    fontWeight: w,
    letterSpacing: size * tight,
    color: color ?? ink,
  );
  const w4 = FontWeight.w400, w5 = FontWeight.w500, w6 = FontWeight.w600;
  return TextTheme(
    displayLarge: s(64, 1, w6, tight: -0.03),
    displayMedium: s(48, 1, w6, tight: -0.03),
    displaySmall: s(40, 1, w6, tight: -0.03),
    headlineLarge: s(34, 1.1, w6, tight: -0.03),
    headlineMedium: s(28, 1.15, w6, tight: -0.03),
    headlineSmall: s(24, 1.2, w6, tight: -0.025),
    titleLarge: s(20, 1.25, w6, tight: -0.02),
    titleMedium: s(17, 1.3, w6, tight: -0.01),
    titleSmall: s(15, 1.35, w6),
    bodyLarge: s(16, 1.45, w4),
    bodyMedium: s(15, 1.45, w4),
    bodySmall: s(13, 1.4, w4, color: quiet),
    labelLarge: s(16, 1.25, w5),
    labelMedium: s(13, 1.3, w5),
    labelSmall: s(12, 1.2, w5),
  );
}

ThemeData _build(Brightness brightness, bool onCard) {
  final dark = brightness == Brightness.dark;
  final base = dark ? Palette.dark : Palette.light;
  final p = onCard ? base.onCard : base;
  const charcoal = Palette.charcoal, cloud = Color(0xFFEBF0F8);
  final canvas = dark ? const Color(0xFF0F1217) : Colors.white;
  final ink = dark ? const Color(0xFFF2F5FA) : const Color(0xFF222326);
  final quiet = dark ? const Color(0xFFA7AFBD) : const Color(0xFF5B5E63);
  final fill = dark ? cloud : charcoal, onFill = dark ? charcoal : cloud;
  final scheme = ColorScheme(
    brightness: brightness,
    primary: fill,
    onPrimary: onFill,
    primaryContainer: p.card,
    onPrimaryContainer: ink,
    secondary: fill,
    onSecondary: onFill,
    secondaryContainer: fill,
    onSecondaryContainer: onFill,
    tertiary: p.energy,
    onTertiary: dark ? charcoal : Colors.white,
    error: dark ? const Color(0xFFFFB0A1) : const Color(0xFFB3261E),
    onError: dark ? charcoal : Colors.white,
    surface: canvas,
    onSurface: ink,
    onSurfaceVariant: quiet,
    surfaceContainerLowest: canvas,
    surfaceContainerLow: p.card,
    surfaceContainer: p.card,
    surfaceContainerHigh: p.card,
    surfaceContainerHighest: p.track,
    outline: quiet,
    outlineVariant: p.track,
    inverseSurface: fill,
    onInverseSurface: onFill,
    inversePrimary: onFill,
    surfaceTint: Colors.transparent,
    shadow: Colors.black,
  );
  final text = _type(ink, quiet);
  // Dims the page behind a sheet. Charcoal would brighten a dark page.
  final scrim = dark ? const Color(0x99000000) : const Color(0x731F2025);

  ButtonStyle pill(Color bg, Color fg) => ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(Size(64, 52)),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    ),
    shape: const WidgetStatePropertyAll(StadiumBorder()),
    elevation: const WidgetStatePropertyAll(0),
    side: const WidgetStatePropertyAll(BorderSide.none),
    // The background is painted below, so that it shrinks with the label.
    backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    splashFactory: NoSplash.splashFactory,
    textStyle: WidgetStatePropertyAll(text.labelLarge),
    iconSize: const WidgetStatePropertyAll(20),
    foregroundColor: WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.disabled) ? quiet : fg,
    ),
    iconColor: WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.disabled) ? quiet : fg,
    ),
    backgroundBuilder: (context, states, child) => PressScale(
      pressed: states.contains(WidgetState.pressed),
      child: AnimatedContainer(
        duration: Motion.of(context, Motion.quick),
        decoration: ShapeDecoration(
          color: states.contains(WidgetState.disabled) ? p.track : bg,
          shape: StadiumBorder(
            side: states.contains(WidgetState.focused)
                ? BorderSide(
                    color: p.energy,
                    width: 3,
                    strokeAlign: BorderSide.strokeAlignOutside,
                  )
                : BorderSide.none,
          ),
        ),
        child: child,
      ),
    ),
  );

  _FieldBorder border([BorderSide side = BorderSide.none]) =>
      _FieldBorder(borderSide: side);

  return ThemeData(
    colorScheme: scheme,
    brightness: brightness,
    fontFamily: 'Figtree',
    textTheme: text,
    extensions: [p],
    scaffoldBackgroundColor: canvas,
    splashFactory: NoSplash.splashFactory,
    splashColor: Colors.transparent,
    highlightColor: ink.withValues(alpha: 0.05),
    appBarTheme: AppBarTheme(
      backgroundColor: canvas,
      foregroundColor: ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      toolbarHeight: 64,
      titleTextStyle: text.titleMedium,
      systemOverlayStyle: systemBars(brightness),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: p.card,
      shape: const RoundedRectangleBorder(borderRadius: Radii.card),
    ),
    filledButtonTheme: FilledButtonThemeData(style: pill(fill, onFill)),
    outlinedButtonTheme: OutlinedButtonThemeData(style: pill(p.control, ink)),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 16),
        ),
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        textStyle: WidgetStatePropertyAll(text.labelLarge),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.disabled) ? quiet : ink,
        ),
        iconColor: WidgetStatePropertyAll(ink),
        overlayColor: WidgetStatePropertyAll(ink.withValues(alpha: 0.06)),
      ),
    ),
    iconTheme: IconThemeData(color: ink, size: 24),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: p.control,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 11.5,
      ),
      border: border(),
      enabledBorder: border(),
      disabledBorder: border(),
      focusedBorder: border(BorderSide(color: fill, width: 2)),
      errorBorder: border(BorderSide(color: scheme.error, width: 2)),
      focusedErrorBorder: border(BorderSide(color: scheme.error, width: 2)),
      hintStyle: text.bodyLarge?.copyWith(color: quiet),
      labelStyle: text.bodyLarge?.copyWith(color: quiet),
      // Flutter draws the raised label at three quarters of its size. This
      // makes it as large as the label of a choice.
      floatingLabelStyle: text.bodySmall?.copyWith(
        fontSize: text.bodySmall!.fontSize! / 0.75,
      ),
      helperStyle: text.bodySmall,
      errorStyle: text.bodySmall?.copyWith(color: scheme.error),
      suffixStyle: text.bodyLarge?.copyWith(color: quiet),
      prefixIconColor: quiet,
      suffixIconColor: quiet,
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide.none,
      showCheckmark: false,
      elevation: 0,
      pressElevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
      labelStyle: text.labelMedium?.copyWith(
        fontSize: 14,
        color: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? onFill : ink,
        ),
      ),
      iconTheme: IconThemeData(color: ink, size: 18),
      color: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? fill : p.control,
      ),
    ),
    switchTheme: SwitchThemeData(
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      trackOutlineWidth: const WidgetStatePropertyAll(0),
      thumbIcon: const WidgetStatePropertyAll(Icon(null)),
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? onFill : Colors.white,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? fill
            : dark
            ? const Color(0xFF566072)
            : const Color(0xFFA9B1BF),
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(7)),
      ),
      side: BorderSide(color: quiet, width: 1.5),
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? fill : Colors.transparent,
      ),
      checkColor: WidgetStatePropertyAll(onFill),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      minTileHeight: 60,
      titleTextStyle: text.labelLarge,
      subtitleTextStyle: text.bodySmall,
      iconColor: ink,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: canvas,
      modalBackgroundColor: canvas,
      modalBarrierColor: scrim,
      elevation: 0,
      dragHandleColor: p.track,
      dragHandleSize: const Size(40, 5),
      // A dark sheet needs an edge to stand out from the dark page behind it.
      shape: RoundedRectangleBorder(
        borderRadius: Radii.sheet,
        side: dark ? BorderSide(color: p.track) : BorderSide.none,
      ),
      constraints: const BoxConstraints(maxWidth: 600),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: canvas,
      elevation: 0,
      barrierColor: scrim,
      shape: const RoundedRectangleBorder(borderRadius: Radii.card),
      titleTextStyle: text.titleLarge,
      contentTextStyle: text.bodyMedium?.copyWith(color: quiet),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: canvas,
      elevation: 8,
      shadowColor: const Color(0x40000000),
      shape: const RoundedRectangleBorder(borderRadius: Radii.field),
      textStyle: text.labelLarge,
      menuPadding: const EdgeInsets.symmetric(vertical: 8),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      backgroundColor: fill,
      contentTextStyle: text.bodyMedium?.copyWith(color: onFill),
      actionTextColor: dark ? const Color(0xFF2F48C8) : Palette.light.carbs,
      shape: const RoundedRectangleBorder(borderRadius: Radii.field),
      insetPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: fill,
      linearTrackColor: p.track,
      borderRadius: BorderRadius.circular(9999),
    ),
    dividerTheme: DividerThemeData(color: p.track, thickness: 1, space: 1),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ink,
      selectionColor: p.energy.withValues(alpha: 0.25),
      selectionHandleColor: p.energy,
    ),
  );
}

/// True while a dark page that is not ours, such as the scanner, is open.
final darkPageOpen = ValueNotifier(false);

/// Clear system bars, with icons that can be read on the page.
SystemUiOverlayStyle systemBars(Brightness b) {
  final icons = b == Brightness.dark ? Brightness.light : Brightness.dark;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: b,
    statusBarIconBrightness: icons,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: icons,
    systemNavigationBarContrastEnforced: false,
  );
}

/// Shrinks a control a little while a finger is on it.
class PressScale extends StatelessWidget {
  const PressScale({
    required this.pressed,
    required this.child,
    super.key,
    this.scale = 0.965,
  });

  final bool pressed;
  final double scale;
  final Widget? child;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: pressed && !MediaQuery.disableAnimationsOf(context) ? scale : 1,
    duration: pressed ? Motion.press : Motion.quick,
    curve: pressed ? Curves.easeOut : Curves.easeOutBack,
    child: child,
  );
}

extension ThemeLookup on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  Palette get palette => Theme.of(this).extension<Palette>()!;
}
