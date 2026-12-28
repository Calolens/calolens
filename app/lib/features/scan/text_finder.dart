import 'dart:math' as math;
import 'dart:typed_data';

/// A picture as red, green, blue and alpha, row by row.
class Pixels {
  const Pixels(this.rgba, this.width, this.height);

  final Uint8List rgba;
  final int width;
  final int height;

  /// Turned a quarter to the left.
  Pixels turned() {
    final from = Uint32List.sublistView(rgba);
    final to = Uint32List(from.length);
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        to[(width - 1 - x) * height + y] = from[y * width + x];
      }
    }
    return Pixels(Uint8List.sublistView(to), height, width);
  }

  /// A part of the picture.
  Pixels cut(int left, int top, int width, int height) {
    final from = Uint32List.sublistView(rgba);
    final to = Uint32List(width * height);
    for (var y = 0; y < height; y++) {
      final start = (top + y) * this.width + left;
      to.setRange(y * width, (y + 1) * width, from, start);
    }
    return Pixels(Uint8List.sublistView(to), width, height);
  }
}

/// Where a line of text is: a box that may lean.
class TextPlace {
  const TextPlace(this.x, this.y, this.width, this.height, this.angle);

  final double x;
  final double y;
  final double width;
  final double height;
  final double angle;

  TextPlace scaled(double k) =>
      TextPlace(x * k, y * k, width * k, height * k, angle);
}

const _sure = 0.2;
const _sureBox = 0.4;
const _grow = 1.4;

/// Turns the finder's map of "this looks like text" into boxes. This follows
/// the steps that the model was made for.
List<TextPlace> placesOf(Float32List map, int side) {
  final seen = Uint8List(side * side);
  final stack = Int32List(side * side);
  final out = <TextPlace>[];
  for (var start = 0; start < map.length; start++) {
    if (seen[start] != 0 || map[start] <= _sure) continue;
    var top = 0;
    stack[top++] = start;
    seen[start] = 1;
    // Only the first and last pixel of every row can be a corner.
    final left = <int, int>{};
    final right = <int, int>{};
    var sum = 0.0;
    var count = 0;
    while (top > 0) {
      final i = stack[--top];
      final x = i % side;
      final y = i ~/ side;
      sum += map[i];
      count++;
      if (x < (left[y] ?? side)) left[y] = x;
      if (x > (right[y] ?? -1)) right[y] = x;
      for (var dy = -1; dy <= 1; dy++) {
        for (var dx = -1; dx <= 1; dx++) {
          final nx = x + dx;
          final ny = y + dy;
          if (nx < 0 || ny < 0 || nx >= side || ny >= side) continue;
          final n = ny * side + nx;
          if (seen[n] != 0 || map[n] <= _sure) continue;
          seen[n] = 1;
          stack[top++] = n;
        }
      }
    }
    if (count < 12 || sum / count < _sureBox) continue;
    final box = _smallestBox([
      for (final e in left.entries) ...[
        (e.value.toDouble(), e.key.toDouble()),
        (right[e.key]! + 1.0, e.key.toDouble()),
        (e.value.toDouble(), e.key + 1.0),
        (right[e.key]! + 1.0, e.key + 1.0),
      ],
    ]);
    if (math.min(box.width, box.height) < 3) continue;
    final by = box.width * box.height * _grow / (2 * (box.width + box.height));
    out.add(
      TextPlace(
        box.x,
        box.y,
        box.width + 2 * by,
        box.height + 2 * by,
        box.angle,
      ),
    );
  }
  return out;
}

/// The smallest box around the points, at any lean. Its width runs along the
/// line that is closer to level.
TextPlace _smallestBox(List<(double, double)> points) {
  final hull = _hull(points);
  var best = double.infinity;
  var out = const TextPlace(0, 0, 0, 0, 0);
  for (var i = 0; i < hull.length; i++) {
    final a = hull[i];
    final b = hull[(i + 1) % hull.length];
    var lean = math.atan2(b.$2 - a.$2, b.$1 - a.$1);
    while (lean > math.pi / 4) {
      lean -= math.pi / 2;
    }
    while (lean <= -math.pi / 4) {
      lean += math.pi / 2;
    }
    final c = math.cos(lean);
    final s = math.sin(lean);
    var x0 = double.infinity;
    var x1 = double.negativeInfinity;
    var y0 = double.infinity;
    var y1 = double.negativeInfinity;
    for (final p in hull) {
      final u = p.$1 * c + p.$2 * s;
      final v = p.$2 * c - p.$1 * s;
      x0 = math.min(x0, u);
      x1 = math.max(x1, u);
      y0 = math.min(y0, v);
      y1 = math.max(y1, v);
    }
    final size = (x1 - x0) * (y1 - y0);
    if (size >= best) continue;
    best = size;
    final u = (x0 + x1) / 2;
    final v = (y0 + y1) / 2;
    out = TextPlace(u * c - v * s, u * s + v * c, x1 - x0, y1 - y0, lean);
  }
  return out;
}

List<(double, double)> _hull(List<(double, double)> points) {
  points.sort((a, b) {
    final x = a.$1.compareTo(b.$1);
    return x != 0 ? x : a.$2.compareTo(b.$2);
  });
  double turn((double, double) o, (double, double) a, (double, double) b) =>
      (a.$1 - o.$1) * (b.$2 - o.$2) - (a.$2 - o.$2) * (b.$1 - o.$1);
  List<(double, double)> half(Iterable<(double, double)> all) {
    final out = <(double, double)>[];
    for (final p in all) {
      while (out.length > 1 &&
          turn(out[out.length - 2], out[out.length - 1], p) <= 0) {
        out.removeLast();
      }
      out.add(p);
    }
    return out..removeLast();
  }

  return [...half(points), ...half(points.reversed)];
}

/// The picture for the finder: shrunk to fit a square, with an empty rest.
/// Returns it with the scale from the square back to the photo.
(Float32List, double) finderInput(Pixels p, int side) {
  final k = math.max(p.width, p.height) / side;
  final w = math.min(side, (p.width / k).round());
  final h = math.min(side, (p.height / k).round());
  final plane = side * side;
  final out = Float32List(3 * plane);
  const mean = [0.485, 0.456, 0.406];
  const spread = [0.229, 0.224, 0.225];
  final empty = [for (var c = 0; c < 3; c++) -mean[c] / spread[c]];
  for (var c = 0; c < 3; c++) {
    out.fillRange(c * plane, (c + 1) * plane, empty[c]);
  }
  final get = _Shrunk(p, k);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      get.at((x + 0.5) * k, (y + 0.5) * k);
      final i = y * side + x;
      // The model was taught with blue first.
      out[i] = (get.b / 255 - mean[0]) / spread[0];
      out[plane + i] = (get.g / 255 - mean[1]) / spread[1];
      out[2 * plane + i] = (get.r / 255 - mean[2]) / spread[2];
    }
  }
  return (out, k);
}

/// One line of text, straight and 48 pixels high, for the reader.
class TextLine {
  TextLine(this.data, this.width);

  static const height = 48;

  /// Blue, green and red planes from -1 to 1, each [width] wide.
  final Float32List data;
  final int width;

  factory TextLine.cut(Pixels p, TextPlace at, {double stretch = 1}) {
    final k = at.height / height;
    final w = (at.width / k * stretch).round().clamp(16, 2400);
    final out = Float32List(3 * height * w);
    final get = _Shrunk(p, k);
    final c = math.cos(at.angle);
    final s = math.sin(at.angle);
    final plane = height * w;
    for (var y = 0; y < height; y++) {
      final v = ((y + 0.5) / height - 0.5) * at.height;
      for (var x = 0; x < w; x++) {
        final u = ((x + 0.5) / w - 0.5) * at.width;
        get.at(at.x + u * c - v * s, at.y + u * s + v * c);
        final i = y * w + x;
        out[i] = get.b / 127.5 - 1;
        out[plane + i] = get.g / 127.5 - 1;
        out[2 * plane + i] = get.r / 127.5 - 1;
      }
    }
    return TextLine(out, w);
  }
}

/// Reads colours between pixels. When the picture gets much smaller, it takes
/// the mean of several places, so thin strokes don't vanish.
class _Shrunk {
  _Shrunk(this.p, double k) : _n = k < 1.5 ? 1 : math.min(4, k.round()) {
    _step = k / _n;
    _first = -k / 2 + _step / 2;
  }

  final Pixels p;
  final int _n;
  late final double _step;
  late final double _first;
  double r = 0;
  double g = 0;
  double b = 0;

  void at(double x, double y) {
    r = g = b = 0;
    if (_n == 1) return _add(x, y, 1);
    final part = 1 / (_n * _n);
    for (var j = 0; j < _n; j++) {
      for (var i = 0; i < _n; i++) {
        _add(x + _first + i * _step, y + _first + j * _step, part);
      }
    }
  }

  void _add(double x, double y, double part) {
    final px = (x - 0.5).clamp(0.0, p.width - 1.0);
    final py = (y - 0.5).clamp(0.0, p.height - 1.0);
    final x0 = px.toInt();
    final y0 = py.toInt();
    final x1 = x0 + 1 < p.width ? x0 + 1 : x0;
    final y1 = y0 + 1 < p.height ? y0 + 1 : y0;
    final fx = px - x0;
    final fy = py - y0;
    _mix((y0 * p.width + x0) * 4, (1 - fx) * (1 - fy) * part);
    _mix((y0 * p.width + x1) * 4, fx * (1 - fy) * part);
    _mix((y1 * p.width + x0) * 4, (1 - fx) * fy * part);
    _mix((y1 * p.width + x1) * 4, fx * fy * part);
  }

  void _mix(int i, double part) {
    r += p.rgba[i] * part;
    g += p.rgba[i + 1] * part;
    b += p.rgba[i + 2] * part;
  }
}
