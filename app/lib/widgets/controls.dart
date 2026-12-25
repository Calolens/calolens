import 'dart:async';
import 'dart:math' as math;

import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'surfaces.dart';

/// A round icon button. The touch area is always 48 wide and high.
class CircleButton extends StatelessWidget {
  const CircleButton({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
    this.filled = false,
    this.size = 44,
    this.color,
  });

  final IconData icon;

  /// Read by screen readers and shown on a long press.
  final String label;
  final VoidCallback? onTap;
  final bool filled;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final off = onTap == null, c = context.colors;
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Semantics(
        // Its own stop for screen readers, not part of the card around it.
        container: true,
        button: true,
        enabled: !off,
        label: label,
        child: _Tap(
          onTap: onTap,
          minSize: math.max(48, size),
          child: AnimatedContainer(
            duration: Motion.of(context, Motion.quick),
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled
                  ? (off ? context.palette.track : c.primary)
                  : color ?? context.palette.control,
            ),
            child: Icon(
              icon,
              size: size * 0.5,
              color: off
                  ? c.onSurfaceVariant.withValues(alpha: 0.6)
                  : filled
                  ? c.onPrimary
                  : c.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

/// A touch area that may be larger than what it draws.
class _Tap extends StatefulWidget {
  const _Tap({required this.onTap, required this.minSize, required this.child});

  final VoidCallback? onTap;
  final double minSize;
  final Widget child;

  @override
  State<_Tap> createState() => _TapState();
}

class _TapState extends State<_Tap> {
  bool _down = false, _focus = false;

  @override
  Widget build(BuildContext context) => InkResponse(
    onTap: widget.onTap,
    onHighlightChanged: (v) => setState(() => _down = v),
    onFocusChange: (v) => setState(() => _focus = v),
    highlightColor: Colors.transparent,
    focusColor: Colors.transparent,
    hoverColor: Colors.transparent,
    child: SizedBox.square(
      dimension: widget.minSize,
      child: Center(
        child: PressScale(
          pressed: _down,
          scale: 0.9,
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: _focus
                  ? Border.all(color: context.palette.energy, width: 3)
                  : null,
            ),
            child: widget.child,
          ),
        ),
      ),
    ),
  );
}

/// Two to five choices in one pill. The dark thumb slides to the chosen one.
class Segments<T> extends StatelessWidget {
  const Segments({
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.confirms = false,
    this.describe,
  });

  final List<(T, String)> options;
  final T value;
  final void Function(T) onChanged;

  /// Tapping the chosen one counts too: "yes, that is right".
  final bool confirms;

  /// What a screen reader says for a short label such as "1½".
  final String Function(T)? describe;

  @override
  Widget build(BuildContext context) {
    final at = options.indexWhere((o) => o.$1 == value);
    final n = options.length, c = context.colors;
    return Container(
      height: 48,
      decoration: ShapeDecoration(
        color: context.palette.control,
        shape: const StadiumBorder(),
      ),
      child: Stack(
        children: [
          if (at >= 0)
            AnimatedAlign(
              duration: Motion.of(context, Motion.quick),
              curve: Motion.curve,
              alignment: Alignment(n == 1 ? 0 : -1 + 2 * at / (n - 1), 0),
              child: FractionallySizedBox(
                widthFactor: 1 / n,
                heightFactor: 1,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: c.primary,
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
              ),
            ),
          Row(
            children: [
              for (final (v, label) in options)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: v == value,
                    inMutuallyExclusiveGroup: true,
                    label: describe?.call(v),
                    child: InkWell(
                      customBorder: const StadiumBorder(),
                      highlightColor: Colors.transparent,
                      onTap: () {
                        if (v == value && !confirms) return;
                        Feel.select();
                        onChanged(v);
                      },
                      child: SizedBox(
                        height: 48,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: AnimatedDefaultTextStyle(
                                duration: Motion.of(context, Motion.quick),
                                style: context.text.labelMedium!.copyWith(
                                  fontSize: 14,
                                  color: v == value ? c.onPrimary : c.onSurface,
                                ),
                                child: ExcludeSemantics(
                                  excluding: describe != null,
                                  child: Text(label),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The next amount in a stepper: 10 g at a time, or half a katori.
double stepAmount(double q, PortionUnit unit, {required bool up}) {
  if (unit.isWeight) {
    return up
        ? (q / 10 + 0.001).floor() * 10 + 10
        : math.max(10, (q / 10 - 0.001).ceil() * 10 - 10);
  }
  if (up) return q < 0.5 ? 0.5 : (q * 2 + 0.001).floor() / 2 + 0.5;
  return q <= 0.5 ? 0.25 : (q * 2 - 0.001).ceil() / 2 - 0.5;
}

/// Less, the amount, more. Holding a side keeps counting.
class AmountStepper extends StatelessWidget {
  const AmountStepper({
    required this.quantity,
    required this.unit,
    required this.onChanged,
    required this.child,
    super.key,
    this.onTapAmount,
    this.of = '',
  });

  final double quantity;
  final PortionUnit unit;

  /// Gets the new quantity. Return false when it cannot be used.
  final bool Function(double) onChanged;

  /// Shows the amount.
  final Widget child;
  final VoidCallback? onTapAmount;

  /// The food, for screen readers.
  final String of;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    bool step(bool up) {
      final next = stepAmount(quantity, unit, up: up);
      if (next == quantity || !onChanged(next)) return false;
      Feel.select();
      return true;
    }

    return Container(
      decoration: ShapeDecoration(
        color: context.palette.control,
        shape: const StadiumBorder(),
      ),
      child: Row(
        children: [
          _Hold(
            icon: Icons.remove_rounded,
            label: l.lessOf(of),
            onStep: () => step(false),
          ),
          Expanded(
            child: onTapAmount == null
                ? Center(child: child)
                : Semantics(
                    button: true,
                    child: InkWell(
                      onTap: onTapAmount,
                      customBorder: const StadiumBorder(),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 52),
                        child: Center(child: child),
                      ),
                    ),
                  ),
          ),
          _Hold(
            icon: Icons.add_rounded,
            label: l.moreOf(of),
            onStep: () => step(true),
          ),
        ],
      ),
    );
  }
}

class _Hold extends StatefulWidget {
  const _Hold({required this.icon, required this.label, required this.onStep});

  final IconData icon;
  final String label;
  final bool Function() onStep;

  @override
  State<_Hold> createState() => _HoldState();
}

class _HoldState extends State<_Hold> {
  Timer? _timer;

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPressStart: (_) => _timer = Timer.periodic(
      const Duration(milliseconds: 110),
      (_) => widget.onStep() ? null : _stop(),
    ),
    onLongPressEnd: (_) => _stop(),
    onLongPressCancel: _stop,
    excludeFromSemantics: true,
    child: Padding(
      padding: const EdgeInsets.all(2),
      child: Semantics(
        button: true,
        label: widget.label,
        child: _Tap(
          onTap: widget.onStep,
          minSize: 48,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // On the page the stepper has the card colour itself.
              color: context.palette.control == context.palette.card
                  ? context.colors.surface
                  : context.palette.card,
            ),
            child: Icon(widget.icon, size: 22),
          ),
        ),
      ),
    ),
  );
}

/// Opens a sheet from the bottom, with a title.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  Widget? action,
}) => showModalBottomSheet<T>(
  context: context,
  // Above the floating navigation bar.
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (sheet) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(sheet).bottom),
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(title, style: sheet.text.headlineSmall),
                  ),
                ),
                ?action,
              ],
            ),
            const SizedBox(height: 16),
            Builder(builder: builder),
          ],
        ),
      ),
    ),
  ),
);

/// A setting with a few choices. A tap opens them in a sheet.
class ChoiceField<T> extends StatelessWidget {
  const ChoiceField({
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.help,
  });

  final String label;
  final List<(T, String)> options;
  final T value;
  final void Function(T) onChanged;
  final String? help;

  Future<void> _open(BuildContext context) async {
    final picked = await showAppSheet<(T,)>(
      context,
      title: label,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (help != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(help!, style: sheet.text.bodySmall),
            ),
          for (final (v, name) in options)
            Semantics(
              selected: v == value,
              inMutuallyExclusiveGroup: true,
              child: Pressable(
                borderRadius: Radii.field,
                color: v == value ? sheet.palette.card : Colors.transparent,
                onTap: () {
                  Feel.select();
                  Navigator.pop(sheet, (v,));
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(child: Text(name, style: sheet.text.labelLarge)),
                      if (v == value) const Icon(Icons.check_rounded, size: 22),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
    if (picked != null && picked.$1 != value) onChanged(picked.$1);
  }

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: true,
      child: Pressable(
        onTap: () => _open(context),
        color: context.palette.control,
        borderRadius: Radii.field,
        scale: 0.985,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 9.5, 16, 9.5),
          child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(label, style: context.text.bodySmall),
                    Text(
                      options.firstWhere((o) => o.$1 == value).$2,
                      style: context.text.bodyLarge,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.expand_more_rounded,
                color: context.colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// The round mark on a food row: a plus that turns into a tick.
class AddMark extends StatelessWidget {
  const AddMark({
    required this.on,
    required this.label,
    required this.onTap,
    super.key,
  });

  final bool on;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: label,
      child: _Tap(
        onTap: onTap,
        minSize: 48,
        child: AnimatedContainer(
          duration: Motion.of(context, Motion.quick),
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: on ? c.primary : context.palette.control,
          ),
          child: AnimatedSwitcher(
            duration: Motion.of(context, Motion.quick),
            transitionBuilder: (child, a) =>
                ScaleTransition(scale: a, child: child),
            child: Icon(
              on ? Icons.check_rounded : Icons.add_rounded,
              key: ValueKey(on),
              size: 22,
              color: on ? c.onPrimary : c.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
