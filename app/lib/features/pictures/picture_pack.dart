import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:meta/meta.dart';

/// A picture of a food, with the name of the person who made it. The licences
/// ask to show that name.
@immutable
class FoodPicture {
  const FoodPicture({
    required this.bytes,
    required this.author,
    required this.licence,
    required this.page,
  });

  final Uint8List bytes;
  final String author;
  final String licence;

  /// Where the picture, its maker and its licence can be seen.
  final Uri page;
}

/// Only pages of Wikimedia may be opened from a credit.
Uri? creditPage(Object? address) {
  final page = address is String ? Uri.tryParse(address) : null;
  return page != null &&
          page.isScheme('https') &&
          page.host == 'commons.wikimedia.org'
      ? page
      : null;
}

/// Many pictures in one file, with an index that says where each one starts.
/// `tools/dish_pictures/build.py` writes both.
class PicturePack {
  const PicturePack._(this.sha, this._pictures);

  /// Reads the index alone, to see whether there is something new.
  static ({String sha, int size})? describe(String index) {
    try {
      final data = jsonDecode(index);
      return switch (data) {
        {
          'format': 1,
          'sha256': final String sha,
          'size': final int size,
          'pictures': Map<String, Object?> _,
        }
            when size > 0 && size <= mostBytes =>
          (sha: sha, size: size),
        _ => null,
      };
    } on FormatException {
      return null;
    }
  }

  /// Whether [body] arrived whole and belongs to [index].
  static bool matches(String index, Uint8List body) =>
      sha256.convert(body).toString() == describe(index)?.sha;

  /// Null when the two files do not belong together.
  static PicturePack? read(String index, Uint8List body) {
    final about = describe(index);
    if (about == null || body.length != about.size) return null;
    final all = (jsonDecode(index) as Map)['pictures'] as Map<String, Object?>;
    final pictures = <String, FoodPicture>{};
    for (final e in all.entries) {
      if (e.value
          case {
            'at': final int at,
            'length': final int length,
            'author': final String author,
            'licence': final String licence,
            'page': final Object page,
          }
          when at >= 0 && length > 0 && at + length <= body.length) {
        final link = creditPage(page);
        if (link == null) continue;
        pictures['recipe:${e.key}'] = FoodPicture(
          bytes: Uint8List.sublistView(body, at, at + length),
          author: author,
          licence: licence,
          page: link,
        );
      }
    }
    return PicturePack._(about.sha, pictures);
  }

  /// More than this is not downloaded.
  static const mostBytes = 10 * 1000 * 1000;

  final String sha;
  final Map<String, FoodPicture> _pictures;

  FoodPicture? operator [](String foodId) => _pictures[foodId];
  Iterable<MapEntry<String, FoodPicture>> get all => _pictures.entries;
}
