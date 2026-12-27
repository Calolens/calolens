import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import '../../core/foods.dart';
import '../../core/state.dart';
import 'picture_pack.dart';
import 'pictures.dart';

/// What the food database says about how a food looks.
typedef FoodLook = ({String? picture, bool similar, FoodKind? kind});

/// For every food, because the diary knows only the ID of what was eaten.
final _looksProvider = FutureProvider<Map<String, FoodLook>>(
  (ref) => foodLooks(ref.watch(appDataProvider).pack),
);

/// The pictures and the kinds that people chose themselves.
final chosenPicturesProvider = StreamProvider<Map<String, ChosenPicture>>(
  (ref) => ref.watch(foodsProvider).watchPictures(),
);
final _ownKindsProvider = StreamProvider<Map<String, FoodKind>>(
  (ref) => ref.watch(foodsProvider).watchKinds(),
);

final _ownPhotoProvider = FutureProvider.autoDispose
    .family<Uint8List?, ChosenPicture>(
      (ref, c) => ref.watch(foodsProvider).ownPhoto(c.foodId),
    );

/// How a food looks: a photo of the user, a picture of the app, or only the
/// sign of its kind.
typedef FoodImage = ({
  Uint8List? own,
  FoodPicture? picture,
  bool similar,
  FoodKind? kind,
});

final foodImageProvider = Provider.autoDispose.family<FoodImage, String>((
  ref,
  id,
) {
  final look = ref.watch(_looksProvider.select((v) => v.value?[id]));
  final kind =
      ref.watch(_ownKindsProvider.select((v) => v.value?[id])) ?? look?.kind;
  final chosen = ref.watch(chosenPicturesProvider.select((v) => v.value?[id]));
  if (chosen != null && chosen.own) {
    return (
      own: ref.watch(_ownPhotoProvider(chosen)).value,
      picture: null,
      similar: false,
      kind: kind,
    );
  }
  final key = chosen == null ? look?.picture : chosen.picture;
  return (
    own: null,
    picture: ref.watch(picturesProvider.select((p) => p[key])),
    similar: chosen == null && (look?.similar ?? false),
    kind: kind,
  );
});

/// The large version, for a food that somebody opened. Null until it is here,
/// or when it can't come.
final largePictureProvider = FutureProvider.autoDispose
    .family<Uint8List?, String>((ref, key) {
      final picture = ref.watch(picturesProvider.select((p) => p[key]));
      if (picture == null) return null;
      return ref.read(picturesProvider.notifier).large(picture);
    });
