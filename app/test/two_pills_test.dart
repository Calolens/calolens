import 'package:calolens/core/theme.dart';
import 'package:calolens/core/icons.dart';
import 'package:calolens/widgets/pill_label.dart';
import 'package:calolens/widgets/two_pills.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_harness.dart';

void main() {
  setUpAll(App.loadFont);

  Future<void> show(WidgetTester t, String first, String second) =>
      t.pumpWidget(
        MaterialApp(
          theme: appTheme,
          home: Scaffold(
            body: Center(
              child: SizedBox(
                // A phone 320 wide, without its margins.
                width: 284,
                child: TwoPills(
                  FilledButton(onPressed: () {}, child: Text(first)),
                  OutlinedButton(
                    onPressed: () {},
                    child: PillLabel(AppIcons.keyboard, second),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  testWidgets('short words share the width', (t) async {
    await show(t, 'Done', 'Type');
    final done = t.getRect(find.byType(FilledButton));
    final type = t.getRect(find.byType(OutlinedButton));
    expect(done.width, moreOrLessEquals(type.width, epsilon: 1));
    expect(done.left, greaterThan(type.right));
    expect(done.height, type.height);
  });

  testWidgets('a long word is never broken', (t) async {
    await show(t, 'Understanding', 'Type instead');
    final words = t.renderObject<RenderParagraph>(find.text('Understanding'));
    expect(
      words.size.width,
      greaterThanOrEqualTo(words.getMinIntrinsicWidth(double.infinity)),
    );
    expect(t.getSize(find.byType(FilledButton)).width, greaterThan(140));
    expect(t.takeException(), isNull);
  });
}
