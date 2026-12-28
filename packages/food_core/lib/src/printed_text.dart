import 'dart:math' as math;

import 'package:meta/meta.dart';

/// One piece of text on a photo of a packet, usually a word or a line.
@immutable
class PrintedText {
  const PrintedText(
    this.text, {
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.angle = 0,
    this.score = 1,
    this.at = const [],
  });

  factory PrintedText.fromJson(Map<String, Object?> j) => PrintedText(
    j['t']! as String,
    x: (j['x']! as num).toDouble(),
    y: (j['y']! as num).toDouble(),
    width: (j['w']! as num).toDouble(),
    height: (j['h']! as num).toDouble(),
    angle: (j['a']! as num).toDouble(),
    score: (j['s']! as num).toDouble(),
    at: [for (final v in j['p']! as List<Object?>) (v! as num).toDouble()],
  );

  final String text;

  /// The middle, in pixels.
  final double x;
  final double y;

  /// The length along the line of text, and the size across it.
  final double width;
  final double height;

  /// How far the line leans, in radians. Positive runs downhill.
  final double angle;

  /// How sure the reader is, from 0 to 1. This is the weakest character.
  final double score;

  /// Where each character of [text] stands along the line, from 0 to 1.
  final List<double> at;

  /// The same text seen after the photo was turned by -[by] around 0, 0.
  PrintedText turned(double by) {
    final c = math.cos(by);
    final s = math.sin(by);
    return PrintedText(
      text,
      x: x * c + y * s,
      y: y * c - x * s,
      width: width,
      height: height,
      angle: angle - by,
      score: score,
      at: at,
    );
  }

  PrintedText movedBy(double dx, double dy) => PrintedText(
    text,
    x: x + dx,
    y: y + dy,
    width: width,
    height: height,
    angle: angle,
    score: score,
    at: at,
  );

  /// A part of the text as a piece of its own.
  PrintedText part(int from, int to) {
    if (at.length != text.length || from >= to) return this;
    final half = to - from > 1 ? 0.0 : 0.5 / text.length;
    final a = math.max(0, at[from] - half);
    final b = math.min(1, at[to - 1] + half);
    final middle = ((a + b) / 2 - 0.5) * width;
    final long = math.max((b - a).toDouble(), 1e-6);
    return PrintedText(
      text.substring(from, to),
      x: x + middle * math.cos(angle),
      y: y + middle * math.sin(angle),
      width: long * width,
      height: height,
      angle: angle,
      score: score,
      at: [for (var i = from; i < to; i++) (at[i] - a) / long],
    );
  }

  Map<String, Object?> toJson() => {
    't': text,
    'x': _round(x),
    'y': _round(y),
    'w': _round(width),
    'h': _round(height),
    'a': _round(angle, 1000),
    's': _round(score, 1000),
    'p': [for (final v in at) _round(v, 1000)],
  };

  static double _round(double v, [int k = 10]) => (v * k).round() / k;

  @override
  String toString() => '$text @${x.round()},${y.round()}';
}
