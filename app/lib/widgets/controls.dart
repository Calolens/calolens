import 'dart:async';
import 'dart:math' as math;

import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'surfaces.dart';
import 'whole_words.dart';
import 'fold.dart';
import 'pill_label.dart';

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
    this.bare = false,
  });

  final IconData icon;

  /// Read by screen readers and shown on a long press.
  final String label;
  final VoidCallback? onTap;
  final bool filled;
  final double size;
  final Color? color;

  /// Only the icon, for a quiet action in a row or a title bar.
  final bool bare;

  /// The touch area, and what it adds on each side of a circle of 44. Take the
  /// inset off the margin where the circle itself stands on it.
  static const area = 48.0;
  static const inset = 2.0;

  @override
  Widget build(BuildContext context) {
    final off = onTap == null;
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
          minSize: math.max(area, size),
          child: AnimatedContainer(
            duration: Motion.of(context, Motion.quick),
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled ? (off ? Hue.plaster : Hue.carbon) : color,
              border: filled || bare
                  ? null
                  : Border.all(color: off ? Hue.slate : Hue.carbon),
            ),
            child: Icon(
              icon,
              size: size * 0.5,
              color: off
                  ? Hue.slate
                  : filled
                  ? Hue.white
                  : Hue.obsidian,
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
                  ? Border.all(color: Hue.carbon, width: 2, strokeAlign: 4)
                  : null,
            ),
            child: widget.child,
          ),
        ),
      ),
    ),
  );
}

/// Two to five choices in one bone pill. The black thumb slides to the chosen
/// one. Four stand two by two when their names need the room, and a name takes
/// a second line before it gets much smaller than other text.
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

  static const _height = 52.0;

  /// How many stand side by side, their text, and the height of a line of them.
  (int, TextStyle, double) _plan(BuildContext context, double width) {
    final style = context.text.labelMedium!, n = options.length;
    final labels = [for (final o in options) o.$2];
    final full = MediaQuery.textScalerOf(context).scale(style.fontSize!);
    // A name may shrink a little to stay on its line, never below 13.
    final least = math.max(13, full * 0.85);
    double room(int across, [double edge = Gap.x18]) => width / across - edge;

    for (final across in [n, if (n == 4) 2]) {
      final fit = sharedFit(context, labels, style, room(across));
      if (full * fit >= least) {
        return (across, style.apply(fontSizeFactor: fit), _height);
      }
    }
    // A name is never broken inside a word: then they stand below each other.
    final breaks =
        full *
        sharedFit(context, labels.expand(words), style, room(n, Gap.x26));
    if (n == 3 && breaks < math.min(13, full)) {
      final fit = sharedFit(context, labels, style, room(1, Gap.x26));
      final one = style.apply(fontSizeFactor: math.max(least / full, fit));
      final text = [
        for (final t in labels)
          textSize(context, t, one, width: room(1, Gap.x26)).height,
      ].reduce(math.max);
      return (1, one, math.max(_height, text + 2 * Gap.x13));
    }
    // More room at the round ends for two lines.
    final across = n == 4 ? 2 : n, lines = room(across, Gap.x26);
    final small = style.apply(
      fontSizeFactor: math.max(
        math.min(1, 13 / full),
        sharedFit(context, labels.expand(words), style, lines),
      ),
    );
    final text = [
      for (final t in labels) textSize(context, t, small, width: lines).height,
    ].reduce(math.max);
    return (across, small, math.max(_height, text + 2 * Gap.x13));
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final (across, style, height) = _plan(context, box.maxWidth);
      final down = options.length ~/ across;
      final at = options.indexWhere((o) => o.$1 == value);
      double place(int i, int of) => of == 1 ? 0 : -1 + 2 * i / (of - 1);
      return Container(
        height: height * down,
        decoration: BoxDecoration(
          color: Hue.bone,
          // In two rows the corners still follow the thumb.
          borderRadius: BorderRadius.circular(
            math.min(Radii.button.topLeft.x, height / 2),
          ),
        ),
        child: Stack(
          children: [
            if (at >= 0)
              AnimatedAlign(
                duration: Motion.of(context, Motion.quick),
                curve: Motion.curve,
                alignment: AlignmentDirectional(
                  place(at % across, across),
                  place(at ~/ across, down),
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / across,
                  heightFactor: 1 / down,
                  child: const Padding(
                    padding: EdgeInsets.all(Gap.x4),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Hue.carbon,
                        borderRadius: Radii.button,
                      ),
                    ),
                  ),
                ),
              ),
            Column(
              children: [
                for (var i = 0; i < options.length; i += across)
                  SizedBox(
                    height: height,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (v, label) in options.skip(i).take(across))
                          Expanded(child: _choice(context, v, label, style)),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      );
    },
  );

  Widget _choice(BuildContext context, T v, String label, TextStyle style) =>
      Semantics(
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.x9),
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: Motion.of(context, Motion.quick),
                textAlign: TextAlign.center,
                style: style.copyWith(
                  color: v == value ? Hue.white : Hue.obsidian,
                ),
                child: ExcludeSemantics(
                  excluding: describe != null,
                  child: Text(label),
                ),
              ),
            ),
          ),
        ),
      );
}

/// The next amount in a stepper: 10 g at a time, or half a katori. Below 10 g
/// it is 1 g, for oil and spices. An amount that is already the smallest stays.
double stepAmount(double q, PortionUnit unit, {required bool up}) {
  double next(double step) => (q / step + 0.001).floor() * step + step;
  double last(double step) => (q / step - 0.001).ceil() * step - step;
  if (unit.isWeight) {
    if (up) return next(q < 9.99 ? 1 : 10);
    return q <= 10 ? math.min(q, math.max(1, last(1))) : last(10);
  }
  if (up) return q < 0.24 ? 0.25 : next(0.5);
  return q <= 0.5 ? math.min(q, 0.25) : last(0.5);
}

/// The same for ounces: half a one at a time, and a tenth below one.
double stepOunces(double q, {required bool up}) {
  double next(double step) => (q / step + 0.001).floor() * step + step;
  double last(double step) => (q / step - 0.001).ceil() * step - step;
  return up ? next(q < 0.99 ? 0.1 : 0.5) : last(q <= 1.01 ? 0.1 : 0.5);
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
      Feel.step(up: up);
      return true;
    }

    return Container(
      decoration: const BoxDecoration(
        color: Hue.plaster,
        borderRadius: Radii.input,
      ),
      padding: const EdgeInsets.all(Gap.x4),
      child: Row(
        children: [
          HoldButton(
            icon: AppIcons.remove,
            label: l.lessOf(of),
            enabled: stepAmount(quantity, unit, up: false) != quantity,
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
          HoldButton(
            icon: AppIcons.add,
            label: l.moreOf(of),
            enabled: stepAmount(quantity, unit, up: true) != quantity,
            onStep: () => step(true),
          ),
        ],
      ),
    );
  }
}

/// One step for a tap. Holding it keeps counting.
class HoldButton extends StatefulWidget {
  const HoldButton({
    required this.icon,
    required this.label,
    required this.onStep,
    super.key,
    this.size = 40,
    this.enabled = true,
  });

  final IconData icon;

  /// Read by screen readers.
  final String label;

  /// False at the last step. The button is pale then, and off for screen
  /// readers.
  final bool enabled;

  /// Does one step. Returns false when there is no next one.
  final bool Function() onStep;
  final double size;

  @override
  State<HoldButton> createState() => _HoldButtonState();
}

class _HoldButtonState extends State<HoldButton> {
  Timer? _timer;

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  void _step() {
    if (widget.onStep()) return;
    _stop();
    Feel.end();
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPressStart: !widget.enabled
        ? null
        : (_) => _timer = Timer.periodic(
            const Duration(milliseconds: 110),
            (_) => _step(),
          ),
    onLongPressEnd: (_) => _stop(),
    onLongPressCancel: _stop,
    excludeFromSemantics: true,
    child: Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.label,
      child: _Tap(
        onTap: widget.enabled ? _step : null,
        minSize: math.max(CircleButton.area, widget.size),
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Hue.white,
            border: Border.fromBorderSide(
              widget.enabled ? hairline : hairline.copyWith(color: Hue.slate),
            ),
          ),
          child: Icon(
            widget.icon,
            size: 22,
            color: widget.enabled ? null : Hue.slate,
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
        padding: const EdgeInsets.only(bottom: Gap.x26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.x26),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: WholeWords(title, style: sheet.text.headlineSmall),
                    ),
                  ),
                  ?action,
                ],
              ),
            ),
            const SizedBox(height: Gap.x18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.x26),
              child: Builder(builder: builder),
            ),
          ],
        ),
      ),
    ),
  ),
);

/// The round mark on a food row: a plus that turns into a check.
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
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: _Tap(
      onTap: onTap,
      minSize: CircleButton.area,
      child: PlusMark(on ? Mark.check : Mark.plus),
    ),
  );
}

/// The one green button of a screen: it logs or saves a meal, or starts the
/// app. Every other button is black or outlined.
class ActionPill extends StatelessWidget {
  const ActionPill({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool busy;

  @override
  Widget build(BuildContext context) => MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.3,
    child: FilledButton(
      style: limePill(context),
      onPressed: busy ? null : onPressed,
      child: PillLabel(icon, label, busy: busy),
    ),
  );
}

double _rowPadding({required bool roomy}) => roomy ? Gap.x26 : Gap.x18;

/// A bone row that opens something: an icon, a title, a short note.
class RowTile extends StatelessWidget {
  const RowTile({
    required this.title,
    super.key,
    this.icon,
    this.leading,
    this.above,
    this.note,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.color = Hue.bone,
    this.isButton = true,
    this.roomy = false,
    this.label,
  });

  final String title;
  final IconData? icon;

  /// A small picture in place of the icon.
  final Widget? leading;

  /// The same over the title, for one that is needed and has no room beside
  /// it.
  final Widget? above;
  final String? note;

  /// What a screen reader says when the title alone does not tell what a tap
  /// does.
  final String? label;

  /// What stands at the end. A row that opens a page shows an arrow by itself.
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color color;

  /// False for a row around a switch, which screen readers call a switch.
  final bool isButton;

  /// For a row that stands alone, not in a list.
  final bool roomy;

  @override
  Widget build(BuildContext context) => onTap != null && isButton
      ? Semantics(
          button: true,
          label: label,
          excludeSemantics: label != null,
          onTap: label == null ? null : onTap,
          child: _row(context),
        )
      : _row(context);

  Widget _row(BuildContext context) => Pressable(
    borderRadius: Radii.card,
    color: color,
    scale: 0.985,
    onTap: onTap,
    onLongPress: onLongPress,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 66),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Gap.x18,
          vertical: _rowPadding(roomy: roomy),
        ),
        child: Row(
          spacing: Gap.x13,
          children: [
            if (leading != null) leading! else if (icon != null) Icon(icon),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Gap.x4,
                children: [
                  ?above,
                  Text(title, style: context.text.titleMedium),
                  if (note != null)
                    Text(
                      note!,
                      style: color == Hue.bone || color == Hue.white
                          ? context.text.bodySmall
                          : context.text.bodySmall!.copyWith(
                              color: Hue.obsidian,
                            ),
                    ),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              const Icon(AppIcons.chevronRight, size: 18),
          ],
        ),
      ),
    ),
  );
}

/// A bone row that opens in place. [open] and [onToggle] belong to the screen,
/// so that it can remember them.
class AccordionRow extends StatefulWidget {
  const AccordionRow({
    required this.title,
    required this.open,
    required this.onToggle,
    required this.child,
    super.key,
    this.icon,
    this.leading,
    this.note,
    this.value,
    this.trailing,
    this.roomy = false,
  });

  final String title;
  final bool open;
  final VoidCallback onToggle;

  /// Shown while the row is open.
  final Widget child;
  final IconData? icon;

  /// A small picture in place of the icon.
  final Widget? leading;

  /// A short line under the title, shown while the row is closed.
  final String? note;

  /// A number at the end, before the mark.
  final Widget? value;

  /// In place of the plus that opens the row.
  final Widget? trailing;

  /// For a row that stands alone, not in a list.
  final bool roomy;

  @override
  State<AccordionRow> createState() => _AccordionRowState();
}

class _AccordionRowState extends State<AccordionRow> {
  VoidCallback? _stopFollowing;

  /// Moves the page up with a row that opens below its edge, but never so far
  /// that the title leaves the page. A finger on the page ends it.
  void _follow(double height, Animation<double> progress) {
    _stopFollowing?.call();
    final scroll = Scrollable.maybeOf(context, axis: Axis.vertical);
    final row = context.findRenderObject() as RenderBox?;
    final page = scroll?.context.findRenderObject() as RenderBox?;
    if (scroll == null || row == null || page == null) return;
    final top = row.localToGlobal(Offset.zero, ancestor: page).dy;
    final under = top + row.size.height + height + Gap.x18 - page.size.height;
    final by = math.min(under, top - Gap.x18);
    if (by <= 0) return;
    final position = scroll.position, start = position.pixels;
    var last = start;
    void move() {
      if (!mounted || !position.hasPixels) return;
      if ((position.pixels - last).abs() > 1) {
        _stopFollowing?.call();
        return;
      }
      last = math.min(start + by * progress.value, position.maxScrollExtent);
      if (last > position.pixels) position.jumpTo(last);
      last = position.pixels;
    }

    // The page has its new length only after the frame.
    void after() => WidgetsBinding.instance.addPostFrameCallback((_) => move());
    progress.addListener(after);
    _stopFollowing = () {
      progress.removeListener(after);
      _stopFollowing = null;
    };
    if (progress.value == 1) move();
  }

  @override
  void didUpdateWidget(AccordionRow old) {
    super.didUpdateWidget(old);
    if (!widget.open) _stopFollowing?.call();
  }

  @override
  void dispose() {
    _stopFollowing?.call();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget, open = w.open, note = w.note;
    return Material(
      color: Hue.bone,
      borderRadius: Radii.card,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: open,
            child: InkWell(
              onTap: () {
                Feel.select();
                w.onToggle();
              },
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 66),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Gap.x18,
                    vertical: _rowPadding(roomy: w.roomy),
                  ),
                  child: Row(
                    spacing: Gap.x13,
                    children: [
                      if (w.leading != null)
                        w.leading!
                      else if (w.icon != null)
                        Icon(w.icon),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            WholeWords(
                              w.title,
                              style: context.text.titleMedium,
                            ),
                            if (note != null)
                              Fold(
                                child: open
                                    ? null
                                    : Padding(
                                        padding: const EdgeInsets.only(
                                          top: Gap.x4,
                                        ),
                                        child: Text(
                                          note,
                                          maxLines: context.largeText
                                              ? 4
                                              : (w.roomy ? 2 : 1),
                                          overflow: TextOverflow.ellipsis,
                                          style: context.text.bodySmall,
                                        ),
                                      ),
                              ),
                            if (context.largeText)
                              if (w.value case final value?)
                                Padding(
                                  padding: const EdgeInsets.only(top: Gap.x4),
                                  child: value,
                                ),
                          ],
                        ),
                      ),
                      if (!context.largeText) ?w.value,
                      w.trailing ?? PlusMark(open ? Mark.minus : Mark.plus),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Fold(
            onOpen: _follow,
            child: open
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Gap.x18,
                      0,
                      Gap.x18,
                      Gap.x18,
                    ),
                    child: w.child,
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

/// A row that switches something on or off. A tap anywhere on it counts.
class SwitchRow extends StatelessWidget {
  const SwitchRow({
    required this.title,
    required this.value,
    required this.onChanged,
    super.key,
    this.icon,
    this.note,
  });

  final IconData? icon;
  final String title;
  final String? note;
  final bool value;

  /// Null while there is nothing to switch.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final change = onChanged;
    void flip() {
      Feel.select();
      change!(!value);
    }

    return MergeSemantics(
      child: RowTile(
        icon: icon,
        title: title,
        note: note,
        onTap: change == null ? null : flip,
        isButton: false,
        trailing: Switch(
          value: value,
          onChanged: change == null ? null : (_) => flip(),
        ),
      ),
    );
  }
}
