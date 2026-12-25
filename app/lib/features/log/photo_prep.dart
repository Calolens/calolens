import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Longest side of a photo before it is sent anywhere.
const photoSide = 1024;

/// Shrinks a photo and removes its metadata, GPS position included.
///
/// Only pixels are copied into a new image, so nothing else can come along.
/// Returns null when the file is not a readable image.
Future<Uint8List?> preparePhoto(Uint8List source) =>
    Isolate.run(() => preparePhotoSync(source));

Uint8List? preparePhotoSync(Uint8List source) {
  final img.Image? raw;
  try {
    raw = img.decodeImage(source);
  } on Object {
    return null;
  }
  if (raw == null || raw.width < 32 || raw.height < 32) return null;
  final upright = img.bakeOrientation(raw);
  final k = math.min(1, photoSide / math.max(upright.width, upright.height));
  final small = k < 1
      ? img.copyResize(
          upright,
          width: math.max(1, (upright.width * k).round()),
          height: math.max(1, (upright.height * k).round()),
          interpolation: img.Interpolation.average,
        )
      : upright;
  final clean = img.Image(width: small.width, height: small.height);
  img.compositeImage(clean, small, blend: img.BlendMode.direct);
  return img.encodeJpg(clean, quality: 85);
}
