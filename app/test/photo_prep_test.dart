import 'package:calolens/features/log/photo_prep.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

void main() {
  img.Image photo(int width, int height) =>
      img.Image(width: width, height: height)
        ..clear(img.ColorRgb8(200, 120, 40));

  test('place, camera and other metadata do not leave the phone', () {
    final p = photo(1600, 1200);
    p.exif.imageIfd['Make'] = 'SecretCam';
    // Tag 1 is the latitude reference and tag 27 the way it was measured.
    p.exif.gpsIfd.data[1] = img.IfdValueAscii('N');
    p.exif.gpsIfd.data[27] = img.IfdValueAscii('SecretPlace');
    final source = img.encodeJpg(p);
    // The check means nothing unless the source really has the data.
    expect(String.fromCharCodes(source), contains('SecretCam'));
    expect(String.fromCharCodes(source), contains('SecretPlace'));

    final out = preparePhotoSync(source)!;
    expect(String.fromCharCodes(out), isNot(contains('Secret')));
    expect(String.fromCharCodes(out), isNot(contains('Exif')));
    expect(img.decodeJpgExif(out)?.gpsIfd.isEmpty ?? true, isTrue);
    final small = img.decodeJpg(out)!;
    expect([small.width, small.height], [1024, 768]);
  });

  test('a rotated photo is turned upright before its metadata goes', () {
    final p = photo(400, 200)..exif.imageIfd.orientation = 6;
    final out = img.decodeJpg(preparePhotoSync(img.encodeJpg(p))!)!;
    expect([out.width, out.height], [200, 400]);
  });

  test('a grey picture stays grey', () {
    final p = photo(64, 48).convert(numChannels: 1);
    final out = img.decodeJpg(preparePhotoSync(img.encodePng(p))!)!;
    final c = out.getPixel(20, 20);
    expect(c.r, greaterThan(90));
    expect(c.g, closeTo(c.r, 4));
    expect(c.b, closeTo(c.r, 4));
  });

  test('a file that is not a photo is refused', () {
    expect(preparePhotoSync(img.encodePng(photo(8, 8))), isNull);
    expect(preparePhotoSync(photo(8, 8).toUint8List()), isNull);
  });
}
