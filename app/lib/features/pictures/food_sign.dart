import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/signs.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import '../photos/meal_photo.dart';
import 'picture_pack.dart';
import 'pictures.dart';

/// What stands before the name of a food in a list: its picture, or the sign
/// of its kind. Both take the same width, so that the names stay in line.
class FoodSign extends ConsumerWidget {
  const FoodSign({required this.id, required this.name, super.key});

  final String id;

  /// The English name, which tells the kind.
  final String name;

  static const size = Gap.x42;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picture = ref.watch(picturesProvider.select((p) => p.of(id)));
    final sign = Center(child: Icon(foodSign(name)));
    return SizedBox.square(
      dimension: size,
      child: picture == null
          ? sign
          : PictureOfFood(
              picture,
              size: size,
              radius: Radii.nav,
              instead: sign,
            ),
    );
  }
}

/// A square picture in the border that all photos have.
class PictureOfFood extends StatelessWidget {
  const PictureOfFood(
    this.picture, {
    required this.size,
    required this.radius,
    required this.instead,
    super.key,
  });

  final FoodPicture picture;
  final double size;
  final BorderRadius radius;

  /// Shown when the picture is damaged.
  final Widget instead;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: Image.memory(
      picture.bytes,
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      gaplessPlayback: true,
      // Twice the width, because the shorter side has to fill the square.
      cacheWidth: (size * 2 * MediaQuery.devicePixelRatioOf(context)).round(),
      frameBuilder: (_, image, _, _) =>
          PhotoFrame(radius: radius, child: image),
      errorBuilder: (_, _, _) => instead,
    ),
  );
}

/// The picture beside the name of an opened food. A tap opens the page with its
/// maker and its licence.
class CreditedPicture extends StatelessWidget {
  const CreditedPicture(this.picture, {required this.instead, super.key});

  final FoodPicture picture;
  final Widget instead;

  @override
  Widget build(BuildContext context) => Semantics(
    link: true,
    label: context.l.pictureBy(picture.author, picture.licence),
    child: Pressable(
      borderRadius: Radii.card,
      onTap: () => openCredit(context, picture),
      child: PictureOfFood(
        picture,
        size: Gap.x80,
        radius: Radii.card,
        instead: instead,
      ),
    ),
  );
}

Future<void> openCredit(BuildContext context, FoodPicture picture) async {
  if (!await launchUrl(picture.page, mode: LaunchMode.externalApplication) &&
      context.mounted) {
    showMessage(context, '${picture.page}');
  }
}
