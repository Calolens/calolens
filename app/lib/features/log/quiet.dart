import 'dart:math' as math;

/// What to do with the microphone.
enum Listening {
  goOn,

  /// The person spoke and is quiet now.
  done,

  /// Nobody said anything in a quiet room.
  nobody,
}

/// Hears when someone has finished speaking.
///
/// It compares each moment with the quietest and the loudest ones of the same
/// recording, so that it works beside a fan as well as in a silent room. When
/// it cannot tell the voice from the noise it never stops, and the button
/// does.
class QuietJudge {
  /// How often the loudness is told.
  static const every = Duration(milliseconds: 90);

  static const _pause = 22; // about 2 seconds
  static const _waits = 88; // about 8 seconds

  final _all = <double>[];
  int _told = 0;

  void reset() {
    _all.clear();
    _told = 0;
  }

  /// [decibels] is 0 for the loudest sound that fits, and lower for the rest.
  Listening hear(double decibels) {
    _told++;
    // Nothing at all: the microphone has not started yet, or it cuts out
    // everything that is not a voice.
    final nothing = !decibels.isFinite || decibels < -70;
    if (!nothing || _all.isNotEmpty) _all.add(nothing ? -70 : decibels);
    final n = _all.length;
    if (n < _pause) {
      return _told >= _waits ? Listening.nobody : Listening.goOn;
    }
    final sorted = [..._all]..sort();
    double part(double share) => sorted[((n - 1) * share).round()];
    final floor = part(0.06), top = part(0.95), range = top - floor;
    if (range < 12) {
      return _told >= _waits && top < -35 ? Listening.nobody : Listening.goOn;
    }
    final loud = floor + math.max(8, range * 0.45);
    // One click of a spoon is no speech, and does not count as going on.
    if (_all.where((v) => v > loud).length < 4) {
      return _told >= _waits && top < -35 ? Listening.nobody : Listening.goOn;
    }
    final late = _all.skip(n - _pause).where((v) => v > loud).length;
    return late < 2 ? Listening.done : Listening.goOn;
  }
}
