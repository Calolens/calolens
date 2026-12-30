import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// One short touch. They differ in pitch, from the deepest to the highest,
/// and the last two slide between them.
enum Note { thud, low, click, tick, rise, fall }

/// Touch feedback. Each kind of action has its own pattern, so that a hand
/// learns what happened: up is higher than down, good news rises, something
/// that goes away falls. Plain navigation stays silent. See DESIGN.md.
///
/// Android plays the notes when the phone's motor knows them all. A Samsung
/// phone gets short pulses in their place, see Pulses.kt. Any other phone gets
/// the nearest feedback of its own. The phone's setting for touch feedback
/// always counts.
abstract final class Feel {
  static const _phone = MethodChannel('app.calolens/phone');

  /// The app went to another tab.
  static void turn() =>
      _play([(Note.tick, 0.3, 0)], HapticFeedback.selectionClick);

  /// The main button was pressed.
  static void press() =>
      _play([(Note.click, 0.5, 0)], HapticFeedback.lightImpact);

  /// The Log button was held, and its choices rise above it.
  static void lift() =>
      _play([(Note.rise, 0.45, 0)], HapticFeedback.mediumImpact);

  /// The rest between two sets is over.
  static void rested() => _play([
    (Note.low, 0.7, 0),
    (Note.click, 0.9, 160),
    (Note.click, 1, 160),
  ], HapticFeedback.heavyImpact);

  /// Another choice, day, page or switch.
  static void select() =>
      _play([(Note.tick, 0.55, 0)], HapticFeedback.selectionClick);

  /// One step of an amount: more is higher than less.
  static void step({required bool up}) => _play([
    up ? (Note.tick, 0.75, 0) : (Note.low, 0.75, 0),
  ], HapticFeedback.selectionClick);

  /// An amount can go no further.
  static void end() =>
      _play([(Note.thud, 0.4, 0)], HapticFeedback.mediumImpact);

  /// A finger moves over a chart: the higher the value, from 0 to 1, the
  /// higher and stronger the note.
  static void level(double value) {
    final v = value.clamp(0.0, 1.0);
    final note = v < 1 / 3
        ? Note.low
        : v < 2 / 3
        ? Note.click
        : Note.tick;
    _play([(note, 0.3 + 0.5 * v, 0)], HapticFeedback.selectionClick);
  }

  /// A food went in.
  static void add() =>
      _play([(Note.click, 0.75, 0)], HapticFeedback.lightImpact);

  /// A food went out again, before anything was saved.
  static void takeOut() =>
      _play([(Note.low, 0.6, 0)], HapticFeedback.lightImpact);

  /// A swipe went far enough to delete.
  static void armed() =>
      _play([(Note.click, 0.9, 0)], HapticFeedback.mediumImpact);

  /// The microphone listens.
  static void listen() => _play([
    (Note.low, 0.5, 0),
    (Note.tick, 0.9, 50),
  ], HapticFeedback.mediumImpact);

  /// The microphone stopped.
  static void heard() => _play([
    (Note.tick, 0.7, 0),
    (Note.low, 0.7, 50),
  ], HapticFeedback.lightImpact);

  /// The app found what was asked for: the foods of a meal, a barcode.
  static void found() => _play([
    (Note.tick, 0.7, 0),
    (Note.tick, 1, 60),
  ], HapticFeedback.mediumImpact);

  /// Something was saved.
  static void success() => _play([
    (Note.low, 0.5, 0),
    (Note.click, 1, 80),
  ], HapticFeedback.successNotification);

  /// Something was deleted.
  static void gone() => _play([
    (Note.fall, 0.6, 0),
    (Note.low, 0.6, 20),
  ], HapticFeedback.heavyImpact);

  /// Undo: what was gone or changed comes back.
  static void back() => _play([
    (Note.rise, 0.5, 0),
    (Note.tick, 0.8, 0),
  ], HapticFeedback.mediumImpact);

  /// Something did not work, or a field needs attention.
  static void stop() => _play([
    (Note.click, 0.9, 0),
    (Note.low, 1, 90),
  ], HapticFeedback.errorNotification);

  /// Paper confetti patters down.
  static void cheer() => _play([
    (Note.tick, 0.3, 0),
    (Note.low, 0.35, 70),
    (Note.tick, 0.5, 60),
    (Note.click, 0.45, 70),
    (Note.tick, 0.6, 60),
    (Note.thud, 0.45, 50),
  ], null);

  /// One of the three dots of the opening lands, each a little higher.
  static void land(int dot) => _play([
    const [
      (Note.low, 0.4, 0),
      (Note.click, 0.35, 0),
      (Note.tick, 0.45, 0),
    ][dot],
  ], null);

  /// The lens of the opening opens.
  static void open() => _play([(Note.rise, 0.35, 0)], null);

  static final _sinceNotch = Stopwatch();

  /// One line of a ruler passed. [value] is the place on it, from 0 to 1. A
  /// fast pull leaves some out.
  static void notch(double value) {
    if (_sinceNotch.isRunning && _sinceNotch.elapsedMilliseconds < 40) return;
    _sinceNotch
      ..reset()
      ..start();
    final v = value.clamp(0.0, 1.0);
    _play([
      (v < 0.5 ? Note.low : Note.tick, 0.25 + 0.35 * v, 0),
    ], HapticFeedback.selectionClick);
  }

  /// One number of a wheel passes the middle. A fast spin leaves some out.
  static void spin() {
    if (_sinceNotch.isRunning && _sinceNotch.elapsedMilliseconds < 40) return;
    _sinceNotch
      ..reset()
      ..start();
    _play([(Note.tick, 0.35, 0)], HapticFeedback.selectionClick);
  }

  /// A dot of the onboarding lands after a fall of [height], from 0 to 1.
  static void plop(double height) {
    final v = height.clamp(0.0, 1.0);
    _play([
      (
        v > 0.66
            ? Note.thud
            : v > 0.33
            ? Note.low
            : Note.tick,
        0.25 + 0.3 * v,
        0,
      ),
    ], null);
  }

  /// The food number [n] lands on the first plate.
  static void pile(int n) => _play([
    (Note.click, min(1, 0.4 + 0.12 * n), 0),
  ], HapticFeedback.lightImpact);

  /// The goal appears.
  static void arrive() => _play([
    (Note.low, 0.4, 0),
    (Note.click, 0.5, 90),
    (Note.tick, 0.8, 90),
    (Note.rise, 0.5, 40),
    (Note.click, 1, 0),
  ], HapticFeedback.successNotification);

  /// Each note with its strength from 0 to 1 and the pause before it in
  /// milliseconds. Without [orElse] other phones feel nothing.
  static Future<void> _play(
    List<(Note, double, int)> notes,
    Future<void> Function()? orElse,
  ) async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final played = await _phone.invokeMethod<bool>('feel', [
          for (final (note, strength, pause) in notes)
            [note.name, strength, pause],
        ]);
        if (played ?? false) return;
      }
    } on Exception {
      // The phone's own feedback is still there.
    }
    try {
      await orElse?.call();
    } on Exception {
      // Nobody misses a touch enough to hear about it.
    }
  }
}
