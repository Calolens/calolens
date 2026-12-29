import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Longest side of a photo before it is sent anywhere.
const photoSide = 1024;

/// Longest side of a photo that the user takes of a food for the database. It
/// is in the backup file, so it stays small.
const foodPhotoSide = 480;

Future<Uint8List?> prepareFoodPhoto(Uint8List source) => Isolate.run(
  () => preparePhotoSync(source, side: foodPhotoSide, quality: 80),
);

/// Shrinks a photo and removes its metadata, GPS position included.
///
/// Only pixels are copied into a new image, so nothing else can come along.
/// Returns null when the file is not a readable image.
/// [turns] are quarter turns clockwise that make it upright.
Future<Uint8List?> preparePhoto(Uint8List source, {int turns = 0}) =>
    Isolate.run(() => preparePhotoSync(source, turns: turns));

Uint8List? preparePhotoSync(
  Uint8List source, {
  int side = photoSide,
  int quality = 85,
  int turns = 0,
}) {
  final img.Image? raw;
  try {
    raw = img.decodeImage(source);
  } on Object {
    return null;
  }
  if (raw == null || raw.width < 32 || raw.height < 32) return null;
  final upright = img.bakeOrientation(raw);
  final k = math.min(1, side / math.max(upright.width, upright.height));
  final small = k < 1
      ? img.copyResize(
          upright,
          width: math.max(1, (upright.width * k).round()),
          height: math.max(1, (upright.height * k).round()),
          interpolation: img.Interpolation.average,
        )
      : upright;
  var turned = turns % 4 == 0
      ? small
      : img.copyRotate(small, angle: 90 * (turns % 4));
  // One grey channel alone would turn red.
  if (turned.numChannels < 3) turned = turned.convert(numChannels: 3);
  final clean = img.Image(width: turned.width, height: turned.height);
  img.compositeImage(clean, turned, blend: img.BlendMode.direct);
  return img.encodeJpg(clean, quality: quality);
}
