import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_litert/flutter_litert.dart';
import 'package:food_core/food_core.dart';

import 'label_reader.dart';
import 'text_finder.dart';

/// The size of the square that the finder looks at.
const finderSide = 960;

/// How much of a line the reader sees at once.
const readerWidth = 320;

/// Finds and reads the text on a photo, on this phone only.
///
/// Both models are PP-OCRv6 tiny (Apache-2.0). `tools/text_reader` makes the
/// files in `assets/text_reader`.
class TextEngine {
  TextEngine(Uint8List finder, Uint8List reader, String letters, {int? threads})
    : _letters = letters.split('\n') {
    // One core stays free, so the screen keeps moving.
    threads ??= (Platform.numberOfProcessors - 1).clamp(1, 4);
    _finder = _Net(finder, threads);
    _reader = _Net(reader, threads);
  }

  final List<String> _letters;
  late final _Net _finder;
  late final _Net _reader;

  void close() {
    _finder.close();
    _reader.close();
  }

  /// Reads the nutrition table on the photo. When the table is only a small
  /// part of a large photo, it looks a second time from closer.
  (LabelReading, List<PrintedText>) readLabel(Pixels photo) {
    final (_, reading, text) = _label(photo);
    return (reading, text);
  }

  /// As [readLabel], with the part of the photo that shows the table.
  LabelLook readTable(Pixels photo) {
    final (upright, reading, text) = _label(photo);
    if (reading.isEmpty) return LabelLook(reading);
    final area = labelArea(text);
    final part = area == null
        ? null
        : _part(upright, area.left, area.top, area.right, area.bottom);
    return LabelLook(reading, table: part?.$1 ?? upright);
  }

  (Pixels, LabelReading, List<PrintedText>) _label(Pixels photo) {
    final (upright, text) = _upright(photo);
    var best = LabelReading.of(text);
    var bestText = text;
    if (best.isClear) return (upright, best, text);
    for (final part in _closer(upright, text)) {
      final near = _readAll(part.$1, find(part.$1));
      final moved = [for (final t in near) t.movedBy(part.$2, part.$3)];
      final reading = LabelReading.of(moved);
      if (reading.worth > best.worth) {
        best = reading;
        bestText = moved;
      }
    }
    return (upright, best, bestText);
  }

  static (Pixels, double, double)? _part(
    Pixels photo,
    double left,
    double top,
    double right,
    double bottom,
  ) {
    final x = left.clamp(0, photo.width - 1).floor();
    final y = top.clamp(0, photo.height - 1).floor();
    final w = (right - x).clamp(1, photo.width - x).floor();
    final h = (bottom - y).clamp(1, photo.height - y).floor();
    return math.min(w, h) < 48
        ? null
        : (photo.cut(x, y, w, h), x.toDouble(), y.toDouble());
  }

  /// The parts of the photo that are worth a closer look.
  Iterable<(Pixels, double, double)> _closer(
    Pixels photo,
    List<PrintedText> text,
  ) sync* {
    final now = math.max(photo.width, photo.height);
    if (now < finderSide * 1.2) return;
    final area = labelArea(text);
    final all = area == null
        // Nothing could be read: the four quarters, with some overlap.
        ? [
            for (final y in [0.0, 0.4])
              for (final x in [0.0, 0.4])
                (
                  x * photo.width,
                  y * photo.height,
                  (x + 0.6) * photo.width,
                  (y + 0.6) * photo.height,
                ),
          ]
        : [(area.left, area.top, area.right, area.bottom)];
    for (final (l, t, r, b) in all) {
      final part = _part(photo, l, t, r, b);
      if (part == null) continue;
      if (math.max(part.$1.width, part.$1.height) > now * 0.8) continue;
      yield part;
    }
  }

  /// All text on the photo.
  List<PrintedText> read(Pixels photo) => _upright(photo).$2;

  /// Turns a photo that was taken sideways, and reads it.
  (Pixels, List<PrintedText>) _upright(Pixels photo) {
    final places = find(photo);
    // A photo taken sideways: nearly all lines stand upright.
    final tall = places.where((p) => p.height > p.width * 1.5).length;
    if (tall > 4 && tall * 2 > places.length) {
      final left = photo.turned();
      final a = _readAll(left, find(left));
      final half = left.turned();
      final right = half.turned();
      final b = _readAll(right, find(right));
      return _sureness(a) >= _sureness(b) ? (left, a) : (right, b);
    }
    return (photo, _readAll(photo, places));
  }

  static double _sureness(List<PrintedText> all) =>
      all.fold(0, (sum, t) => sum + t.score * t.text.length);

  List<TextPlace> find(Pixels photo) {
    final (input, k) = finderInput(photo, finderSide);
    return [
      for (final p in placesOf(_finder.run(input), finderSide)) p.scaled(k),
    ];
  }

  List<PrintedText> _readAll(Pixels photo, List<TextPlace> places) => [
    for (final p in places)
      if (p.width > p.height * 0.4) ?_readOne(photo, p),
  ];

  PrintedText? _readOne(Pixels photo, TextPlace at) {
    var (text, score, places) = decode(TextLine.cut(photo, at));
    // Packets use narrow letters, and lines that nearly touch. A second look,
    // wider or closer, helps where the first was not sure.
    for (final (stretch, height) in const [
      (1.3, 0.92),
      (1.0, 0.82),
      (1.6, 0.86),
    ]) {
      if (score > 0.93) break;
      final again = decode(
        TextLine.cut(
          photo,
          TextPlace(
            at.x,
            at.y,
            at.width - at.height * (1 - height),
            at.height * height,
            at.angle,
          ),
          stretch: stretch,
        ),
      );
      if (again.$1.isNotEmpty && (text.isEmpty || again.$2 > score)) {
        (text, score, places) = again;
      }
    }
    if (text.isEmpty) return null;
    return PrintedText(
      text,
      x: at.x,
      y: at.y,
      width: at.width,
      height: at.height,
      angle: at.angle,
      score: score,
      at: places,
    );
  }

  /// Reads one line. A long one goes through in windows that overlap, and
  /// only the middle of each window counts.
  (String, double, List<double>) decode(TextLine line) {
    const overlap = 64;
    const stride = 8;
    final text = StringBuffer();
    final at = <double>[];
    var weakest = 1.0;
    var last = 0;
    for (var from = 0; ; from += readerWidth - overlap) {
      final end = from + readerWidth >= line.width;
      final out = _reader.run(_window(line, from));
      final steps = readerWidth ~/ stride;
      final kinds = out.length ~/ steps;
      final first = from == 0 ? 0 : overlap ~/ 2 ~/ stride;
      final until = end ? steps : steps - overlap ~/ 2 ~/ stride;
      for (var t = first; t < until; t++) {
        var best = 0;
        var chance = out[t * kinds];
        for (var i = 1; i < kinds; i++) {
          if (out[t * kinds + i] > chance) {
            chance = out[t * kinds + i];
            best = i;
          }
        }
        if (best != 0 && best != last) {
          final x = (from + (t + 0.5) * stride) / line.width;
          if (x <= 1.05) {
            text.write(_letters[best]);
            at.add(math.min(1, x));
            weakest = math.min(weakest, chance);
          }
        }
        last = best;
      }
      if (end) break;
    }
    return (text.toString(), weakest, at);
  }

  Float32List _window(TextLine line, int from) {
    const h = TextLine.height;
    final out = Float32List(3 * h * readerWidth);
    final n = math.min(readerWidth, line.width - from);
    for (var c = 0; c < 3; c++) {
      for (var y = 0; y < h; y++) {
        final src = (c * h + y) * line.width + from;
        out.setRange(
          (c * h + y) * readerWidth,
          (c * h + y) * readerWidth + n,
          line.data,
          src,
        );
      }
    }
    return out;
  }
}

class _Net {
  _Net(Uint8List model, int threads) {
    _fast = XNNPackDelegate(
      options: XNNPackDelegateOptions(numThreads: threads),
    );
    final options = InterpreterOptions()
      ..threads = threads
      ..addDelegate(_fast);
    _net = Interpreter.fromBuffer(model, options: options)..allocateTensors();
  }

  late final XNNPackDelegate _fast;
  late final Interpreter _net;

  Float32List run(Float32List input) {
    _net.getInputTensor(0).data = Uint8List.sublistView(input);
    _net.invoke();
    return Float32List.sublistView(
      Uint8List.fromList(_net.getOutputTensor(0).data),
    );
  }

  void close() {
    _net.close();
    _fast.delete();
  }
}
