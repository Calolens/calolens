import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:path/path.dart' as p;

import '../../core/state.dart';
import 'picture_pack.dart';
import 'wikipedia.dart';

/// Where the pictures of dishes are kept: a folder of this repository, so new
/// ones reach the phones without a new version of the app.
const packAddress = String.fromEnvironment(
  'PICTURES',
  defaultValue:
      'https://raw.githubusercontent.com/Calolens/calolens/main/pictures/v1/',
);

/// How long until the app looks for newer pictures.
const packAge = Duration(days: 7);

/// How many pictures from Wikipedia are kept, the newest ones.
const mostFound = 200;

/// Replaced in tests.
final pictureHttpProvider = Provider<Dio>(
  (_) => Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    ),
  ),
);

/// Whether the name of a food may go to Wikipedia. Not on a phone set to work
/// by itself, where the app says that nothing leaves it. The dishes are
/// fetched there too, because that tells nothing about the person.
final namesToWikipediaProvider = FutureProvider<bool>(
  (ref) async =>
      ref.watch(settingsProvider.select((s) => s.foodPictures)) &&
      (await ref.watch(receiversProvider.future)).isNotEmpty,
);

/// Runs beside the app, which would stop for a moment otherwise.
bool _whole((String, Uint8List) pack) => PicturePack.matches(pack.$1, pack.$2);

/// The pictures this phone has now.
@immutable
class Pictures {
  const Pictures({this.small, this.sharp, this.found = const {}});

  /// The copies inside the app, for a phone that was never online.
  final PicturePack? small;

  /// The downloaded ones.
  final PicturePack? sharp;

  /// Pictures from Wikipedia, by food.
  final Map<String, FoodPicture> found;

  FoodPicture? of(String foodId) =>
      sharp?[foodId] ?? small?[foodId] ?? found[foodId];

  /// Whether our own collection has this food.
  bool has(String foodId) => (sharp?[foodId] ?? small?[foodId]) != null;

  Pictures copyWith({
    PicturePack? small,
    PicturePack? sharp,
    Map<String, FoodPicture>? found,
  }) => Pictures(
    small: small ?? this.small,
    sharp: sharp ?? this.sharp,
    found: found ?? this.found,
  );
}

/// Pictures of foods. All dishes are downloaded together the first time one is
/// shown, so that nobody can tell from the download what somebody eats. After
/// that they need no internet. Nothing here ever shows an error: a food without
/// a picture shows its sign.
class PicturesNotifier extends Notifier<Pictures> {
  late Directory _dir;
  late Future<void> _ready;
  Future<void>? _update;
  final _asked = <String>{};

  File get _index => File(p.join(_dir.path, 'index.json'));
  File get _body => File(p.join(_dir.path, 'dishes.bin'));
  File get _foundList => File(p.join(_dir.path, 'found.json'));
  File _foundFile(String foodId) => File(
    p.join(_dir.path, 'found', '${sha1.convert(utf8.encode(foodId))}.jpg'),
  );

  /// Every food looked for, with its credit, or without one when there was
  /// nothing. The oldest is first.
  var _list = <String, Map<String, Object?>>{};

  @override
  Pictures build() {
    _dir = Directory(p.join(ref.watch(appDirProvider).path, 'pictures'));
    _ready = _load();
    ref.listen(settingsProvider.select((s) => s.foodPictures), (_, on) {
      if (on) unawaited(update());
    });
    unawaited(_ready.then((_) => update()));
    return const Pictures();
  }

  bool get _allowed => ref.mounted && ref.read(settingsProvider).foodPictures;

  Future<void> _load() async {
    PicturePack? small, sharp;
    final found = <String, FoodPicture>{};
    try {
      final body = await rootBundle.load('assets/dishes/dishes.bin');
      small = PicturePack.read(
        await rootBundle.loadString('assets/dishes/index.json', cache: false),
        Uint8List.sublistView(body),
      );
    } on Object {
      // The signs do.
    }
    try {
      if (await _index.exists()) {
        sharp = PicturePack.read(
          await _index.readAsString(),
          await _body.readAsBytes(),
        );
      }
    } on Object {
      // It is downloaded again.
    }
    try {
      if (await _foundList.exists()) {
        final all = jsonDecode(await _foundList.readAsString()) as Map;
        _list = {
          for (final e in all.entries)
            e.key as String: (e.value as Map).cast<String, Object?>(),
        };
        for (final e in _list.entries) {
          if (_credit(e.value) case (final author, final licence, final page)) {
            found[e.key] = FoodPicture(
              bytes: await _foundFile(e.key).readAsBytes(),
              author: author,
              licence: licence,
              page: page,
            );
          }
        }
      }
    } on Object {
      _list = {};
    }
    if (!ref.mounted) return;
    state = Pictures(small: small, sharp: sharp, found: found);
  }

  static (String, String, Uri)? _credit(Map<String, Object?> m) => switch (m) {
    {
      'author': final String author,
      'licence': final String licence,
      'page': final String page,
    } =>
      switch (creditPage(page)) {
        final Uri link => (author, licence, link),
        null => null,
      },
    _ => null,
  };

  /// Gets the dishes, or newer ones after a week.
  Future<void> update() =>
      _update ??= _fetch().whenComplete(() => _update = null);

  Future<void> _fetch() async {
    await _ready;
    if (!_allowed) return;
    final now = ref.read(clockProvider)(), have = state.sharp;
    final http = ref.read(pictureHttpProvider);
    try {
      if (have != null &&
          now.difference(await _index.lastModified()) < packAge) {
        return;
      }
      final index = (await http.get<String>(
        '${packAddress}index.json',
        options: Options(responseType: ResponseType.plain),
      )).data!;
      final about = PicturePack.describe(index);
      if (about == null) return;
      if (about.sha == have?.sha) {
        await _index.setLastModified(now);
        return;
      }
      final cancel = CancelToken();
      final body = Uint8List.fromList(
        (await http.get<List<int>>(
          '${packAddress}dishes.bin',
          options: Options(responseType: ResponseType.bytes),
          cancelToken: cancel,
          onReceiveProgress: (got, _) {
            if (got > about.size) cancel.cancel();
          },
        )).data!,
      );
      if (!await compute(_whole, (index, body))) return;
      final pack = PicturePack.read(index, body);
      if (pack == null) return;
      // The index comes last. Without it the pictures are downloaded again.
      await _dir.create(recursive: true);
      if (await _index.exists()) await _index.delete();
      await _write(_body, body);
      await _write(_index, utf8.encode(index));
      await _index.setLastModified(now);
      if (ref.mounted) state = state.copyWith(sharp: pack);
    } on Object {
      // Offline, no room, or not there. The next start tries again.
    }
  }

  Future<void> _write(File file, List<int> bytes) async {
    final part = File('${file.path}.part');
    await part.writeAsBytes(bytes, flush: true);
    await part.rename(file.path);
  }

  /// Looks once in Wikipedia for a food that somebody opened. Only foods from
  /// the shared lists, never one that a person named.
  Future<void> look(Food food) async {
    if (food.source != FoodSource.usda && food.source != FoodSource.recipe) {
      return;
    }
    await _ready;
    if (!ref.mounted ||
        !await ref.read(namesToWikipediaProvider.future) ||
        !ref.mounted ||
        state.has(food.id) ||
        _list.containsKey(food.id) ||
        !_asked.add(food.id)) {
      return;
    }
    try {
      final picture = await Wikipedia(ref.read(pictureHttpProvider))
          .find(food.name);
      if (!ref.mounted) return;
      _list[food.id] = picture == null
          ? {}
          : {
              'author': picture.author,
              'licence': picture.licence,
              'page': '${picture.page}',
            };
      if (picture != null) {
        state = state.copyWith(found: {...state.found, food.id: picture});
        final file = _foundFile(food.id);
        await file.parent.create(recursive: true);
        await _write(file, picture.bytes);
      }
      await _dir.create(recursive: true);
      while (_list.length > mostFound) {
        final oldest = _list.keys.first;
        _list.remove(oldest);
        final file = _foundFile(oldest);
        if (await file.exists()) await file.delete();
      }
      await _write(_foundList, utf8.encode(jsonEncode(_list)));
    } on Object {
      // Offline. It is looked for again after the next start.
    }
  }
}

final picturesProvider = NotifierProvider<PicturesNotifier, Pictures>(
  PicturesNotifier.new,
);
