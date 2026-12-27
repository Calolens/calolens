import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:meta/meta.dart';

/// A picture of a food, with the name of the person who made it. The licences
/// ask to show that name. Many foods can share one picture.
@immutable
class FoodPicture {
  const FoodPicture({
    required this.key,
    required this.name,
    required this.small,
    required this.file,
    required this.size,
    required this.author,
    required this.licence,
    required this.page,
  });

  /// What the food database calls it, such as "cheddar".
  final String key;

  /// What it shows, in English.
  final String name;

  /// The small version, which comes with all the others.
  final Uint8List small;

  /// The file with the large version, named after its content, and its bytes.
  final String file;
  final int size;

  final String author;
  final String licence;

  /// Where the picture, its maker and its licence can be seen.
  final Uri page;

  /// Whether [bytes] are the large version, whole and unchanged.
  bool isLarge(List<int> bytes) =>
      bytes.length == size &&
      file.startsWith('${sha256.convert(bytes)}'.substring(0, 16));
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

/// The small versions of many pictures in one file, with an index that says
/// where each one starts. `tools/pictures/build.py` writes both.
class PicturePack {
  const PicturePack._(this.sha, this.pictures);

  /// Reads the index alone, to see whether there is something new.
  static ({String sha, int size, String file})? describe(String index) {
    try {
      return switch (jsonDecode(index)) {
        {
          'format': 2,
          'sha256': final String sha,
          'size': final int size,
          'file': final String file,
          'pictures': Map<String, Object?> _,
        }
            when size > 0 && size <= mostBytes && _isFile(file) =>
          (sha: sha, size: size, file: file),
        _ => null,
      };
    } on FormatException {
      return null;
    }
  }

  /// A plain name, so that no index can point out of its folder.
  static bool _isFile(String name) =>
      RegExp(r'^[a-z0-9-]+\.[a-z0-9]+$').hasMatch(name);

  /// Whether [body] arrived whole and belongs to [index].
  static bool matches(String index, List<int> body) =>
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
            'name': final String name,
            'at': final int at,
            'length': final int length,
            'file': final String file,
            'size': final int size,
            'author': final String author,
            'licence': final String licence,
            'page': final Object page,
          }
          when at >= 0 &&
              length > 0 &&
              at + length <= body.length &&
              size > 0 &&
              size <= mostLarge &&
              _isFile(file)) {
        final link = creditPage(page);
        if (link == null) continue;
        pictures[e.key] = FoodPicture(
          key: e.key,
          name: name,
          small: Uint8List.sublistView(body, at, at + length),
          file: file,
          size: size,
          author: author,
          licence: licence,
          page: link,
        );
      }
    }
    return PicturePack._(about.sha, pictures);
  }

  /// More than this is not downloaded.
  static const mostBytes = 10 * 1000 * 1000, mostLarge = 500 * 1000;

  final String sha;
  final Map<String, FoodPicture> pictures;
}
