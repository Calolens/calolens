import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/state.dart';
import '../../core/theme.dart';

/// The thin border around every photo.
class PhotoFrame extends StatelessWidget {
  const PhotoFrame({required this.radius, required this.child, super.key});

  final BorderRadius radius;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(color: Hue.plaster, borderRadius: radius),
    foregroundDecoration: BoxDecoration(
      borderRadius: radius,
      border: const Border.fromBorderSide(hairline),
    ),
    child: child,
  );
}

/// The photo kept with a meal, in a thin border. It fills the space it gets,
/// or shows all of the photo when it is [whole].
/// [instead] is shown when the file is gone.
class MealPhoto extends ConsumerWidget {
  const MealPhoto(
    this.path, {
    super.key,
    this.radius = Radii.card,
    this.width,
    this.instead,
    this.whole = false,
  });

  final String path;
  final BorderRadius radius;

  /// About how wide it is shown, so that a small picture does not take the
  /// memory of a large one.
  final double? width;
  final Widget? instead;
  final bool whole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final file = photoFile(ref.watch(appDirProvider), path), width = this.width;
    return Image.file(
      file,
      fit: whole ? BoxFit.contain : BoxFit.cover,
      excludeFromSemantics: true,
      gaplessPlayback: true,
      // Twice the width, because the shorter side of a photo has to fill it.
      cacheWidth: width == null
          ? null
          : (width * 2 * MediaQuery.devicePixelRatioOf(context)).round(),
      frameBuilder: (_, image, _, _) =>
          PhotoFrame(radius: radius, child: image),
      errorBuilder: (_, _, _) =>
          instead ??
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Hue.plaster, borderRadius: radius),
            child: const Icon(AppIcons.photo),
          ),
    );
  }
}

/// A small photo at the start of a row, as high as two lines of text.
class MealThumb extends StatelessWidget {
  const MealThumb(this.path, {super.key, this.instead});

  final String path;
  final Widget? instead;

  static const size = Gap.x42;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: MealPhoto(path, radius: Radii.nav, width: size, instead: instead),
  );
}
