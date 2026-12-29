import 'package:material_ui/material_ui.dart';

export 'feel.dart';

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

  /// How long something of this height takes to fold open or shut. More has
  /// further to go, but never much longer.
  static Duration fold(double height) =>
      Duration(milliseconds: (300 + height * 0.3).clamp(320, 480).round());

  /// The start: the dots land and the name comes out.
  static const enter = Duration(milliseconds: 700);

  /// The start: the dots gather, open as a lens and show the app.
  static const lens = Duration(milliseconds: 520);

  /// The start: one round of hops while the diary opens.
  static const hop = Duration(milliseconds: 900);

  /// The seesaw of the start pages swings until it is level.
  static const swing = Duration(milliseconds: 1500);

  /// How long a wait may be before the app says what it is doing.
  static const patience = Duration(milliseconds: 400);

  static const curve = Curves.easeOutCubic;

  /// No time at all when the phone asks for less motion.
  static Duration of(BuildContext context, Duration d) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : d;
}
