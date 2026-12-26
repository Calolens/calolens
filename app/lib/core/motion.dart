import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// How long things move. Every animation in the app uses one of these.
abstract final class Motion {
  /// A control answers a finger.
  static const press = Duration(milliseconds: 90);

  /// A control lets go, a chip or a switch changes.
  static const quick = Duration(milliseconds: 200);

  /// Something enters, leaves or changes place.
  static const move = Duration(milliseconds: 320);

  /// A number counts or a bar fills.
  static const count = Duration(milliseconds: 600);

  /// The start: the dots land and the name comes out.
  static const enter = Duration(milliseconds: 700);

  /// The start: the dots gather, open as a lens and show the app.
  static const lens = Duration(milliseconds: 520);

  /// The start: one round of hops while the diary opens.
  static const hop = Duration(milliseconds: 900);

  /// How long a wait may be before the app says what it is doing.
  static const patience = Duration(milliseconds: 400);

  static const curve = Curves.easeOutCubic;

  /// No time at all when the phone asks for less motion.
  static Duration of(BuildContext context, Duration d) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : d;
}

/// The same touch feedback for the same kind of action, and none for plain
/// navigation. Android decides how each one feels.
abstract final class Feel {
  /// A value changed: a chip, a switch, one step of an amount.
  static void select() => HapticFeedback.selectionClick().ignore();

  /// Something was added, or a recording started or stopped.
  static void add() => HapticFeedback.lightImpact().ignore();

  /// Something was saved.
  static void success() => HapticFeedback.successNotification().ignore();

  /// Something was deleted, or needs attention.
  static void warn() => HapticFeedback.warningNotification().ignore();
}
