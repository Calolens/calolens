import 'package:flutter/widgets.dart';
import 'package:food_core/food_core.dart' show PortionUnit;

/// What can be measured in either system: the metric unit, the US one, and how
/// many of the first are in one of the second.
enum Measure {
  weight('kg', 'lb', 0.45359237),
  length('cm', 'in', 2.54),
  food('g', 'oz', 28.349523125),
  drink('ml', 'fl oz', 29.5735295625);

  const Measure(this.metric, this.us, this.perUs);

  final String metric, us;
  final double perUs;

  static Measure of(PortionUnit u) => u == PortionUnit.ml ? drink : food;
}

/// How amounts are shown and typed. The diary only ever holds metric ones, so
/// that changing this never changes a number in it.
enum Units {
  metric,
  us;

  String unit(Measure m) => this == us ? m.us : m.metric;

  /// The [metric] amount as it is shown.
  double show(Measure m, double metric) =>
      this == us ? metric / m.perUs : metric;

  /// What was typed, in metric.
  double read(Measure m, double typed) => this == us ? typed * m.perUs : typed;
}

/// Two small plates, or the next dumbbell, in lb.
const usWeightStep = 5.0;

/// "62.5" or "40", with at most [digits] behind the point.
String plainNumber(double v, [int digits = 1]) {
  final s = v.toStringAsFixed(digits);
  return digits == 0 ? s : s.replaceFirst(RegExp(r'\.?0+$'), '');
}

/// Tells every page, sheet and message below it which units to show.
class UnitsScope extends InheritedWidget {
  const UnitsScope({required this.units, required super.child, super.key});

  final Units units;

  @override
  bool updateShouldNotify(UnitsScope old) => old.units != units;
}

extension UnitsOf on BuildContext {
  Units get units =>
      dependOnInheritedWidgetOfExactType<UnitsScope>()?.units ?? Units.metric;
}
