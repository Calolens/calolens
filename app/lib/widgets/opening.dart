import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/motion.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'surfaces.dart';

/// The start of the app. The three dots drop in and the name comes out beside
/// them. Once the app is [ready] the dots gather in the middle and open as the
/// rings of a lens that shows it. When opening takes longer, they hop until
/// then.
///
/// It stands above the app and is clear where the lens is open.
class Opening extends StatefulWidget {
  const Opening({required this.ready, required this.onDone, super.key});

  final bool ready;
  final VoidCallback onDone;

  @override
  State<Opening> createState() => _OpeningState();
}

class _OpeningState extends State<Opening> with TickerProviderStateMixin {
  late final _enter = AnimationController(vsync: this, duration: Motion.enter)
    ..addStatusListener((s) => s.isCompleted ? _next() : null);
  late final _hop = AnimationController(vsync: this, duration: Motion.hop)
    ..addStatusListener((s) => s.isCompleted ? _next() : null);
  late final _lens = AnimationController(vsync: this, duration: Motion.lens)
    ..addStatusListener((s) => s.isCompleted ? widget.onDone() : null);

  /// The phone asks for less motion. Null until that is known.
  bool? _still;

  /// It takes long enough to say what is happening.
  bool _slow = false;
  Timer? _wait;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_still != null) return;
    final still = _still = MediaQuery.disableAnimationsOf(context);
    if (!still) _enter.forward();
    _wait = Timer(
      still ? Motion.patience : Motion.enter + Motion.patience,
      () => setState(() => _slow = true),
    );
    if (still && widget.ready) _finish();
  }

  @override
  void didUpdateWidget(Opening old) {
    super.didUpdateWidget(old);
    if (!widget.ready || old.ready) return;
    if (_still!) return _finish();
    if (!_enter.isCompleted) return;
    // A hop does not hold up the app: it comes down at once.
    if (_hop.isAnimating) {
      _hop.animateTo(1, duration: Motion.quick);
    } else {
      _next();
    }
  }

  /// The first part of the lens: the dots come together.
  static const _gathered = 0.32;
  double get _gather => (_lens.value / _gathered).clamp(0.0, 1.0);

  /// The rest: it opens.
  double get _open =>
      ((_lens.value - _gathered) / (1 - _gathered)).clamp(0.0, 1.0);

  void _finish() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => widget.onDone());

  /// The dots have landed. Opens the lens, or hops once more.
  void _next() {
    if (!widget.ready) {
      _hop.forward(from: 0);
      return;
    }
    // The first frames of the app are heavy. The lens waits for them, so that
    // it opens in one smooth move.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _lens.isAnimating) return;
      _wait?.cancel();
      setState(() => _slow = false);
      _lens.forward();
    });
  }

  @override
  void dispose() {
    _wait?.cancel();
    _enter.dispose();
    _hop.dispose();
    _lens.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = _still!;
    return AnimatedBuilder(
      animation: _lens,
      builder: (_, child) => CustomPaint(
        foregroundPainter: _open == 0 ? null : _LensPainter(_open),
        child: ClipPath(
          clipper: _open == 0 ? null : _Outside(_open),
          child: child,
        ),
      ),
      child: Material(
        color: Hue.paper,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (!still || _slow)
              FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedBuilder(
                  animation: Listenable.merge([_enter, _hop, _lens]),
                  builder: (context, _) => _Mark(
                    enter: still ? 1 : _enter.value,
                    hop: _hop.isAnimating ? _hop.value : 0,
                    gather: Curves.easeInOutCubic.transform(_gather),
                  ),
                ),
              ),
            Align(
              alignment: const Alignment(0, 0.3),
              child: AnimatedOpacity(
                opacity: _slow ? 1 : 0,
                duration: Motion.of(context, Motion.quick),
                child: !_slow
                    ? null
                    : Padding(
                        padding: const EdgeInsets.all(Gap.page),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            context.l.openingDiary,
                            textAlign: TextAlign.center,
                            style: context.text.bodyMedium?.copyWith(
                              color: Hue.ash,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The dots and the name, [enter] of the way in. With [hop] each dot jumps
/// once, one after the other. With [gather] the name goes back in and the dots
/// lie on top of each other.
class _Mark extends StatelessWidget {
  const _Mark({required this.enter, required this.hop, required this.gather});

  final double enter;
  final double hop;
  final double gather;

  static double _part(double t, double from, double to) =>
      ((t - from) / (to - from)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final name =
        Curves.easeOutCubic.transform(_part(enter, 0.56, 1)) * (1 - gather);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConfettiDots(
          size: _dot,
          place: (i) {
            final t = _part(enter, i * 0.12, 0.5 + i * 0.12);
            final jump = _part(hop, i * 0.18, 0.42 + i * 0.18);
            return Offset(
              (1 - i) * ConfettiDots.step * _dot * gather,
              // Falls from above the middle of the page and bounces.
              -(1 - Curves.bounceOut.transform(t)) *
                      MediaQuery.sizeOf(context).height *
                      0.6 -
                  math.sin(jump * math.pi) * Gap.x18,
            );
          },
        ),
        // The name makes its own room, so the dots glide aside for it.
        ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: name,
            child: Opacity(
              opacity: name,
              child: Padding(
                padding: const EdgeInsets.only(left: Gap.x13),
                child: Text('CaloLens', style: context.text.headlineLarge),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// How wide a dot is.
const _dot = Gap.x35;

/// How far each edge of the lens is from the middle: the hole, and the blue,
/// yellow and pink rings around it. The pink one leads.
/// They start as the dots.
List<double> _edges(Size size, double t) {
  // A little more than the corner, so that nothing is left at the end.
  final far = size.bottomRight(Offset.zero).distance / 2 + 2;
  return [
    for (final (from, late) in const [
      (0.0, 0.27),
      (_dot / 2, 0.18),
      (_dot / 2, 0.09),
      (_dot / 2, 0.0),
    ])
      from +
          (far - from) *
              Curves.easeInQuad.transform(
                ((t - late) / (1 - 0.27)).clamp(0.0, 1.0),
              ),
  ];
}

Path _disc(Size size, double r) =>
    Path()
      ..addOval(Rect.fromCircle(center: size.center(Offset.zero), radius: r));

/// All of the page outside of the lens.
class _Outside extends CustomClipper<Path> {
  const _Outside(this.t);

  final double t;

  @override
  Path getClip(Size size) => Path.combine(
    PathOperation.difference,
    Path()..addRect(Offset.zero & size),
    _disc(size, _edges(size, t).last),
  );

  @override
  bool shouldReclip(_Outside old) => old.t != t;
}

/// The three rings, flat and with a thin line, like stickers.
class _LensPainter extends CustomPainter {
  const _LensPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final r = _edges(size, t);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..color = Hue.carbon;
    canvas.clipRect(Offset.zero & size);
    for (final (i, c) in const [Hue.blue, Hue.yellow, Hue.pink].indexed) {
      if (r[i + 1] <= 0) continue;
      canvas.drawPath(
        Path.combine(
          PathOperation.difference,
          _disc(size, r[i + 1]),
          _disc(size, r[i]),
        ),
        Paint()..color = c,
      );
      canvas.drawPath(_disc(size, r[i + 1]), line);
    }
    if (r[0] > 0) canvas.drawPath(_disc(size, r[0]), line);
  }

  @override
  bool shouldRepaint(_LensPainter old) => old.t != t;
}
