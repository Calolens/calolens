import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import 'grow.dart';

/// Unfolds its child, and folds it away again when it becomes null. The old
/// child stays until the fold is closed, so nothing vanishes in one step.
///
/// The movement is a spring without a bounce. It starts and ends softly, and
/// turning round halfway keeps its speed. A person who turned animations off
/// sees the change at once.
class Fold extends StatefulWidget {
  const Fold({required this.child, super.key, this.onOpen});

  /// Null while there is nothing to show.
  final Widget? child;

  /// Called when it starts to open, with the height it will have and how far
  /// it is, from 0 to 1.
  final void Function(double height, Animation<double> progress)? onOpen;

  @override
  State<Fold> createState() => _FoldState();
}

class _FoldState extends State<Fold> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  /// The contents come in once there is some room for them, and are gone
  /// before the room is.
  late final CurvedAnimation _fade;

  final _inside = GlobalKey();
  Widget? _shown;

  @override
  void initState() {
    super.initState();
    _shown = widget.child;
    _c = AnimationController(vsync: this, value: _shown == null ? 0 : 1)
      ..addStatusListener(_changed);
    _fade = CurvedAnimation(parent: _c, curve: const Interval(0.15, 0.85));
  }

  double get _height =>
      (_inside.currentContext?.findRenderObject() as RenderBox?)?.size.height ??
      0;

  void _changed(AnimationStatus s) {
    if (s.isAnimating || widget.child != null || _c.value > 0) return;
    setState(() => _shown = null);
  }

  @override
  void didUpdateWidget(Fold old) {
    super.didUpdateWidget(old);
    final open = widget.child != null, was = old.child != null;
    if (open) _shown = widget.child;
    if (open == was) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = open ? 1 : 0;
      _shown = widget.child;
      if (!open) return;
    } else if (!open) {
      _go();
      return;
    }
    // The contents are built and measured while everything still stands. That
    // may take a moment, and would otherwise swallow the start.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.child == null) return;
      widget.onOpen?.call(_height, _c.view);
      if (_c.value < 1) _go();
    });
  }

  void _go() {
    _c.animateWith(
      SpringSimulation(
        SpringDescription.withDurationAndBounce(duration: Motion.fold(_height)),
        _c.value,
        widget.child == null ? 0 : 1,
        _c.velocity,
        snapToEnd: true,
        tolerance: const Tolerance(distance: 0.002, velocity: 0.05),
      ),
    );
  }

  @override
  void dispose() {
    _fade.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = _shown;
    if (shown == null) return const SizedBox(width: double.infinity);
    final closing = widget.child == null;
    return AnimatedBuilder(
      animation: _c,
      // Its picture is kept, so that a frame only moves and cuts it.
      child: RepaintBoundary(
        child: IgnorePointer(
          ignoring: closing,
          child: ExcludeSemantics(
            excluding: closing,
            child: FadeTransition(
              opacity: _fade,
              child: SizedBox(
                key: _inside,
                width: double.infinity,
                child: Grow(child: shown),
              ),
            ),
          ),
        ),
      ),
      builder: (_, child) => ClipRect(
        // Lines on the edge are whole once it is open.
        clipBehavior: _c.value == 1 ? Clip.none : Clip.hardEdge,
        child: Align(
          alignment: Alignment.topCenter,
          heightFactor: _c.value,
          child: child,
        ),
      ),
    );
  }
}
