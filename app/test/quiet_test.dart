import 'package:calolens/features/log/quiet.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// The first answer other than going on, and after how many parts.
  (Listening, int) run(List<double> levels) {
    final judge = QuietJudge();
    for (final (i, v) in levels.indexed) {
      final said = judge.hear(v);
      if (said != Listening.goOn) return (said, i + 1);
    }
    return (Listening.goOn, levels.length);
  }

  List<double> part(double db, int n) => [
    for (var i = 0; i < n; i++) db + (i.isEven ? 1 : -1),
  ];

  test('stops about two seconds after the last word', () {
    for (final (room, voice) in [(-55.0, -12.0), (-32.0, -10.0)]) {
      final (said, at) = run([
        ...part(room, 8),
        ...part(voice, 20),
        ...part(room, 60),
      ]);
      expect(said, Listening.done);
      expect(at - 28, inInclusiveRange(18, 24));
    }
  });

  test('speaking at once, and a microphone that cuts out the silence', () {
    final (said, at) = run([...part(-14, 25), ...part(-160, 60)]);
    expect(said, Listening.done);
    expect(at - 25, inInclusiveRange(18, 24));
  });

  test('a breath does not end it, and neither does a spoon', () {
    expect(
      run([
        ...part(-50, 10),
        ...part(-14, 12),
        ...part(-50, 15),
        ...part(-14, 12),
        ...part(-50, 10),
      ]).$1,
      Listening.goOn,
    );
    expect(run([...part(-50, 20), -8, ...part(-50, 40)]).$1, Listening.goOn);
  });

  test('nobody spoke, or the microphone gave nothing', () {
    expect(run(part(-55, 100)), (Listening.nobody, 88));
    expect(run(part(-160, 100)), (Listening.nobody, 88));
  });

  test('a loud room without a clear voice waits for the button', () {
    expect(run(part(-18, 300)).$1, Listening.goOn);
  });
}
