import 'package:material_ui/material_ui.dart';

import '../core/dishes.dart';
import '../core/signs.dart';
import '../core/theme.dart';

/// What a food looks like, at the start of its row: a picture for the dishes
/// that have one, otherwise the sign of its kind in the same width, so that
/// the names stay in line. Screen readers only hear the name beside it.
class FoodPicture extends StatelessWidget {
  const FoodPicture(
    this.name, {
    required this.id,
    super.key,
    this.size = small,
  });

  final String name;

  /// The id of the food. Only our own recipes have pictures.
  final String? id;
  final double size;

  static const small = Gap.x42;

  static DishPicture? of(String? id) => id != null && id.startsWith('recipe:')
      ? dishPictures[id.substring('recipe:'.length)]
      : null;

  @override
  Widget build(BuildContext context) {
    final picture = of(id);
    if (picture == null) {
      return SizedBox(width: size, child: Icon(foodSign(name)));
    }
    final radius = size > small ? Radii.card : Radii.nav;
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: Hue.plaster, borderRadius: radius),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: const Border.fromBorderSide(hairline),
      ),
      child: Image.asset(
        'assets/dishes/${picture.file}.webp',
        fit: BoxFit.cover,
        excludeFromSemantics: true,
        cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
      ),
    );
  }
}
