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

enum _Step {
  enter(Motion.enter),
  hop(Motion.hop),
  lens(Motion.lens);

  const _Step(this.length);
  final Duration length;
}

class _OpeningState extends State<Opening> with SingleTickerProviderStateMixin {
  late final _ticker = createTicker(_tick);
  var _step = _Step.enter;

  /// How far the step is, from 0 to 1.
  final _at = ValueNotifier(0.0);
  Duration _last = Duration.zero, _began = Duration.zero;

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
    if (!still) _ticker.start();
    _wait = Timer(
      still ? Motion.patience : Motion.enter + Motion.patience,
      () => setState(() => _slow = true),
    );
    if (still && widget.ready) _finish();
  }

  @override
  void didUpdateWidget(Opening old) {
    super.didUpdateWidget(old);
    if (widget.ready && !old.ready && _still!) _finish();
  }

  void _finish() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => widget.onDone());

  void _tick(Duration now) {
    var passed = now - _last;
    _last = now;
    // Frames are slow while the app starts. The move then waits in place of
    // jumping ahead, but not for long.
    const most = Duration(milliseconds: 40);
    if (passed > most && now - _began < _step.length * 3) passed = most;
    // A hop does not hold up the app: it comes down at once.
    if (_step == _Step.hop && widget.ready) passed *= 3;
    final at = _at.value + passed.inMicroseconds / _step.length.inMicroseconds;
    if (_step == _Step.enter) {
      for (var i = 0; i < 3; i++) {
        final landed = _Mark.lands(i);
        if (_at.value < landed && at >= landed) Feel.land(i);
      }
    }
    if (_step == _Step.lens && _at.value < _gathered && at >= _gathered) {
      Feel.open();
    }
    if (at < 1) {
      _at.value = at;
      return;
    }
    if (_step == _Step.lens) {
      _at.value = 1;
      _ticker.stop();
      return widget.onDone();
    }
    // The dots have landed. The page is built and drawn by now, because this
    // comes at least one frame after it was ready.
    _began = now;
    if (widget.ready) _wait?.cancel();
    setState(() {
      _step = widget.ready ? _Step.lens : _Step.hop;
      if (widget.ready) _slow = false;
      _at.value = 0;
    });
  }

  @override
  void dispose() {
    _wait?.cancel();
    _ticker.dispose();
    _at.dispose();
    super.dispose();
  }

  /// The first part of the lens: the dots come together.
  static const _gathered = 0.32;
  double get _lens => _step == _Step.lens ? _at.value : 0;
  double get _gather => (_lens / _gathered).clamp(0.0, 1.0);

  /// The rest: it opens.
  double get _open => ((_lens - _gathered) / (1 - _gathered)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final still = _still!;
    return AnimatedBuilder(
      animation: _at,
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
                  animation: _at,
                  builder: (context, _) => _Mark(
                    enter: still || _step != _Step.enter ? 1 : _at.value,
                    hop: _step == _Step.hop ? _at.value : 0,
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

  /// When a dot first touches the ground, as a part of [enter].
  static double lands(int i) => i * 0.12 + 0.5 / 2.75;

  static double _part(double t, double from, double to) =>
      ((t - from) / (to - from)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final name =
        Curves.easeOutCubic.transform(_part(enter, 0.56, 1)) * (1 - gather);
    return Row(
      mainAxisSize: MainAxisSize.min,
      // The mark is the same in every language.
      textDirection: TextDirection.ltr,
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
