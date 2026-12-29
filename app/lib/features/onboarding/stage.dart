import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/theme.dart';

/// What the three dots play, one act for each page.
enum Act {
  hello,
  known,
  energy,
  balance,
  three,
  day,
  log,
  plate,
  kitchen,
  age,
  height,
  weight,
  fat,
  move,
  training,
  plan,
  aim,
  goal,
  app,
  ai,
  ready,
}

/// What the stage has to show: the act, and the answer it follows.
@immutable
class Cue {
  const Cue(
    this.act, {
    this.value = 0.5,
    this.count = 0,
    this.on = const [false, false, false],
    this.shares = const [1, 1, 1],
  });

  final Act act;

  /// The answer, from 0 to 1.
  final double value;

  /// Foods on the plate, days of training, steps that are done, or the dot
  /// that introduces itself.
  final int count;

  /// The three switches.
  final List<bool> on;

  /// Energy from protein, carbs and fat.
  final List<double> shares;

  bool sameAs(Cue o) =>
      act == o.act &&
      value == o.value &&
      count == o.count &&
      '$on$shares' == '${o.on}${o.shares}';
}

/// The three dots of the logo at play. They are never cut from one page to the
/// next: they hop to their new place, land, and can be flicked with a finger.
/// See Onboarding in DESIGN.md.
class Stage extends StatefulWidget {
  const Stage(this.cue, {super.key, this.child});

  final Cue cue;

  /// Lies in front of the dots.
  final Widget? child;

  /// Where the plate is, for the foods on it.
  static Rect plateIn(Size s) => Rect.fromCircle(
    center: Offset(s.width / 2, s.height * 0.57),
    radius: math.min(s.height * 0.4, s.width * 0.37),
  );

  /// Where the board of the seesaw rests.
  static Offset pivotIn(Size s) => Offset(s.width / 2, s.height * 0.7 - 2);

  /// Where the three circles of the goal come to rest.
  static List<Rect> goalIn(Size s, List<double> shares) {
    final sum = shares.fold(0.0, (a, b) => a + b);
    final roots = [
      // Never too small for its words.
      for (final v in shares) math.sqrt(math.max(0.16, v / sum)),
    ];
    final all = roots.fold(0.0, (a, b) => a + b);
    final k = math.min(
      (s.width - 2 * Gap.x7) / (2 * all),
      (s.height - 2) / (2 * roots.reduce(math.max)),
    );
    var x = (s.width - 2 * all * k - 2 * Gap.x7) / 2;
    return [
      for (final r in roots)
        () {
          final box = Rect.fromLTWH(
            x,
            (s.height - 2 * r * k) / 2,
            2 * r * k,
            2 * r * k,
          );
          x += box.width + Gap.x7;
          return box;
        }(),
    ];
  }

  @override
  State<Stage> createState() => _StageState();
}

class _Dot {
  Offset at = Offset.zero, v = Offset.zero;
  double r = 0;

  /// How flat it is, from the last landing.
  double flat = 0;

  /// Seconds that it still flies on its own after a flick.
  double free = 0;
  bool held = false;
}

/// Paints the stage again without building the page again.
class _Frame extends ChangeNotifier {
  void next() => notifyListeners();
}

class _StageState extends State<Stage> with SingleTickerProviderStateMixin {
  final _frame = _Frame();
  late final Ticker _ticker = createTicker(_tick);
  final _dots = [_Dot(), _Dot(), _Dot()];
  Size _size = Size.zero;
  Duration _last = Duration.zero;

  /// Seconds since the act began, and since the last touch or change.
  double _t = 0, _quiet = 0;

  /// The answer, which follows the finger softly.
  double _value = 0;
  int _beat = 0;

  /// The act before, whose things still leave.
  Act? _before;
  bool _placed = false, _still = false, _rtl = false;

  /// The dot under the finger.
  int? _held;

  /// How lively the dots are. They calm down after some seconds.
  double get _live => (5.5 - _quiet).clamp(0.0, 1.0);

  Cue get _cue => widget.cue;

  @override
  void initState() {
    super.initState();
    _value = _cue.value;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    _rtl = Directionality.of(context) == TextDirection.rtl;
    if (_still) {
      _ticker.stop();
      _placed = false;
    } else {
      _wake();
    }
  }

  @override
  void didUpdateWidget(Stage old) {
    super.didUpdateWidget(old);
    final was = old.cue;
    if (_cue.sameAs(was)) return;
    if (_cue.act != was.act) {
      _before = was.act;
      _value = _cue.value;
      _t = 0;
      _beat = 0;
    } else if (!_still && _cue.act != Act.goal && _cue.act != Act.height) {
      // A small jump says that the answer was seen.
      final d = _dots[(_cue.value * 97 + _cue.count).round() % 3];
      if (d.v.dy.abs() < 60) d.v -= Offset(0, _size.height * 1.1);
    }
    _wake();
    if (_still) _placed = false;
  }

  void _wake() {
    _quiet = 0;
    if (_still || _ticker.isActive) return;
    _last = Duration.zero;
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _frame.dispose();
    super.dispose();
  }

  void _place(Size size) {
    if (size.isEmpty) return;
    final changed = size != _size;
    _size = size;
    if (_still) {
      for (final (i, d) in _dots.indexed) {
        final (at, r) = _pose(i);
        d
          ..at = at
          ..r = r
          ..v = Offset.zero
          ..flat = 0;
      }
    } else if (!_placed) {
      for (final (i, d) in _dots.indexed) {
        final (at, r) = _pose(i);
        d
          ..r = r
          ..at = Offset(at.dx, -r * (2 + 2.5 * i));
      }
    } else if (changed && !_ticker.isActive) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _wake();
      });
    }
    _placed = true;
  }

  // The play

  void _tick(Duration now) {
    if (_last == Duration.zero) {
      _last = now;
      return;
    }
    // A late frame slows the play in place of throwing the dots about.
    final passed = (now - _last).inMicroseconds / 1e6;
    final dt = math.min(passed, 0.033);
    _last = now;
    if (_size.isEmpty) return;
    _t += dt;
    _quiet += passed;
    _value += (_cue.value - _value) * (1 - math.exp(-12 * dt));
    if ((_cue.value - _value).abs() < 0.002) _value = _cue.value;
    _beats();
    // Two small steps are steadier than a large one.
    for (var n = 0; n < 2; n++) {
      _dots.forEachIndexed((i, d) => _move(i, d, dt / 2));
      _apart();
    }
    _frame.next();
    final settled = _dots.indexed.every((e) {
      final (at, r) = _pose(e.$1);
      return e.$2.v.distance < 3 &&
          (e.$2.at - at).distance < 0.6 &&
          (e.$2.r - r).abs() < 0.3 &&
          e.$2.free <= 0;
    });
    if (_quiet > 5.6 && settled && _held == null) _ticker.stop();
  }

  void _hop(int i, double height) {
    final d = _dots[i];
    if (d.held || d.free > 0) return;
    d.v = Offset(d.v.dx, -height * _size.height);
  }

  /// Small jumps in the time of the act.
  void _beats() {
    final every = switch (_cue.act) {
      Act.hello => 0.42,
      Act.move => _value < 0.12 ? 9.0 : 0.62 - 0.42 * _value,
      Act.plan => 0.5,
      Act.age || Act.fat || Act.ready || Act.known => 0.8,
      _ => 0.0,
    };
    if (every == 0 || _t < 0.9 || _live == 0) return;
    final n = ((_t - 0.9) / every).floor();
    if (n < _beat) return;
    _beat = n + 1;
    switch (_cue.act) {
      case Act.hello:
        if (n % 7 < 3) _hop(n % 7, 2.6);
      case Act.move:
        _hop(n % 3, 0.8 + 1.5 * _value);
      case Act.plan:
        if (n % 5 < 3) _hop(n % 5, 1.8);
      case _:
        _hop(n % 3, 1.1);
    }
  }

  void _move(int i, _Dot d, double dt) {
    final (to, r) = _pose(i);
    d.r += (r - d.r) * (1 - math.exp(-10 * dt));
    d.flat *= math.exp(-9 * dt);
    if (d.held) return;
    final h = _size.height;
    if (d.free > 0) {
      d.free -= dt;
      d.v += Offset(0, 9 * h * dt);
      d.at += d.v * dt;
      final floor = _ground - d.r;
      if (d.at.dy > floor && d.v.dy > 0) {
        _land(d, floor, 0.6);
        d.v = Offset(d.v.dx * 0.86, d.v.dy);
      }
      if (d.at.dx < d.r && d.v.dx < 0 ||
          d.at.dx > _size.width - d.r && d.v.dx > 0) {
        d.v = Offset(-0.7 * d.v.dx, d.v.dy);
      }
      return;
    }
    // The dots set off one after the other, with a jump.
    if (_before != null && _t < 0.07 * i) return;
    if (_before != null && _t - dt * 2 < 0.07 * i && _t < 0.4) {
      if (d.v.dy.abs() < h) d.v -= Offset(0, 2.4 * h);
    }
    final up = d.at.dy < to.dy;
    d.v += ((to - d.at) * 190 - d.v * 15) * dt;
    d.at += d.v * dt;
    // Its place is a floor for a dot that comes from above.
    if (up && d.at.dy >= to.dy && d.v.dy > 0.55 * h) _land(d, to.dy, 0.42);
  }

  void _land(_Dot d, double floor, double bounce) {
    final speed = d.v.dy / _size.height;
    d
      ..at = Offset(d.at.dx, floor)
      ..v = Offset(d.v.dx, -bounce * d.v.dy)
      ..flat = math.max(d.flat, (speed * 0.07).clamp(0.0, 0.34));
    // Only a real fall is felt, not each small hop.
    if (speed > 2.2) Feel.plop((speed - 2) / 5);
  }

  /// Dots that fly bump into the others.
  void _apart() {
    for (var i = 0; i < 3; i++) {
      for (var j = i + 1; j < 3; j++) {
        final a = _dots[i], b = _dots[j];
        if (a.free <= 0 && b.free <= 0 && !a.held && !b.held) continue;
        final gap = b.at - a.at, near = a.r + b.r - gap.distance;
        if (near <= 0 || gap.distance == 0) continue;
        final way = gap / gap.distance;
        final push = (a.v - b.v).dx * way.dx + (a.v - b.v).dy * way.dy;
        if (!a.held) a.at -= way * near / 2;
        if (!b.held) b.at += way * near / 2;
        if (push <= 0) continue;
        if (!a.held) a.v -= way * push;
        if (!b.held) b.v += way * push;
      }
    }
  }

  // The finger

  void _grab(Offset at) {
    if (_still) return;
    for (final i in [2, 1, 0]) {
      if ((_dots[i].at - at).distance < math.max(_dots[i].r + Gap.x9, 30)) {
        _held = i;
        _dots[i]
          ..held = true
          ..free = 0;
        Feel.select();
        return _wake();
      }
    }
  }

  void _drag(Offset at) {
    final i = _held;
    if (i == null) return;
    _dots[i].at = at;
    _wake();
  }

  void _let(Offset velocity) {
    final i = _held;
    if (i == null) return;
    _held = null;
    final fast = velocity.distance, most = 9 * _size.height;
    _dots[i]
      ..held = false
      ..free = fast < 80 ? 0 : 1.5
      ..v = fast > most ? velocity * (most / fast) : velocity;
    _wake();
  }

  // The scenes

  double get _ground => _size.height - 2;

  /// Where a dot belongs now, and how large it is.
  (Offset, double) _pose(int i) {
    final w = _size.width, h = _size.height, g = _ground, x = w / 2;
    final side = i - 1.0, live = _still ? 0.0 : _live;
    double round(double share, [double least = 9]) =>
        math.max(least, math.min(h * share, w * 0.115));
    final small = round(0.17);
    switch (_cue.act) {
      case Act.hello:
        final r = math.max(14.0, math.min(h * 0.21, w * 0.17));
        return (Offset(x + side * 1.3 * r, g - r), r);
      case Act.ready:
        final r = math.max(14.0, math.min(h * 0.17, w * 0.15));
        return (Offset(x + side * 1.3 * r, h * 0.62), r);
      case Act.known:
        final r = math.max(12.0, math.min(h * 0.18, w * 0.14));
        return (Offset(x + side * 1.4 * r, g - r), r);
      case Act.energy:
        // One is the judge on top, the others wait below the board.
        final r = round(0.09, 7);
        return i == 1
            ? (_pivot - Offset(0, r), r)
            : (Offset(x + side * w * 0.3, g - r), r);
      case Act.balance:
        final r = round(0.12), a = _tilt;
        final sway = _still ? 0.0 : math.sin(_t * 1.6) * 0.03 * w * live;
        final along = side * w * 0.22 + sway;
        return (
          _middle +
              Offset(math.cos(a), math.sin(a)) * along +
              Offset(math.sin(a), -math.cos(a)) * r,
          r,
        );
      case Act.three:
        final r = math.min(h * 0.36, w * 0.13);
        final big = _cue.count == i + 1;
        return (
          Offset(x + side * w * 0.3, h * 0.52),
          big ? math.min(h * 0.48, r * 1.22) : r,
        );
      case Act.day:
        final r = round(0.11, 7), cup = _cup;
        final top = cup.bottom - cup.height * _level;
        return (
          Offset(
            x + side * 2.3 * r,
            top - r * 0.35 + math.sin(_t * 2.4 + i * 1.3) * 2.5 * live,
          ),
          r,
        );
      case Act.log:
        final r = round(0.19), done = i < _cue.count;
        // The first step stands where reading starts.
        final at = _rtl ? -side : side;
        return (Offset(x + at * w * 0.28, g - (done ? h * 0.4 : 0) - r), r);
      case Act.plate:
        final p = Stage.plateIn(_size), r = round(0.11);
        // They walk along the rim, away from the food that comes.
        final angle =
            -math.pi / 2 +
            side * 0.42 +
            0.5 * math.sin(_cue.count * 1.7) +
            0.04 * math.sin(_t * 2 + i) * live;
        return (
          p.center + Offset.fromDirection(angle, p.width / 2 + r * 0.45),
          r,
        );
      case Act.kitchen:
        final r = round(0.18);
        return (Offset(x + side * w * 0.24, g - r), r);
      case Act.age:
        final r = round(0.09, 7);
        return (Offset(x + side * w * 0.1, g - h * 0.58 - r), r);
      case Act.height:
        final r = h * (0.07 + 0.08 * _value);
        final sway = math.sin(_t * 4.2) * 0.13 * live * i * r;
        return (
          Offset(
            w * 0.32 + sway + _dots[0].v.dy * 0.01 * i,
            g - r - 1.96 * r * i,
          ),
          r,
        );
      case Act.weight:
        final r = round(0.17);
        // One falls off once, and climbs back.
        if (i == 2 && !_still && _t > 1.3 && _t < 2.5) {
          return (Offset(math.min(x + w * 0.27 + r * 1.6, w - r), g - r), r);
        }
        return (Offset(x + side * 2.05 * r, _scales.top - r), r);
      case Act.fat:
        return (Offset(x + side * 2.25 * small, g - small), small);
      case Act.move:
        final r = round(0.18);
        if (_value < 0.12) {
          return (Offset(x + side * 2.2 * r, g - h * 0.24 - r), r);
        }
        final lean = math.sin(_t * (2 + 6 * _value) + i) * live;
        return (Offset(x + side * 2.6 * r + lean * r * 0.4 * _value, g - r), r);
      case Act.training:
        final r = round(0.18);
        return (Offset(x + side * 2.5 * r, g - r), r);
      case Act.plan:
        return (Offset(x + side * 2.4 * small, g - small), small);
      case Act.aim:
        final r = round(0.15);
        final a = _tilt, pivot = _pivot;
        final along = (_value - 0.5).abs() * 0.3 * w + side * 2.1 * r;
        return (
          pivot +
              Offset(math.cos(a), math.sin(a)) * along +
              Offset(math.sin(a), -math.cos(a)) * r,
          r,
        );
      case Act.goal:
        final box = Stage.goalIn(_size, _cue.shares)[i];
        return (box.center, box.width / 2);
      case Act.app:
        final track = _track(i), r = track.height / 2 - 4;
        return (
          Offset(
            _cue.on[i] ? track.right - r - 4 : track.left + r + 4,
            track.center.dy,
          ),
          r,
        );
      case Act.ai:
        final r = math.min(h * 0.17, w * 0.1);
        return switch (i) {
          0 => (Offset(w * 0.2, h * 0.27), r),
          1 => (Offset(w * 0.2, h * 0.75), r),
          _ => (Offset(w * 0.76, h * 0.52), r * 1.5),
        };
    }
  }

  Rect get _scales {
    final h = _size.height, w = _size.width;
    final press = 2 * math.sin(_t * 9) * math.exp(-_t);
    return Rect.fromLTRB(
      w * 0.23,
      _ground - h * 0.27 + (_still ? 0 : press),
      w * 0.77,
      _ground,
    );
  }

  Offset get _pivot => Stage.pivotIn(_size);

  /// The middle of the line that a weight takes.
  Offset get _middle => Offset(_size.width / 2, _size.height * 0.56);

  /// The bowl of a day, and how full it is.
  Rect get _cup => Rect.fromLTRB(
    _size.width / 2 - math.min(_size.width * 0.33, _size.height * 0.7),
    _size.height * 0.2,
    _size.width / 2 + math.min(_size.width * 0.33, _size.height * 0.7),
    _ground,
  );
  double get _level => 0.1 + 0.8 * _value.clamp(0, 1.1);

  /// The board tips down for less and up for more.
  double get _tilt => (0.5 - _value) * 0.62;

  Rect _track(int i) {
    final w = math.min(_size.width * 0.27, _size.height * 0.9);
    final high = math.min(w * 0.56, _size.height * 0.6);
    return Rect.fromCenter(
      center: Offset(
        _size.width / 2 + (i - 1) * (w + Gap.x13),
        _size.height * 0.55,
      ),
      width: w,
      height: high,
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      _place(box.biggest);
      return Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          ExcludeSemantics(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanDown: (d) => _grab(d.localPosition),
              onPanUpdate: (d) => _drag(d.localPosition),
              onPanEnd: (d) => _let(d.velocity.pixelsPerSecond),
              onPanCancel: () => _let(Offset(0, -2.6 * _size.height)),
              child: RepaintBoundary(
                child: CustomPaint(painter: _StagePainter(this)),
              ),
            ),
          ),
          ?widget.child,
        ],
      );
    },
  );
}

extension on List<_Dot> {
  void forEachIndexed(void Function(int, _Dot) f) {
    for (final (i, d) in indexed) {
      f(i, d);
    }
  }
}

class _StagePainter extends CustomPainter {
  _StagePainter(this.s) : cue = s._cue, super(repaint: s._frame);

  final _StageState s;
  final Cue cue;

  static const _colors = [Hue.pink, Hue.yellow, Hue.blue];
  static final _line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = Hue.carbon;
  static final _thick = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 4
    ..strokeCap = StrokeCap.round
    ..color = Hue.carbon;
  static Paint _fill(Color c) => Paint()..color = c;

  void _box(Canvas c, Rect r, double radius, Color color) {
    final box = RRect.fromRectAndRadius(r, Radius.circular(radius));
    c
      ..drawRRect(box, _fill(color))
      ..drawRRect(box, _line);
  }

  void _disc(Canvas c, Offset at, double r, Color color) => c
    ..drawCircle(at, r, _fill(color))
    ..drawCircle(at, r, _line);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final enter = s._still
        ? 1.0
        : Curves.easeOutBack.transform((s._t / 0.45).clamp(0, 1));
    if (s._before case final old? when !s._still && s._t < 0.25) {
      _things(canvas, size, old, s._t / 0.25);
    }
    _things(canvas, size, cue.act, 1 - enter);
    for (final (i, d) in s._dots.indexed) {
      _dot(canvas, i, d);
    }
    _front(canvas, size);
  }

  /// The things of an act. They come from below the page and leave there.
  void _things(Canvas canvas, Size size, Act act, double away) {
    canvas
      ..save()
      ..clipRect(
        Rect.fromLTRB(-Gap.page, -40, size.width + Gap.page, size.height),
      )
      ..translate(0, away * size.height);
    _back(canvas, size, act);
    canvas.restore();
  }

  void _floor(Canvas c, Size size) =>
      c.drawLine(Offset(0, s._ground), Offset(size.width, s._ground), _line);

  /// What a board rests on.
  void _foot(Canvas c, Size size) {
    final p = s._pivot, wide = size.height * 0.14;
    final foot = Path()
      ..moveTo(p.dx, p.dy)
      ..lineTo(p.dx - wide, s._ground)
      ..lineTo(p.dx + wide, s._ground)
      ..close();
    c
      ..drawPath(foot, _fill(Hue.white))
      ..drawPath(foot, _line);
  }

  void _back(Canvas c, Size size, Act act) {
    final w = size.width, h = size.height, g = s._ground, x = w / 2;
    switch (act) {
      case Act.hello || Act.known || Act.kitchen || Act.fat || Act.plan:
        _floor(c, size);
      case Act.energy:
        _floor(c, size);
        _foot(c, size);
      case Act.balance:
        // A chart of the weight over some weeks.
        final wide = w * 0.36, at = s._middle;
        c
          ..drawLine(Offset(x - wide, h * 0.1), Offset(x - wide, g), _line)
          ..drawLine(Offset(x - wide, g), Offset(x + wide, g), _line);
        for (var d = x - wide; d < x + wide; d += 11) {
          c.drawLine(Offset(d, at.dy), Offset(d + 5, at.dy), _line);
        }
        final way = Offset(math.cos(s._tilt), math.sin(s._tilt)) * wide;
        c.drawLine(at - way, at + way, _thick);
        _icon(c, AppIcons.scales, Offset(x - wide - 17, h * 0.1 + 11), 22);
        _icon(c, AppIcons.calendar, Offset(x + wide + 17, g - 13), 22);
      case Act.day:
        _floor(c, size);
        final cup = s._cup;
        final inside = Path()
          ..moveTo(cup.left, cup.top)
          ..lineTo(cup.left + cup.width * 0.06, cup.bottom - 14)
          ..quadraticBezierTo(
            cup.left + cup.width * 0.07,
            cup.bottom,
            cup.left + cup.width * 0.18,
            cup.bottom,
          )
          ..lineTo(cup.right - cup.width * 0.18, cup.bottom)
          ..quadraticBezierTo(
            cup.right - cup.width * 0.07,
            cup.bottom,
            cup.right - cup.width * 0.06,
            cup.bottom - 14,
          )
          ..lineTo(cup.right, cup.top);
        final top = cup.bottom - cup.height * s._level;
        c
          ..drawPath(inside, _fill(Hue.white))
          ..save()
          ..clipPath(inside)
          ..drawRect(
            Rect.fromLTRB(cup.left, top, cup.right, cup.bottom),
            _fill(Hue.plaster),
          )
          ..drawLine(Offset(cup.left, top), Offset(cup.right, top), _line)
          ..restore()
          ..drawPath(inside, _line);
      case Act.log:
        _floor(c, size);
        // What is done stands on a block, which pushes its dot up.
        if (cue.act != act) return;
        for (final d in s._dots.take(cue.count)) {
          final top = d.at.dy + d.r;
          if (top > g - 2) continue;
          _box(
            c,
            Rect.fromLTRB(d.at.dx - d.r * 1.25, top, d.at.dx + d.r * 1.25, g),
            4,
            Hue.white,
          );
        }
      case Act.age:
        _floor(c, size);
        final low = Rect.fromLTRB(x - w * 0.28, g - h * 0.26, x + w * 0.28, g);
        final top = Rect.fromLTRB(
          x - w * 0.19,
          low.top - h * 0.18,
          x + w * 0.19,
          low.top,
        );
        for (var i = -1; i < 2; i++) {
          _box(
            c,
            Rect.fromLTWH(
              x + i * w * 0.1 - 4,
              top.top - h * 0.13,
              8,
              h * 0.13 + 4,
            ),
            2,
            Hue.white,
          );
        }
        _box(c, top, 9, Hue.white);
        _box(c, low, 9, Hue.white);
        // Icing.
        for (final r in [top, low]) {
          final path = Path()..moveTo(r.left, r.top + h * 0.05);
          const n = 5;
          for (var i = 0; i < n; i++) {
            path.relativeQuadraticBezierTo(
              r.width / n / 2,
              h * 0.07,
              r.width / n,
              0,
            );
          }
          c.drawPath(path, _line);
        }
      case Act.height:
        _floor(c, size);
      case Act.weight:
        _floor(c, size);
        final box = s._scales;
        _box(c, box, 13, Hue.white);
        final r = box.height * 0.62, at = Offset(x, box.bottom - 6);
        final dial = Rect.fromCircle(center: at, radius: r);
        c.drawArc(dial, math.pi, math.pi, true, _fill(Hue.plaster));
        c.drawArc(dial, math.pi, math.pi, true, _line);
        for (var i = 1; i < 8; i++) {
          final way = Offset.fromDirection(math.pi + math.pi * i / 8);
          c.drawLine(at + way * r * 0.82, at + way * r, _line);
        }
        final shake = s._still
            ? 0.0
            : 0.5 * math.exp(-1.6 * s._t) * math.sin(11 * s._t);
        final a = math.pi * (1.1 + 0.8 * s._value + shake * 0.3);
        c.drawLine(at, at + Offset.fromDirection(a, r * 0.76), _thick);
      case Act.move:
        _floor(c, size);
        // A sofa for sitting, and a road for everything else.
        final sofa = (1 - (s._value - 0.06).clamp(0, 0.12) / 0.12).toDouble();
        if (sofa > 0) {
          c
            ..save()
            ..translate(0, (1 - sofa) * h);
          final wide = w * 0.34;
          _box(
            c,
            Rect.fromLTRB(x - wide, g - h * 0.5, x + wide, g - 6),
            17.5,
            Hue.white,
          );
          _box(
            c,
            Rect.fromLTRB(x - wide, g - h * 0.24, x + wide, g - 6),
            9,
            Hue.bone,
          );
          for (final side in [-1, 1]) {
            _box(
              c,
              Rect.fromCenter(
                center: Offset(x + side * wide, g - 6 - h * 0.18),
                width: w * 0.09,
                height: h * 0.36,
              ),
              13,
              Hue.white,
            );
          }
          c.restore();
        }
        if (sofa < 1 && !s._still) {
          final speed = 60 + 420 * s._value, gap = w / 5;
          final from = -((s._t * speed) % gap);
          for (var i = 0; i < 7; i++) {
            final at = from + i * gap;
            final high = h * (i.isEven ? 0.62 : 0.44);
            final long = gap * (0.1 + 0.5 * s._value) * s._live;
            c.drawLine(
              Offset(at, g - high),
              Offset(at + long, g - high),
              _line,
            );
          }
        }
      case Act.aim:
        _floor(c, size);
        _foot(c, size);
        final p = s._pivot;
        final way = Offset(math.cos(s._tilt), math.sin(s._tilt)) * w * 0.4;
        c.drawLine(p - way, p + way, _thick);
      case Act.app:
        for (var i = 0; i < 3; i++) {
          final r = s._track(i);
          _box(
            c,
            r,
            r.height / 2,
            cue.act == act && cue.on[i] ? Hue.carbon : Hue.white,
          );
        }
      case Act.ai:
        final to = s._pose(2).$1;
        if (s._cue.act != act) return;
        for (var i = 0; i < 2; i++) {
          final from = s._pose(i).$1;
          final gap = to - from;
          for (var n = 0; n < 9; n++) {
            c.drawLine(
              from + gap * ((n + 0.2) / 9),
              from + gap * ((n + 0.6) / 9),
              _line,
            );
          }
        }
      case Act.plate || Act.training || Act.goal || Act.ready || Act.three:
        if (act == Act.training) _floor(c, size);
    }
  }

  void _dot(Canvas c, int i, _Dot d) {
    // Longer while it is fast, flat after a landing.
    final fast = (d.v.dy.abs() / size(d) / 16).clamp(0.0, 0.16);
    var flat = d.flat - (d.free > 0 || d.flat < 0.05 ? fast : 0);
    if (cue.act == Act.move && s._value < 0.12) {
      flat += (0.1 + 0.05 * math.sin(s._t * 1.8 + i * 0.4)) * s._live;
    }
    if (cue.act == Act.training) flat += _strain;
    c
      ..save()
      ..translate(d.at.dx, d.at.dy + d.r)
      ..scale(1 + flat * 0.8, 1 - flat);
    _disc(c, Offset(0, -d.r), d.r, _colors[i]);
    c.restore();
  }

  double size(_Dot d) => math.max(1, s._size.height);

  /// From 0 with the bar down to 1 with the bar up.
  double get _lift => cue.count == 0
      ? 0
      : (1 - math.cos(math.max(0, s._t - 0.7) * 2.6)) / 2 * s._live;
  double get _strain => cue.count == 0 ? 0 : (0.14 - 0.24 * _lift) * s._live;

  void _front(Canvas c, Size size) {
    final w = size.width, h = size.height, g = s._ground, x = w / 2;
    switch (cue.act) {
      case Act.three:
        for (final (i, icon) in [
          AppIcons.protein,
          AppIcons.carbs,
          AppIcons.fat,
        ].indexed) {
          _icon(c, icon, s._dots[i].at, s._dots[i].r);
        }
      case Act.log:
        for (final (i, icon) in [
          AppIcons.add,
          const [
            AppIcons.mic,
            AppIcons.camera,
            AppIcons.search,
            AppIcons.barcode,
          ][(cue.value * 3).round()],
          AppIcons.check,
        ].indexed) {
          _icon(c, icon, s._dots[i].at, s._dots[i].r);
        }
      case Act.plate:
        final p = Stage.plateIn(size);
        final rise = s._still
            ? 0.0
            : 1 - Curves.easeOutCubic.transform((s._t / 0.45).clamp(0, 1));
        final at = p.center + Offset(0, rise * h);
        _disc(c, at, p.width / 2, Hue.white);
        c.drawCircle(at, p.width / 2 * 0.8, _line);
      case Act.kitchen:
        final a = s._dots[0], b = s._dots[2];
        // From one side to the other and back, high over the one between.
        final trip = s._t < 0.8 ? 0.0 : (s._t - 0.8) / 1.1;
        final n = trip.floor(), part = s._live == 0 ? 0.5 : trip - n;
        final there = n.isEven ? part : 1 - part;
        final from = Offset(a.at.dx, a.at.dy - a.r),
            to = Offset(b.at.dx, b.at.dy - b.r);
        final arc = math.sin(part * math.pi) * h * 0.5;
        final rest = s._still || s._live == 0;
        final mid = s._dots[1];
        final at = rest
            ? Offset(mid.at.dx, mid.at.dy - mid.r - h * 0.05)
            : Offset.lerp(from, to, there)! - Offset(0, arc + h * 0.05);
        final north = cue.value < 0.4 || cue.value < 0.6 && n.isEven;
        c
          ..save()
          ..translate(at.dx, at.dy)
          ..rotate(rest ? 0 : math.sin(part * math.pi * 2) * 0.5);
        final wide = (w * 0.105).clamp(18.0, 42.0);
        if (north) {
          // A roti with its brown spots.
          final flat = Rect.fromCenter(
            center: Offset.zero,
            width: wide * 2,
            height: wide * 0.62,
          );
          c
            ..drawOval(flat, _fill(Hue.white))
            ..drawOval(flat, _line);
          for (final (dx, dy) in const [
            (-0.5, 0.02),
            (0.1, -0.12),
            (0.45, 0.08),
            (-0.1, 0.14),
          ]) {
            c.drawOval(
              Rect.fromCenter(
                center: Offset(dx * wide, dy * wide),
                width: wide * 0.24,
                height: wide * 0.1,
              ),
              _fill(Hue.ash),
            );
          }
        } else {
          // An idli.
          final idli = Path()
            ..moveTo(-wide * 0.8, wide * 0.12)
            ..quadraticBezierTo(0, -wide * 0.72, wide * 0.8, wide * 0.12)
            ..quadraticBezierTo(0, wide * 0.52, -wide * 0.8, wide * 0.12)
            ..close();
          c
            ..drawPath(idli, _fill(Hue.white))
            ..drawPath(idli, _line);
        }
        c.restore();
      case Act.height:
        final top = s._dots[2];
        final y = top.at.dy - top.r - 1;
        for (var at = w * 0.32; at < w - 104; at += 11) {
          c.drawLine(Offset(at, y), Offset(at + 5, y), _line);
        }
      case Act.training:
        final r = s._dots[1].r, days = cue.count;
        final y = days == 0
            ? g - r * 1.1
            : s._dots
                      .map((d) => d.at.dy - d.r * (1 - s._live * 0.1))
                      .reduce(math.min) -
                  4 -
                  _lift * h * 0.3;
        if (days == 0) {
          // Nobody lifts it today.
          return;
        }
        final half = w * 0.36;
        c.drawLine(Offset(x - half, y), Offset(x + half, y), _thick);
        for (final side in [-1, 1]) {
          for (var i = 0; i < math.min(4, (days + 1) ~/ 2); i++) {
            final high = r * (2.1 - 0.3 * i);
            _box(
              c,
              Rect.fromCenter(
                center: Offset(x + side * (half - 12 - i * 11), y),
                width: 8,
                height: high,
              ),
              3,
              Hue.carbon,
            );
          }
        }
      case Act.ai:
        final all = s._dots;
        for (final (i, icon) in [
          AppIcons.mic,
          AppIcons.camera,
          AppIcons.diary,
        ].indexed) {
          _icon(c, icon, all[i].at, all[i].r);
        }
        if (s._still || s._live == 0) return;
        // A sentence and a photo travel to the diary, by turns.
        final trip = math.max(0, s._t - 0.9) / 1.2, n = trip.floor();
        final i = n % 2, part = Curves.easeInOut.transform(trip - n);
        final from = all[i].at, to = all[2].at;
        final at =
            Offset.lerp(from, to, 0.2 + 0.52 * part)! -
            Offset(0, math.sin(part * math.pi) * h * 0.1);
        final side = all[0].r * 0.62;
        c
          ..save()
          ..translate(at.dx, at.dy)
          ..rotate((part - 0.5) * 0.4)
          ..scale(math.min(1, math.min(part, 1 - part) * 6));
        if (i == 0) {
          _box(
            c,
            Rect.fromCenter(
              center: Offset.zero,
              width: side * 2.2,
              height: side * 1.3,
            ),
            side * 0.6,
            Hue.white,
          );
          for (final (dx, high) in const [
            (-0.6, 0.3),
            (-0.3, 0.7),
            (0.0, 0.45),
            (0.3, 0.8),
            (0.6, 0.35),
          ]) {
            c.drawLine(
              Offset(dx * side, -high * side * 0.5),
              Offset(dx * side, high * side * 0.5),
              _line,
            );
          }
        } else {
          _box(
            c,
            Rect.fromCenter(
              center: Offset.zero,
              width: side * 1.7,
              height: side * 1.4,
            ),
            4,
            Hue.white,
          );
          c.drawCircle(Offset.zero, side * 0.42, _line);
          c.drawCircle(Offset.zero, side * 0.24, _line);
        }
        c.restore();
      case _:
    }
  }

  void _icon(Canvas c, IconData icon, Offset at, double r) {
    final text = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          fontSize: r,
          color: Hue.obsidian,
        ),
      ),
    )..layout();
    text
      ..paint(c, at - text.size.center(Offset.zero))
      ..dispose();
  }

  @override
  bool shouldRepaint(_StagePainter old) => true;
}
