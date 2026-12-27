import 'package:food_core/food_core.dart';
import 'package:meta/meta.dart';

/// Where the app looks for foods, in the order the user put them. When two
/// sources have the same food, the search shows the one of the first.
///
/// The user's own foods always come before these and can't be switched off.
@immutable
class FoodSources {
  const FoodSources([this.order = standard, this.off = const {}]);

  /// Reads what [toString] wrote. A source that it doesn't name, because it
  /// came with an update, goes to its usual place.
  factory FoodSources.parse(String? s) {
    final parts = (s ?? '').split(',');
    final order = [
      for (final p in parts)
        ...standard.where((v) => v.name == p.replaceFirst('-', '')),
    ];
    for (final (i, v) in standard.indexed) {
      if (!order.contains(v)) order.insert(i.clamp(0, order.length), v);
    }
    return FoodSources(List.unmodifiable({...order}), {
      for (final v in standard)
        if (parts.contains('-${v.name}')) v,
    });
  }

  /// Indian dishes first, because the app is made for them. The UK list has
  /// more Indian foods than the one of the USDA.
  static const standard = [
    FoodSource.recipe,
    FoodSource.uk,
    FoodSource.usda,
    FoodSource.off,
  ];

  final List<FoodSource> order;
  final Set<FoodSource> off;

  bool has(FoodSource s) => !off.contains(s);

  /// Lower is better. Own foods win.
  int place(FoodSource s) => order.indexOf(s);

  FoodSources turned(FoodSource s, {required bool on}) =>
      FoodSources(order, on ? off.difference({s}) : {...off, s});

  FoodSources moved(FoodSource s, int to) => FoodSources(
    [...order]
      ..remove(s)
      ..insert(to, s),
    off,
  );

  @override
  String toString() =>
      [for (final s in order) '${has(s) ? '' : '-'}${s.name}'].join(',');

  @override
  bool operator ==(Object other) =>
      other is FoodSources && other.toString() == toString();

  @override
  int get hashCode => toString().hashCode;
}
