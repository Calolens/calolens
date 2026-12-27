import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/signs.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import '../photos/meal_photo.dart';
import 'food_image.dart';
import 'picture_pack.dart';

/// What stands before the name of a food in a list: its picture, or the sign
/// of its kind. Both take the same width, so that the names stay in line.
class FoodSign extends ConsumerWidget {
  const FoodSign({required this.id, required this.name, super.key});

  final String id;

  /// The English name, which tells the kind of a food that has none.
  final String name;

  static const size = Gap.x42;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(foodImageProvider(id)), kind = image.kind;
    final sign = Center(
      child: Icon(kind == null ? foodSign(name) : kindSign(kind)),
    );
    final bytes = image.own ?? image.picture?.small;
    return SizedBox.square(
      dimension: size,
      child: bytes == null
          ? sign
          : PictureOfFood(bytes, size: size, radius: Radii.nav, instead: sign),
    );
  }
}

/// A square picture in the border that all photos have.
class PictureOfFood extends StatelessWidget {
  const PictureOfFood(
    this.bytes, {
    required this.size,
    required this.radius,
    required this.instead,
    super.key,
  });

  final Uint8List bytes;
  final double size;
  final BorderRadius radius;

  /// Shown when the picture is damaged.
  final Widget instead;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: Image.memory(
      bytes,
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

/// The picture of an opened food: the small version at once, and the large one
/// in its place when it is here. A tap opens the page with its maker and its
/// licence.
class CreditedPicture extends ConsumerWidget {
  const CreditedPicture({
    required this.image,
    required this.instead,
    super.key,
    this.size = Gap.x80,
  });

  final FoodImage image;
  final Widget instead;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final own = image.own, picture = image.picture;
    Widget framed(Uint8List bytes) =>
        PictureOfFood(bytes, size: size, radius: Radii.card, instead: instead);
    if (own != null) {
      return Semantics(
        image: true,
        label: context.l.pictureYours,
        child: framed(own),
      );
    }
    if (picture == null) {
      return SizedBox.square(dimension: size, child: instead);
    }
    final large = ref.watch(largePictureProvider(picture.key)).value;
    return Semantics(
      link: true,
      label: context.l.pictureBy(picture.author, picture.licence),
      child: Pressable(
        borderRadius: Radii.card,
        onTap: () => openCredit(context, picture),
        child: framed(large ?? picture.small),
      ),
    );
  }
}

/// Who made the picture, and whether it shows something else. The picture says
/// the first to a screen reader.
class PictureLine extends StatelessWidget {
  const PictureLine(this.image, {super.key});

  final FoodImage image;

  @override
  Widget build(BuildContext context) {
    final l = context.l, picture = image.picture;
    if (picture == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (image.similar) Text(l.similarFood, style: context.text.bodySmall),
        ExcludeSemantics(
          child: Text(
            l.pictureBy(picture.author, picture.licence),
            style: context.text.bodySmall,
          ),
        ),
      ],
    );
  }
}

Future<void> openCredit(BuildContext context, FoodPicture picture) async {
  if (!await launchUrl(picture.page, mode: LaunchMode.externalApplication) &&
      context.mounted) {
    showMessage(context, '${picture.page}');
  }
}
