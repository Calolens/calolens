import 'dart:math' show max;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'motion.dart';

/// Every colour of the app. What each one is for is in DESIGN.md.
abstract final class Hue {
  /// The one pill on a screen that logs or saves a meal, or starts the app.
  static const lime = Color(0xFF05C92F);

  // The confetti colours. Text and icons on them are always obsidian.
  static const yellow = Color(0xFFFCEA59);
  static const pink = Color(0xFFFFD0E2);
  static const blue = Color(0xFFA7CBF6);

  /// Text and icons.
  static const obsidian = Color(0xFF000000);

  /// Borders and dark surfaces.
  static const carbon = Color(0xFF0F0F0F);

  /// Muted text.
  static const ash = Color(0xFF5A585A);

  /// Quiet borders. Too light for text on [bone] or [plaster].
  static const slate = Color(0xFF6E726E);

  /// The page.
  static const paper = Color(0xFFF9FAF9);

  /// Cards.
  static const white = Color(0xFFFFFFFF);

  /// Rows and the navigation bar.
  static const bone = Color(0xFFECEFEC);

  /// Fields, disabled controls and empty tracks.
  static const plaster = Color(0xFFEEEEEE);

  // What the confetti colours stand for.
  static const protein = pink;
  static const carbs = yellow;
  static const fat = blue;

  /// Something to check.
  static const ask = yellow;

  /// Something that failed.
  static const problem = pink;

  /// Something good to know.
  static const info = blue;
}

/// The only distances in the app.
abstract final class Gap {
  static const x4 = 4.0;
  static const x7 = 7.0;
  static const x9 = 9.0;
  static const x11 = 11.0;
  static const x13 = 13.0;
  static const x18 = 18.0;
  static const x26 = 26.0;
  static const x31 = 31.0;
  static const x35 = 35.0;
  static const x42 = 42.0;
  static const x44 = 44.0;
  static const x53 = 53.0;
  static const x55 = 55.0;
  static const x70 = 70.0;
  static const x80 = 80.0;
  static const x105 = 105.0;
  static const x149 = 149.0;

  /// Left and right of every page.
  static const page = x18;

  /// Inside a card.
  static const card = EdgeInsets.all(x26);
}

/// Corner sizes.
abstract final class Radii {
  static const nav = BorderRadius.all(Radius.circular(9));
  static const tag = BorderRadius.all(Radius.circular(14));
  static const card = BorderRadius.all(Radius.circular(17.5));
  static const input = BorderRadius.all(Radius.circular(35));
  static const button = BorderRadius.all(Radius.circular(35));
  static const large = BorderRadius.all(Radius.circular(53));
  static const sheet = BorderRadius.vertical(top: Radius.circular(35));
}

/// The thin line around cards, toggles and quiet buttons.
const hairline = BorderSide(color: Hue.carbon);

/// A round field that keeps its label inside, above the text, and never cuts
/// its outline open for it.
class _FieldBorder extends OutlineInputBorder {
  const _FieldBorder({super.borderSide = BorderSide.none})
    : super(borderRadius: Radii.input);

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

/// The top of a sheet: round corners and a line that ends where the sides of
/// the phone begin.
class _SheetBorder extends RoundedRectangleBorder {
  const _SheetBorder() : super(borderRadius: Radii.sheet, side: hairline);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final r = Radii.sheet.topLeft.x, box = rect.deflate(side.width / 2);
    final corner = Radius.circular(r);
    canvas.drawPath(
      Path()
        ..moveTo(box.left, box.top + r)
        ..arcToPoint(Offset(box.left + r, box.top), radius: corner)
        ..lineTo(box.right - r, box.top)
        ..arcToPoint(Offset(box.right, box.top + r), radius: corner),
      side.toPaint(),
    );
  }
}

/// Space Grotesk for Latin text. Other scripts use the phone's own fonts.
/// Medium for everything that is read, semibold for everything that is seen.
///
/// Letters of other scripts reach higher and lower. A line of theirs is never
/// lower than [least], so that no mark is cut or touches the next line.
TextTheme _textOf(double least) {
  TextStyle s(double size, double height, {Color color = Hue.obsidian}) =>
      TextStyle(
        fontFamily: 'SpaceGrotesk',
        fontSize: size,
        height: max(height, least),
        fontWeight: size >= 35 ? FontWeight.w600 : FontWeight.w500,
        letterSpacing: 0,
        color: color,
      );
  return TextTheme(
    displayLarge: s(153, 0.8),
    displayMedium: s(84, 0.9),
    displaySmall: s(53, 1.02),
    headlineLarge: s(35, 1.06),
    headlineMedium: s(28, 1.1),
    headlineSmall: s(25, 1.13),
    titleLarge: s(21, 1.2),
    titleMedium: s(18, 1.25),
    titleSmall: s(14, 1.4),
    bodyLarge: s(18, 1.5),
    bodyMedium: s(14, 1.5),
    bodySmall: s(13, 1.4, color: Hue.ash),
    labelLarge: s(18, 1.25),
    labelMedium: s(14, 1.3),
    labelSmall: s(11, 1.5),
  );
}

/// The text of the app in English.
final _latin = _textOf(0);

/// The giant numbers. They are 0 to 9 in every language, so they keep the tight
/// line.
final numberText = _latin;

/// The shape and feel of every pill.
ButtonStyle _pill(
  Color fill,
  Color ink,
  TextTheme text, {
  BorderSide side = BorderSide.none,
}) {
  Color fg(Set<WidgetState> s) =>
      s.contains(WidgetState.disabled) ? Hue.ash : ink;
  return ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(Size(64, 58)),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: Gap.x26, vertical: Gap.x13),
    ),
    shape: const WidgetStatePropertyAll(
      RoundedRectangleBorder(borderRadius: Radii.button),
    ),
    elevation: const WidgetStatePropertyAll(0),
    side: const WidgetStatePropertyAll(BorderSide.none),
    // The background is painted below, so that it shrinks with the label.
    backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    splashFactory: NoSplash.splashFactory,
    textStyle: WidgetStatePropertyAll(text.labelLarge),
    iconSize: const WidgetStatePropertyAll(22),
    foregroundColor: WidgetStateProperty.resolveWith(fg),
    iconColor: WidgetStateProperty.resolveWith(fg),
    backgroundBuilder: (context, states, child) {
      final off = states.contains(WidgetState.disabled);
      return PressScale(
        pressed: states.contains(WidgetState.pressed),
        child: AnimatedContainer(
          duration: Motion.of(context, Motion.quick),
          decoration: ShapeDecoration(
            color: off
                ? Hue.plaster
                : fill == Colors.transparent &&
                      states.contains(WidgetState.pressed)
                ? Hue.bone
                : fill,
            shape: RoundedRectangleBorder(
              borderRadius: Radii.button,
              side: off ? BorderSide.none : side,
            ),
          ),
          foregroundDecoration: states.contains(WidgetState.focused)
              ? const ShapeDecoration(shape: _focusRing)
              : null,
          // A label in two lines stays in the middle.
          child: DefaultTextStyle.merge(
            textAlign: TextAlign.center,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      );
    },
  );
}

/// Drawn a little outside a control that the keyboard has reached.
const _focusRing = RoundedRectangleBorder(
  borderRadius: Radii.button,
  side: BorderSide(color: Hue.carbon, width: 2, strokeAlign: 4),
);

/// The green pill. Use it through ActionPill.
ButtonStyle limePill(BuildContext context) =>
    _pill(Hue.lime, Hue.obsidian, context.text);

/// Smaller pills, for the end of a row.
const smallPill = ButtonStyle(
  minimumSize: WidgetStatePropertyAll(Size(48, 48)),
  padding: WidgetStatePropertyAll(
    EdgeInsets.symmetric(horizontal: Gap.x18, vertical: Gap.x7),
  ),
  textStyle: WidgetStatePropertyAll(
    TextStyle(
      fontFamily: 'SpaceGrotesk',
      fontSize: 14,
      height: 1.3,
      fontWeight: FontWeight.w500,
    ),
  ),
  iconSize: WidgetStatePropertyAll(18),
);

const _scheme = ColorScheme(
  brightness: Brightness.light,
  primary: Hue.carbon,
  onPrimary: Hue.white,
  primaryContainer: Hue.bone,
  onPrimaryContainer: Hue.obsidian,
  secondary: Hue.carbon,
  onSecondary: Hue.white,
  secondaryContainer: Hue.carbon,
  onSecondaryContainer: Hue.white,
  tertiary: Hue.carbon,
  onTertiary: Hue.white,
  // Problems are told with words and a pink sticker, not with red text.
  error: Hue.obsidian,
  onError: Hue.white,
  errorContainer: Hue.problem,
  onErrorContainer: Hue.obsidian,
  surface: Hue.paper,
  onSurface: Hue.obsidian,
  onSurfaceVariant: Hue.ash,
  surfaceContainerLowest: Hue.white,
  surfaceContainerLow: Hue.white,
  surfaceContainer: Hue.bone,
  surfaceContainerHigh: Hue.white,
  surfaceContainerHighest: Hue.bone,
  outline: Hue.carbon,
  outlineVariant: Hue.slate,
  inverseSurface: Hue.carbon,
  onInverseSurface: Hue.white,
  inversePrimary: Hue.white,
  surfaceTint: Colors.transparent,
  shadow: Colors.transparent,
);

/// The theme in the language with this code.
ThemeData themeFor(String code) =>
    _themes[_leastOf(code)] ??= _theme(_textOf(_leastOf(code)));

final appTheme = themeFor('en');

final _themes = <double, ThemeData>{};

/// How high a line is at least, in sizes of its letters.
double _leastOf(String code) => switch (code) {
  'en' => 0,
  // The hanging letters of Urdu need the most room.
  'ur' || 'ks' => 1.9,
  _ => 1.4,
};

ThemeData _theme(TextTheme text) => ThemeData(
  colorScheme: _scheme,
  fontFamily: 'SpaceGrotesk',
  textTheme: text,
  scaffoldBackgroundColor: Hue.paper,
  splashFactory: NoSplash.splashFactory,
  splashColor: Colors.transparent,
  highlightColor: const Color(0x0D000000),
  appBarTheme: AppBarTheme(
    backgroundColor: Hue.paper,
    foregroundColor: Hue.obsidian,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: true,
    toolbarHeight: 70,
    titleTextStyle: text.titleMedium,
    systemOverlayStyle: systemBars,
  ),
  cardTheme: const CardThemeData(
    elevation: 0,
    margin: EdgeInsets.zero,
    color: Hue.white,
    shape: RoundedRectangleBorder(borderRadius: Radii.card, side: hairline),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: _pill(Hue.carbon, Hue.white, text),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: _pill(Colors.transparent, Hue.obsidian, text, side: hairline),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: Gap.x18),
      ),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: Radii.button),
      ),
      textStyle: WidgetStatePropertyAll(text.labelLarge),
      foregroundColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.disabled) ? Hue.ash : Hue.obsidian,
      ),
      iconColor: const WidgetStatePropertyAll(Hue.obsidian),
      overlayColor: const WidgetStatePropertyAll(Color(0x0F000000)),
    ),
  ),
  iconTheme: const IconThemeData(color: Hue.obsidian, size: 24),
  inputDecorationTheme: InputDecorationThemeData(
    filled: true,
    fillColor: Hue.plaster,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: Gap.x26,
      vertical: Gap.x9,
    ),
    border: const _FieldBorder(),
    enabledBorder: const _FieldBorder(),
    disabledBorder: const _FieldBorder(),
    focusedBorder: const _FieldBorder(
      borderSide: BorderSide(color: Hue.carbon, width: 1.5),
    ),
    errorBorder: const _FieldBorder(borderSide: hairline),
    focusedErrorBorder: const _FieldBorder(
      borderSide: BorderSide(color: Hue.carbon, width: 1.5),
    ),
    hintStyle: text.bodyLarge?.copyWith(
      color: Hue.ash,
      height: max(1.25, text.titleMedium!.height!),
    ),
    labelStyle: text.bodyLarge?.copyWith(
      color: Hue.ash,
      height: max(1.25, text.titleMedium!.height!),
    ),
    // Flutter draws the raised label at three quarters of its size. This
    // makes it as large as other small text.
    floatingLabelStyle: text.bodySmall?.copyWith(fontSize: 13 / 0.75),
    helperStyle: text.bodySmall,
    helperMaxLines: 6,
    errorStyle: text.bodySmall?.copyWith(color: Hue.obsidian),
    errorMaxLines: 6,
    suffixStyle: text.bodyLarge?.copyWith(
      color: Hue.ash,
      height: max(1.25, text.titleMedium!.height!),
    ),
    prefixIconColor: Hue.obsidian,
    suffixIconColor: Hue.obsidian,
  ),
  chipTheme: ChipThemeData(
    shape: const RoundedRectangleBorder(borderRadius: Radii.button),
    side: hairline,
    showCheckmark: false,
    elevation: 0,
    pressElevation: 0,
    padding: const EdgeInsets.symmetric(horizontal: Gap.x7, vertical: Gap.x9),
    labelStyle: text.labelMedium?.copyWith(
      color: WidgetStateColor.resolveWith(
        (s) => s.contains(WidgetState.selected) ? Hue.white : Hue.obsidian,
      ),
    ),
    iconTheme: const IconThemeData(color: Hue.obsidian, size: 18),
    color: WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.selected) ? Hue.carbon : Hue.white,
    ),
  ),
  switchTheme: SwitchThemeData(
    trackOutlineColor: const WidgetStatePropertyAll(Hue.carbon),
    trackOutlineWidth: const WidgetStatePropertyAll(1),
    thumbIcon: const WidgetStatePropertyAll(Icon(null)),
    thumbColor: WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.selected) ? Hue.white : Hue.carbon,
    ),
    trackColor: WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.selected) ? Hue.carbon : Hue.white,
    ),
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: const RoundedRectangleBorder(borderRadius: Radii.nav),
    side: hairline,
    fillColor: WidgetStateProperty.resolveWith(
      (s) => s.contains(WidgetState.selected) ? Hue.carbon : Hue.white,
    ),
    checkColor: const WidgetStatePropertyAll(Hue.white),
  ),
  listTileTheme: ListTileThemeData(
    contentPadding: const EdgeInsets.symmetric(horizontal: Gap.x18),
    minTileHeight: 60,
    titleTextStyle: text.labelLarge,
    subtitleTextStyle: text.bodySmall,
    iconColor: Hue.obsidian,
  ),
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: Hue.paper,
    modalBackgroundColor: Hue.paper,
    modalBarrierColor: Color(0x800F0F0F),
    elevation: 0,
    dragHandleColor: Hue.carbon,
    dragHandleSize: Size(44, 4),
    shape: _SheetBorder(),
    constraints: BoxConstraints(maxWidth: 600),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: Hue.paper,
    elevation: 0,
    barrierColor: const Color(0x800F0F0F),
    shape: const RoundedRectangleBorder(
      borderRadius: Radii.input,
      side: hairline,
    ),
    titleTextStyle: text.headlineSmall,
    contentTextStyle: text.bodyMedium,
    insetPadding: const EdgeInsets.all(Gap.x18),
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: Hue.white,
    elevation: 0,
    shape: const RoundedRectangleBorder(
      borderRadius: Radii.card,
      side: hairline,
    ),
    textStyle: text.labelLarge,
    menuPadding: const EdgeInsets.symmetric(vertical: Gap.x9),
  ),
  snackBarTheme: SnackBarThemeData(
    behavior: SnackBarBehavior.floating,
    elevation: 0,
    backgroundColor: Hue.carbon,
    contentTextStyle: text.bodyMedium?.copyWith(color: Hue.white),
    shape: const RoundedRectangleBorder(borderRadius: Radii.button),
    insetPadding: const EdgeInsets.fromLTRB(Gap.x18, 0, Gap.x18, Gap.x13),
  ),
  tooltipTheme: TooltipThemeData(
    decoration: const BoxDecoration(color: Hue.carbon, borderRadius: Radii.tag),
    textStyle: text.bodySmall?.copyWith(color: Hue.white),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: Hue.carbon,
    linearTrackColor: Hue.white,
    borderRadius: Radii.button,
  ),
  dividerTheme: const DividerThemeData(
    color: Hue.carbon,
    thickness: 1,
    space: 1,
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: Hue.carbon,
    selectionColor: Hue.yellow,
    selectionHandleColor: Hue.carbon,
  ),
);

/// Clear system bars with dark icons.
const systemBars = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarBrightness: Brightness.light,
  statusBarIconBrightness: Brightness.dark,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.dark,
  systemNavigationBarContrastEnforced: false,
);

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
  TextTheme get text => Theme.of(this).textTheme;

  /// True when text is so large that things side by side need to stack.
  bool get largeText => MediaQuery.textScalerOf(this).scale(1) > 1.25;

  /// Whether a sign fits beside words that have only part of a row, such as the
  /// name of a food. On a phone 320px wide and with large text they need the room.
  bool get wide => !largeText && MediaQuery.sizeOf(this).width >= 350;
}
