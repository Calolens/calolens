import 'package:calolens/core/icons.dart';
import 'package:calolens/core/theme.dart';
import 'package:calolens/widgets/grow.dart';
import 'package:calolens/widgets/pill_label.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> pill(WidgetTester t, double width, {bool busy = false}) =>
      t.pumpWidget(
        MaterialApp(
          theme: appTheme,
          home: Center(
            child: SizedBox(
              width: width,
              // Some pages give two pills the same height.
              child: IntrinsicHeight(
                child: FilledButton(
                  onPressed: () {},
                  child: PillLabel(
                    AppIcons.check,
                    'Save the whole meal',
                    busy: busy,
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  testWidgets('a pill drops its sign when its words need two lines', (t) async {
    final sign = find.byType(Icon), words = find.text('Save the whole meal');
    await pill(t, 600);
    expect(sign, paints..paragraph());
    expect(t.getRect(sign).right, lessThan(t.getRect(words).left));
    final oneLine = t.getSize(words).height;

    await pill(t, 320);
    expect(t.getSize(words).height, greaterThan(oneLine));
    expect(find.byType(PillLabel), paintsExactlyCountTimes(#drawParagraph, 1));
    expect(t.getCenter(words).dx, t.getCenter(find.byType(FilledButton)).dx);

    // What turns while the app works always stays.
    await pill(t, 320, busy: true);
    expect(
      t.getRect(find.byType(CircularProgressIndicator)).right,
      lessThan(t.getRect(words).left),
    );
  });

  testWidgets('without animations a part has its new size at once', (t) async {
    Widget page(double height) => MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child: Center(
        child: Grow(child: SizedBox(width: 50, height: height)),
      ),
    );
    await t.pumpWidget(page(10));
    await t.pumpWidget(page(90));
    expect(t.getSize(find.byType(Grow)).height, 90);
    expect(t.takeException(), isNull);
  });
}
