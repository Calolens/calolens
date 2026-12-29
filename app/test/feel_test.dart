import 'package:calolens/core/feel.dart';
import 'package:calolens/features/trends/charts.dart';
import 'package:calolens/l10n/app_localizations.dart';
import 'package:calolens/widgets/controls.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const phone = MethodChannel('app.calolens/phone');
  late List<List<Object?>> played;
  late List<Object?> system;

  /// [own] says whether the phone can play the notes.
  void listen(WidgetTester t, {bool own = true}) {
    played = [];
    system = [];
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(phone, (c) async {
      played.add(c.arguments as List<Object?>);
      return own;
    });
    m.setMockMethodCallHandler(SystemChannels.platform, (c) async {
      if (c.method == 'HapticFeedback.vibrate') system.add(c.arguments);
      return null;
    });
    addTearDown(() {
      m.setMockMethodCallHandler(phone, null);
      m.setMockMethodCallHandler(SystemChannels.platform, null);
    });
  }

  final all = <String, void Function()>{
    'turn': Feel.turn,
    'press': Feel.press,
    'lift': Feel.lift,
    'select': Feel.select,
    'more': () => Feel.step(up: true),
    'less': () => Feel.step(up: false),
    'end': Feel.end,
    'spin': Feel.spin,
    'low day': () => Feel.level(0.1),
    'high day': () => Feel.level(1),
    'add': Feel.add,
    'takeOut': Feel.takeOut,
    'armed': Feel.armed,
    'listen': Feel.listen,
    'heard': Feel.heard,
    'found': Feel.found,
    'success': Feel.success,
    'gone': Feel.gone,
    'back': Feel.back,
    'stop': Feel.stop,
    'cheer': Feel.cheer,
    'open': Feel.open,
    for (var i = 0; i < 3; i++) 'land $i': () => Feel.land(i),
    'soft plop': () => Feel.plop(0.1),
    'deep plop': () => Feel.plop(1),
    'first food': () => Feel.pile(0),
    'fourth food': () => Feel.pile(3),
    'arrive': Feel.arrive,
  };

  testWidgets('each kind of action feels different', (t) async {
    listen(t);
    for (final f in all.values) {
      f();
    }
    await t.pump();
    expect(played, hasLength(all.length));
    expect({for (final p in played) '$p'}, hasLength(all.length));
    expect(system, isEmpty);
    // What Android accepts.
    for (final note in played.expand((p) => p).cast<List<Object?>>()) {
      expect(Note.values.map((n) => n.name), contains(note[0]));
      expect(note[1], allOf(greaterThan(0), lessThanOrEqualTo(1)));
      expect(note[2], greaterThanOrEqualTo(0));
    }
  });

  testWidgets('a fast pull at a ruler does not buzz', (t) async {
    listen(t);
    Future<void> pause() => t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await pause();
    for (var i = 0; i < 20; i++) {
      Feel.notch(i / 20);
    }
    await t.pump();
    expect(played, hasLength(1));
    // Higher on the ruler is a higher and stronger note.
    await pause();
    Feel.notch(1);
    await t.pump();
    expect(played.last, [
      ['tick', 0.6, 0],
    ]);
  });

  testWidgets('a value outside of the chart is still a note', (t) async {
    listen(t);
    Feel.level(1.4);
    Feel.level(-1);
    await t.pump();
    expect(played, [
      [
        ['tick', 0.8, 0],
      ],
      [
        ['low', 0.3, 0],
      ],
    ]);
  });

  testWidgets('another phone uses its own feedback', (t) async {
    listen(t, own: false);
    Feel.success();
    Feel.stop();
    await t.pump();
    expect(system, [
      'HapticFeedbackType.successNotification',
      'HapticFeedbackType.errorNotification',
    ]);
    // Decoration only: nothing in its place.
    Feel.cheer();
    await t.pump();
    expect(system, hasLength(2));
  });

  testWidgets('a held button knocks once where it ends', (t) async {
    listen(t);
    var n = 0;
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HoldButton(
            icon: Icons.add,
            label: 'More',
            onStep: () {
              if (n == 3) return false;
              n++;
              Feel.step(up: true);
              return true;
            },
          ),
        ),
      ),
    );
    final hold = await t.startGesture(t.getCenter(find.byType(HoldButton)));
    await t.pump(const Duration(milliseconds: 600));
    for (var i = 0; i < 9; i++) {
      await t.pump(const Duration(milliseconds: 110));
    }
    await hold.up();
    await t.pump();
    expect(n, 3);
    expect(
      [for (final p in played) (p.first! as List).first],
      ['tick', 'tick', 'tick', 'thud'],
    );
  });

  testWidgets('a finger on a chart feels each day once', (t) async {
    listen(t);
    int? picked;
    await t.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: StatefulBuilder(
            builder: (_, set) => DayBars(
              days: [for (var i = 1; i < 8; i++) DateTime(2026, 1, i)],
              values: const [500, null, null, null, null, null, 2000],
              words: 'Week',
              valueWords: (i) => '$i',
              picked: picked,
              onPick: (i) => set(() => picked = i),
            ),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    final box = t.getRect(find.byType(DayBars));
    final finger = await t.startGesture(box.centerLeft + const Offset(20, 0));
    // Many moves before the next frame.
    for (var x = 24.0; x < box.width - 10; x += 4) {
      await finger.moveTo(box.centerLeft + Offset(x, 0));
    }
    await finger.up();
    await t.pumpAndSettle();
    expect(picked, 6);
    final notes = [for (final p in played) (p.first! as List).first];
    expect(notes, ['low', 'low', 'low', 'low', 'low', 'low', 'tick']);
  });
}
