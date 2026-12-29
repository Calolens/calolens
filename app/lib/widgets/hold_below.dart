import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Keeps what stands below its child where it is on the screen while the
/// child gets taller or shorter: the page moves along in the same frame.
/// Used when a tap further down changes something above it, so that the
/// thing under the finger does not run away.
///
/// It needs a page that lays out all of its parts, see `PageBody.whole`.
class HoldBelow extends SingleChildRenderObjectWidget {
  const HoldBelow({required this.active, required super.child, super.key});

  /// Asked at each change of height.
  final bool Function() active;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderHoldBelow(active, Scrollable.maybeOf(context)?.position);

  @override
  void updateRenderObject(
    BuildContext context,
    // ignore: library_private_types_in_public_api
    _RenderHoldBelow renderObject,
  ) => renderObject
    ..active = active
    ..position = Scrollable.maybeOf(context)?.position;
}

class _RenderHoldBelow extends RenderProxyBox {
  _RenderHoldBelow(this.active, this.position);

  bool Function() active;
  ScrollPosition? position;
  double? _before;

  @override
  void performLayout() {
    super.performLayout();
    final before = _before, page = position;
    _before = size.height;
    if (before == null || before == size.height || !active()) return;
    if (page == null || !page.hasPixels) return;
    // The page keeps this inside its limits right after.
    page.correctBy(size.height - before);
  }
}
