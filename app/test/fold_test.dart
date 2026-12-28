import 'package:calolens/core/theme.dart';
import 'package:calolens/widgets/common.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:calolens/widgets/fold.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _frame = Duration(milliseconds: 16);

/// The heights of [what] in each frame until it rests.
Future<List<double>> _heights(WidgetTester t, Finder what) async {
  final all = [t.getSize(what).height];
  for (var i = 0; i < 90 && t.binding.hasScheduledFrame; i++) {
    await t.pump(_frame);
    all.add(t.getSize(what).height);
  }
  return all;
}

double _biggestStep(List<double> all) =>
    [for (var i = 1; i < all.length; i++) (all[i] - all[i - 1]).abs()]
        .reduce((a, b) => a > b ? a : b);

void main() {
  Widget page(Widget child) => MaterialApp(
    theme: appTheme,
    home: Scaffold(
      body: Align(alignment: Alignment.topCenter, child: child),
    ),
  );
  Widget fold({required bool open}) => page(
    Fold(
      child: open ? const SizedBox(height: 300, child: Text('inside')) : null,
    ),
  );

  testWidgets('a fold opens and closes in small steps', (t) async {
    final box = find.byType(Fold);
    await t.pumpWidget(fold(open: false));
    expect(t.getSize(box).height, 0);

    await t.pumpWidget(fold(open: true));
    var steps = await _heights(t, box);
    expect(steps.first, 0);
    expect(steps.last, 300);
    expect(steps[2], lessThan(30), reason: 'It starts softly');
    expect(_biggestStep(steps), lessThan(50));
    expect(steps.length, lessThan(50), reason: 'Within 0.8 seconds');

    await t.pumpWidget(fold(open: false));
    expect(find.text('inside'), findsOne, reason: 'It leaves with the fold');
    steps = await _heights(t, box);
    expect(steps.first, 300);
    expect(steps.last, 0);
    expect(_biggestStep(steps), lessThan(50));
    expect(find.text('inside'), findsNothing);
  });

  testWidgets('a fold turns round where it is', (t) async {
    final box = find.byType(Fold);
    await t.pumpWidget(fold(open: false));
    await t.pumpWidget(fold(open: true));
    for (var i = 0; i < 8; i++) {
      await t.pump(_frame);
    }
    final half = t.getSize(box).height;
    expect(half, inExclusiveRange(60, 280));
    await t.pumpWidget(fold(open: false));
    final steps = await _heights(t, box);
    expect(steps.first, closeTo(half, 1));
    expect(_biggestStep(steps), lessThan(50));
    expect(steps.last, 0);
  });

  testWidgets('without animations a fold changes at once', (t) async {
    Widget still({required bool open}) => MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          child: Fold(child: open ? const SizedBox(height: 90) : null),
        ),
      ),
    );
    await t.pumpWidget(still(open: false));
    await t.pumpWidget(still(open: true));
    expect(t.getSize(find.byType(Fold)).height, 90);
    await t.pumpWidget(still(open: false));
    expect(t.getSize(find.byType(Fold)).height, 0);
    await t.pump();
    expect(t.takeException(), isNull);
  });

  group('a row that opens', () {
    var open = false;
    setUp(() => open = false);

    Widget rows({double above = 0, double inside = 200}) => MaterialApp(
      theme: appTheme,
      home: Scaffold(
        body: StatefulBuilder(
          builder: (_, setState) => PageBody(
            children: [
              SizedBox(height: above),
              AccordionRow(
                title: 'Breakfast',
                note: 'Puttu, whey',
                open: open,
                onToggle: () => setState(() => open = !open),
                child: SizedBox(height: inside, child: const Text('inside')),
              ),
            ],
          ),
        ),
      ),
    );

    testWidgets('moves its title without a jump', (t) async {
      await t.pumpWidget(rows());
      final title = find.text('Breakfast');
      for (var turn = 0; turn < 2; turn++) {
        await t.tap(title);
        await t.pump();
        var last = t.getTopLeft(title).dy;
        while (t.binding.hasScheduledFrame) {
          await t.pump(_frame);
          final now = t.getTopLeft(title).dy;
          expect((now - last).abs(), lessThan(4));
          last = now;
        }
      }
      expect(find.text('Puttu, whey'), findsOne);
    });

    testWidgets('below the edge pulls the page up with it', (t) async {
      await t.pumpWidget(rows(above: 480));
      await t.tap(find.text('Breakfast'));
      await t.pumpAndSettle();
      expect(t.getRect(find.text('inside')).top, lessThan(600 - 180));
      expect(t.getRect(find.byType(AccordionRow)).bottom, lessThan(600));
    });

    testWidgets('keeps its title on the page when it is long', (t) async {
      await t.pumpWidget(rows(above: 480, inside: 900));
      await t.tap(find.text('Breakfast'));
      await t.pumpAndSettle();
      final top = t.getRect(find.byType(AccordionRow)).top;
      expect(top, inInclusiveRange(0, 40));
    });

    testWidgets('leaves the page alone when a finger moves it', (t) async {
      await t.pumpWidget(rows(above: 480, inside: 900));
      await t.tap(find.text('Breakfast'));
      for (var i = 0; i < 8; i++) {
        await t.pump(_frame);
      }
      await t.drag(find.byType(ListView), const Offset(0, 200));
      await t.pumpAndSettle();
      expect(t.getRect(find.byType(AccordionRow)).top, greaterThan(150));
    });

    testWidgets('stands still where there is room', (t) async {
      await t.pumpWidget(rows());
      final top = t.getRect(find.byType(AccordionRow)).top;
      await t.tap(find.text('Breakfast'));
      await t.pumpAndSettle();
      expect(t.getRect(find.byType(AccordionRow)).top, top);
    });
  });
}
