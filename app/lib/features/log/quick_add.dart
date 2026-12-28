import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/foods.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../pictures/food_sign.dart';
import 'log_actions.dart';

/// Lets the Log button be held. The ways to log rise above it, and above them
/// what is usually eaten now. The finger slides to one and lets go, all in one
/// movement. Letting go without sliding leaves them open for a tap.
class QuickAdd extends ConsumerStatefulWidget {
  const QuickAdd({required this.onTap, required this.child, super.key});

  /// What a short tap does.
  final VoidCallback onTap;

  /// The button.
  final Widget child;

  /// Shorter than a usual long press, because there is nothing to read first.
  static const hold = Duration(milliseconds: 250);

  @override
  ConsumerState<QuickAdd> createState() => _QuickAddState();
}

/// One line above the button.
typedef _Choice = ({Widget sign, String name, String? note, VoidCallback run});

class _QuickAddState extends ConsumerState<QuickAdd>
    with SingleTickerProviderStateMixin {
  final _portal = OverlayPortalController();
  late final AnimationController _c;

  /// Under the finger.
  final _at = ValueNotifier<int?>(null);

  var _choices = <_Choice>[];
  var _title = '';
  var _button = Rect.zero;
  var _step = _full;
  var _room = 0;

  /// The finger was on a choice already.
  bool _slid = false;

  static const _full = Gap.x55 + Gap.x9;

  /// Between the ways and the foods.
  static const _between = Gap.x13;
  static const _head = Gap.x35;
  static final _ways = LogWay.values.length;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: Motion.move);
  }

  @override
  void dispose() {
    _c.dispose();
    _at.dispose();
    super.dispose();
  }

  /// The middle of a line, counted from the button upwards.
  double _middle(int i) =>
      _button.top - Gap.x18 - _step * (i + 0.5) - (i < _ways ? 0 : _between);

  double get _top => _middle(_choices.length - 1) - _step / 2;

  void _open() {
    if (_portal.isShowing) return;
    final box = context.findRenderObject()! as RenderBox;
    _button = box.localToGlobal(Offset.zero) & box.size;
    final view = View.of(context);
    final free =
        _button.top -
        view.viewPadding.top / view.devicePixelRatio -
        Gap.x18 -
        _head;
    _step = math.min(_full, free / _ways);
    if (_step < 48) return widget.onTap();
    _room = ((free - _ways * _step - _between) / _step).floor().clamp(0, 2);

    final l = context.l, slot = MealSlot.at(ref.read(clockProvider)());
    final day = logDay(context, ref);
    final where = l.addTo(l.slot(slot).toLowerCase());
    _title = l.day(day) == l.today ? where : '$where, ${l.dayInText(day)}';
    _choices = [
      for (final (way, icon, name, color) in logWays(l))
        (
          sign: _Round(color: color, child: Icon(icon, size: 26)),
          name: name,
          note: null,
          run: () => logWay(context, ref, slot, way),
        ),
    ];
    _slid = false;
    _at.value = null;
    Feel.lift();
    _portal.show();
    _c
      ..duration = Motion.of(context, Motion.move)
      ..forward(from: 0);
    if (_room > 0) _addFoods(slot, day).ignore();
  }

  /// They come above the ways, which keep their places under the finger.
  Future<void> _addFoods(MealSlot slot, DateTime day) async {
    final ways = _choices;
    final foods = await ref.read(foodsProvider).usual(slot, day, limit: _room);
    if (!mounted || !_portal.isShowing || !identical(ways, _choices)) return;
    setState(() {
      _choices = [
        ...ways,
        for (final r in foods)
          (
            sign: _FoodRound(r),
            name: context.l.food(r.food),
            note: context.l.portion(
              context.units,
              r.portion.quantity,
              r.portion.unit,
              r.portion.grams,
            ),
            run: () => logAgain(context, ref, slot, r),
          ),
      ];
    });
  }

  /// The line at the height of the finger. How far it is to the side does not
  /// matter, because a thumb moves in a curve.
  int? _under(Offset finger) {
    if (finger.dy > _button.top - Gap.x9 || finger.dy < _top - Gap.x35) {
      return null;
    }
    var best = 0;
    for (var i = 1; i < _choices.length; i++) {
      if ((finger.dy - _middle(i)).abs() < (finger.dy - _middle(best)).abs()) {
        best = i;
      }
    }
    return best;
  }

  void _move(Offset finger) {
    if (!_portal.isShowing) return;
    final i = _under(finger);
    if (i == _at.value) return;
    _at.value = i;
    if (i == null) return;
    _slid = true;
    // Up is higher than down.
    Feel.level(i / (_choices.length - 1));
  }

  void _letGo() {
    if (!_portal.isShowing) return;
    if (_at.value case final i?) return _choose(i);
    if (_slid) _close();
  }

  void _choose(int i) {
    final run = _choices[i].run;
    _hide();
    Feel.press();
    if (ref.read(settingsProvider).logTip >= 0) {
      ref
          .read(settingsProvider.notifier)
          .change((s) => s.copyWith(logTip: -1))
          .ignore();
    }
    run();
  }

  Future<void> _close() async {
    _at.value = null;
    try {
      await _c.reverse().orCancel;
    } on TickerCanceled {
      return;
    }
    if (mounted) _hide();
  }

  void _hide() {
    _c.stop();
    _at.value = null;
    if (_portal.isShowing) _portal.hide();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l.logMeal,
    button: true,
    excludeSemantics: true,
    onTap: widget.onTap,
    onLongPress: _open,
    customSemanticsActions: {
      for (final (way, _, name, _) in logWays(context.l))
        CustomSemanticsAction(label: name): () =>
            logWay(context, ref, MealSlot.at(ref.read(clockProvider)()), way),
    },
    child: RawGestureDetector(
      excludeFromSemantics: true,
      gestures: {
        LongPressGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
              () => LongPressGestureRecognizer(duration: QuickAdd.hold),
              (g) => g
                ..onLongPressStart = ((_) => _open())
                ..onLongPressMoveUpdate = ((d) => _move(d.globalPosition))
                ..onLongPressEnd = ((_) => _letGo()),
            ),
        // Someone who knows the way does not wait.
        VerticalDragGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<VerticalDragGestureRecognizer>(
              VerticalDragGestureRecognizer.new,
              (g) => g
                ..onUpdate = ((d) {
                  if (!_portal.isShowing && d.delta.dy < 0) _open();
                  _move(d.globalPosition);
                })
                ..onEnd = ((_) => _letGo())
                ..onCancel = _letGo,
            ),
      },
      child: OverlayPortal(
        controller: _portal,
        overlayLocation: OverlayChildLocation.rootOverlay,
        overlayChildBuilder: _menu,
        child: widget.child,
      ),
    ),
  );

  Widget _menu(BuildContext context) {
    final page = MediaQuery.sizeOf(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final end = rtl ? _button.left : page.width - _button.right;
    return BackButtonListener(
      onBackButtonPressed: () async {
        _close().ignore();
        return true;
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: Semantics(
              label: MaterialLocalizations.of(context).closeButtonLabel,
              button: true,
              onTap: _close,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: _close,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: _button.top - Gap.x9,
            child: IgnorePointer(
              child: FadeTransition(
                opacity: _c,
                child: ColoredBox(color: Hue.paper.withValues(alpha: 0.94)),
              ),
            ),
          ),
          PositionedDirectional(
            start: Gap.page,
            end: end,
            top: _top - _head,
            height: _head,
            child: FadeTransition(
              opacity: _c,
              child: Align(
                alignment: AlignmentDirectional.topEnd,
                child: Text(
                  _title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleMedium,
                ),
              ),
            ),
          ),
          for (final (i, c) in _choices.indexed)
            PositionedDirectional(
              key: ValueKey(i),
              start: Gap.page,
              end: end,
              top: _middle(i) - _step / 2,
              height: _step,
              child: _rise(
                i,
                ValueListenableBuilder(
                  valueListenable: _at,
                  builder: (_, at, _) =>
                      _Line(c, on: at == i, onTap: () => _choose(i)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Comes from the button, the nearest first.
  Widget _rise(int i, Widget child) {
    final a = CurveTween(
      curve: Interval(i * 0.06, 0.65 + i * 0.06, curve: Motion.curve),
    ).animate(_c);
    return FadeTransition(
      opacity: a,
      child: AnimatedBuilder(
        animation: a,
        builder: (_, child) => Transform.translate(
          offset: Offset(0, (1 - a.value) * _step * 0.7),
          child: child,
        ),
        child: child,
      ),
    );
  }
}

/// The name of a choice and its sign at the side of the thumb.
class _Line extends StatelessWidget {
  const _Line(this.choice, {required this.on, required this.onTap});

  final _Choice choice;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final quick = Motion.of(context, Motion.press);
    final ink = on ? Hue.white : Hue.obsidian;
    return Semantics(
      button: true,
      label: [choice.name, ?choice.note].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: Gap.x9,
            children: [
              Flexible(
                child: AnimatedContainer(
                  duration: quick,
                  padding: const EdgeInsets.symmetric(
                    horizontal: Gap.x13,
                    vertical: Gap.x4,
                  ),
                  decoration: BoxDecoration(
                    color: on ? Hue.carbon : Hue.white,
                    borderRadius: Radii.tag,
                    border: const Border.fromBorderSide(hairline),
                  ),
                  // The lines keep their distance, so tall letters and large
                  // text become a little smaller where they do not fit.
                  child: LayoutBuilder(
                    builder: (_, room) => FittedBox(
                      fit: BoxFit.scaleDown,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: room.maxWidth),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              choice.name,
                              maxLines: choice.note == null ? 2 : 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.end,
                              style: context.text.titleMedium?.copyWith(
                                color: ink,
                              ),
                            ),
                            if (choice.note case final note?)
                              Text(
                                note,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.text.bodySmall?.copyWith(
                                  color: on ? Hue.white : null,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedScale(
                scale: on ? 1.12 : 1,
                duration: quick,
                child: choice.sign,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Round extends StatelessWidget {
  const _Round({required this.color, required this.child});

  final Color color;
  final Widget child;

  static const size = Gap.x53;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      border: const Border.fromBorderSide(hairline),
    ),
    child: child,
  );
}

class _FoodRound extends StatelessWidget {
  const _FoodRound(this.recent);

  final RecentFood recent;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: _Round.size,
    child: Center(
      child: FoodSign(id: recent.food.id, name: recent.food.name),
    ),
  );
}
