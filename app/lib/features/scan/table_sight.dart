import 'dart:math' as math;

import 'package:food_core/food_core.dart';

import 'text_finder.dart';

/// Where a nutrition table is on a picture while it is still being read.
class TableSight {
  const TableSight(this.width, this.height, this.frame, this.rows);

  /// The size of the picture that the places are measured on.
  final int width;
  final int height;

  /// Around the whole table. Its angle is never steeper than 45 degrees.
  final TextPlace frame;

  /// What was read so far, from the top.
  final List<TextPlace> rows;

  /// Looks for the table in the [text] read so far and the places [waiting].
  static TableSight? of(
    Pixels photo,
    List<PrintedText> text,
    Iterable<TextPlace> waiting,
  ) {
    final seen = seenTable(text, [
      for (final p in waiting)
        PrintedText(
          '',
          x: p.x,
          y: p.y,
          width: p.width,
          height: p.height,
          angle: p.angle,
        ),
    ]);
    if (seen == null) return null;
    final f = seen.frame;
    return TableSight(
      photo.width,
      photo.height,
      TextPlace(f.x, f.y, f.width, f.height, f.angle),
      [
        for (final t in seen.rows)
          TextPlace(t.x, t.y, t.width, t.height, t.angle),
      ],
    );
  }

  /// The same places before the picture was [Pixels.turned].
  TableSight turnedBack() => TableSight(height, width, _level(_back(frame)), [
    for (final r in rows) _back(r),
  ]);

  TextPlace _back(TextPlace p) =>
      TextPlace(height - p.y, p.x, p.width, p.height, p.angle + math.pi / 2);

  static TextPlace _level(TextPlace p) {
    var TextPlace(:width, :height, :angle) = p;
    while (angle > math.pi / 4) {
      angle -= math.pi / 2;
      (width, height) = (height, width);
    }
    return TextPlace(p.x, p.y, width, height, angle);
  }
}
