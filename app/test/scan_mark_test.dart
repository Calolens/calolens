import 'dart:ui' as ui;

import 'package:calolens/core/theme.dart';
import 'package:calolens/features/scan/scan_mark.dart';
import 'package:calolens/features/scan/table_sight.dart';
import 'package:calolens/features/scan/text_finder.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

/// Three rows on a picture of 600 by 800, shown at half its size.
final _rows = [
  for (var i = 0; i < 3; i++) TextPlace(300, 300 + i * 100.0, 200, 40, 0),
];

TableSight _sight(int rows, {double down = 0}) =>
    TableSight(600, 800, TextPlace(300, 400 + down, 300, 300, 0), [
      for (final r in _rows.take(rows))
        TextPlace(r.x, r.y + down, r.width, r.height, r.angle),
    ]);

void main() {
  final key = GlobalKey();
  late ValueNotifier<TableProgress?> progress;

  Future<void> show(WidgetTester t, {bool still = false}) async {
    t.view
      ..physicalSize = const Size(300, 400)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    progress = ValueNotifier(null);
    addTearDown(progress.dispose);
    await t.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: still),
        child: RepaintBoundary(
          key: key,
          child: ColoredBox(
            color: const Color(0xFFFF0000),
            child: ScanMark(
              progress: progress,
              video: const Rect.fromLTWH(0, 0, 300, 400),
            ),
          ),
        ),
      ),
    );
  }

  Future<Color Function(int, int)> colours(WidgetTester t) async {
    final box = key.currentContext!.findRenderObject()!;
    late ByteData data;
    await t.runAsync(() async {
      final image = await (box as RenderRepaintBoundary).toImage();
      data = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
      image.dispose();
    });
    return (x, y) {
      final i = (y * 300 + x) * 4;
      return Color.fromARGB(
        255,
        data.getUint8(i),
        data.getUint8(i + 1),
        data.getUint8(i + 2),
      );
    };
  }

  /// How yellow a row is, from 0 to 1. The page below it is red.
  Future<List<double>> yellow(WidgetTester t, {int down = 0}) async {
    final at = await colours(t);
    return [
      for (final y in [150, 200, 250]) at(150, y + down).g / Hue.yellow.g,
    ];
  }

  Matcher near(List<double> all) => pairwiseCompare<double, double>(
    all,
    (want, got) => (want - got).abs() < 0.02,
    'about',
  );

  testWidgets('the corners close around the table, and go back', (t) async {
    await show(t);
    // The left edge of the table, between two rows.
    Future<bool> border() async => (await colours(t))(75, 200).r < 0.5;
    expect(await border(), isFalse);
    progress.value = TableProgress(_sight(1));
    await t.pump();
    await t.pump(const Duration(milliseconds: 100));
    expect(await border(), isFalse, reason: 'on their way');
    await t.pumpAndSettle();
    expect(await border(), isTrue);
    progress.value = null;
    await t.pumpAndSettle();
    expect(await border(), isFalse);
    expect(await yellow(t), near([0, 0, 0]));
  });

  testWidgets('a row lights up only once it was read', (t) async {
    await show(t);
    progress.value = TableProgress(_sight(1));
    await t.pumpAndSettle();
    expect(await yellow(t), near([0.35, 0, 0]));
    progress.value = TableProgress(_sight(2));
    await t.pump();
    await t.pump(const Duration(milliseconds: 100));
    final [first, second, _] = await yellow(t);
    expect(first, closeTo(0.35, 0.02), reason: 'stays');
    expect(second, inExclusiveRange(0.05, 0.34), reason: 'comes');
    await t.pumpAndSettle();
    expect(await yellow(t), near([0.35, 0.35, 0]));
  });

  testWidgets('another picture makes it stronger and never weaker', (t) async {
    await show(t);
    progress.value = TableProgress(_sight(1), before: _sight(3), looks: 1);
    await t.pumpAndSettle();
    expect(await yellow(t), near([0.475, 0.35, 0.35]));
    // The packet moved, and so do the rows that were read before.
    progress.value = TableProgress(
      _sight(1, down: 40),
      before: _sight(3),
      looks: 1,
    );
    await t.pumpAndSettle();
    expect(await yellow(t, down: 20), near([0.475, 0.35, 0.35]));
    expect(TableProgress.strength(9), 0.6);
  });

  testWidgets('with less motion it is simply there', (t) async {
    await show(t, still: true);
    progress.value = TableProgress(_sight(3));
    await t.pump();
    expect(await yellow(t), near([0.35, 0.35, 0.35]));
    expect((await colours(t))(75, 200).r, lessThan(0.5));
  });

  test('a table that was read sideways is marked where it is shown', () {
    final photo = Pixels(Uint8List(8 * 6 * 4), 8, 6);
    final turned = photo.turned();
    PrintedText at(String text, double x, double y) =>
        PrintedText(text, x: x, y: y, width: 2, height: 1);
    final back = TableSight.of(turned, [
      at('Protein', 2, 1),
      at('Fat', 2, 3),
      at('5 g', 5, 3),
    ], const [])!.turnedBack();
    expect((back.width, back.height), (8, 6));
    // Its first line runs up along the right edge of the photo.
    expect((back.rows.first.x, back.rows.first.y), (7, 2));
    expect(back.frame.angle, closeTo(0, 1e-9));
    expect(back.frame.width, lessThan(back.frame.height * 2));
  });
}
