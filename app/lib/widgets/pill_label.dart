import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// The sign and the words of a button. When both do not fit on one line the
/// words stand alone, so that a sign is never left behind at the edge.
class PillLabel extends StatelessWidget {
  const PillLabel(this.icon, this.text, {super.key, this.busy = false});

  final IconData? icon;
  final String text;

  /// Something turns in the place of the sign, and always stays.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final words = Text(text, textAlign: TextAlign.center);
    if (!busy && icon == null) return words;
    return _SignAndWords(
      keepsSign: busy,
      children: [
        if (busy)
          const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else
          Icon(icon),
        words,
      ],
    );
  }
}

class _SignAndWords extends MultiChildRenderObjectWidget {
  const _SignAndWords({required this.keepsSign, required super.children});

  final bool keepsSign;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSignAndWords(keepsSign);

  @override
  void updateRenderObject(BuildContext context, _RenderSignAndWords box) =>
      box.keepsSign = keepsSign;
}

class _Place extends ContainerBoxParentData<RenderBox> {}

class _RenderSignAndWords extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _Place>,
        RenderBoxContainerDefaultsMixin<RenderBox, _Place> {
  _RenderSignAndWords(this._keepsSign);

  static const _gap = Gap.x9;

  bool _keepsSign;
  set keepsSign(bool v) {
    if (v == _keepsSign) return;
    _keepsSign = v;
    markNeedsLayout();
  }

  var _shows = true;

  RenderBox get _sign => firstChild!;
  RenderBox get _words => lastChild!;

  /// The width the sign takes away from the words, 0 when it is left out.
  double _taken(double width) {
    final sign = _sign.getMaxIntrinsicWidth(double.infinity) + _gap;
    final words = _words.getMaxIntrinsicWidth(double.infinity);
    return _keepsSign || sign + words <= width ? sign : 0;
  }

  BoxConstraints _room(BoxConstraints c, double taken) =>
      BoxConstraints(maxWidth: math.max(0, c.maxWidth - taken));

  Size _whole(BoxConstraints c, double taken, Size sign, Size words) =>
      c.constrain(
        Size(
          taken + words.width,
          taken == 0 ? words.height : math.max(sign.height, words.height),
        ),
      );

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _Place) child.parentData = _Place();
  }

  @override
  double computeMinIntrinsicWidth(double height) =>
      _words.getMinIntrinsicWidth(double.infinity) +
      (_keepsSign ? _taken(0) : 0);

  @override
  double computeMaxIntrinsicWidth(double height) =>
      _taken(double.infinity) + _words.getMaxIntrinsicWidth(double.infinity);

  @override
  double computeMinIntrinsicHeight(double width) =>
      computeMaxIntrinsicHeight(width);

  @override
  double computeMaxIntrinsicHeight(double width) {
    final taken = _taken(width);
    return math.max(
      taken == 0 ? 0 : _sign.getMaxIntrinsicHeight(double.infinity),
      _words.getMaxIntrinsicHeight(math.max(0, width - taken)),
    );
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final taken = _taken(constraints.maxWidth);
    return _whole(
      constraints,
      taken,
      _sign.getDryLayout(const BoxConstraints()),
      _words.getDryLayout(_room(constraints, taken)),
    );
  }

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) {
    final own = _words.getDistanceToActualBaseline(baseline);
    return own == null ? null : own + (_words.parentData! as _Place).offset.dy;
  }

  @override
  void performLayout() {
    final taken = _taken(constraints.maxWidth);
    _shows = taken > 0;
    _sign.layout(const BoxConstraints(), parentUsesSize: true);
    _words.layout(_room(constraints, taken), parentUsesSize: true);
    size = _whole(constraints, taken, _sign.size, _words.size);
    final start = (size.width - taken - _words.size.width) / 2;
    (_sign.parentData! as _Place).offset = Offset(
      start,
      (size.height - _sign.size.height) / 2,
    );
    (_words.parentData! as _Place).offset = Offset(
      start + taken,
      (size.height - _words.size.height) / 2,
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    for (final child in [if (_shows) _sign, _words]) {
      context.paintChild(child, offset + (child.parentData! as _Place).offset);
    }
  }

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) {
    if (_shows) visitor(_sign);
    visitor(_words);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
