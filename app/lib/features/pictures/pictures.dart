import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../core/state.dart';
import 'picture_pack.dart';

/// Where the pictures of foods are kept: a folder of this repository, so new
/// ones reach the phones without a new version of the app. A public network of
/// servers hands them out, and GitHub itself when that one does not answer.
const _addresses = String.fromEnvironment(
  'PICTURES',
  defaultValue:
      'https://cdn.jsdelivr.net/gh/Calolens/calolens@main/pictures/v2/ '
      'https://raw.githubusercontent.com/Calolens/calolens/main/pictures/v2/',
);
final pictureAddresses = _addresses.split(' ');

/// How long until the app looks for newer pictures.
const packAge = Duration(days: 7);

/// Replaced in tests.
final pictureHttpProvider = Provider<Dio>(
  (_) => Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    ),
  ),
);

/// Whether the large picture of one food may be downloaded when it is opened.
/// Not on a phone set to work by itself, where the app says that nothing
/// leaves it: the servers could see which picture is asked for. All small ones
/// come together there too, because that tells nothing about the person.
final singlePicturesProvider = FutureProvider<bool>(
  (ref) async =>
      ref.watch(settingsProvider.select((s) => s.foodPictures)) &&
      (await ref.watch(receiversProvider.future)).isNotEmpty,
);

/// Runs beside the app, which would stop for a moment otherwise.
bool _whole((String, Uint8List) pack) => PicturePack.matches(pack.$1, pack.$2);

/// How a look for newer pictures ended.
enum PictureNews { fresh, same, failed }

/// The pictures this phone has now.
@immutable
class Pictures {
  const Pictures({
    this.built,
    this.fetched,
    this.kept = const {},
    this.running = false,
    this.failed = false,
  });

  /// The copies inside the app, for a phone that was never online.
  final PicturePack? built;

  /// The downloaded ones.
  final PicturePack? fetched;

  /// The files of the large pictures on this phone.
  final Set<String> kept;

  /// Whether all large pictures are on their way.
  final bool running;

  /// Whether that stopped because of a problem.
  final bool failed;

  FoodPicture? operator [](String? key) =>
      key == null ? null : fetched?.pictures[key] ?? built?.pictures[key];

  /// Every picture there is, by its key.
  Map<String, FoodPicture> get all => {
    ...?built?.pictures,
    ...?fetched?.pictures,
  };

  /// Those whose large version can be downloaded.
  Iterable<FoodPicture> get offered =>
      (fetched ?? built)?.pictures.values ?? const [];

  /// Each large picture once: how many there are, how many are here, and what
  /// is still to come.
  ({int total, int here, int bytesHere, int bytesLeft}) get large {
    final files = {for (final p in offered) p.file: p.size};
    var here = 0, bytesHere = 0, bytesLeft = 0;
    for (final MapEntry(key: file, value: size) in files.entries) {
      if (kept.contains(file)) {
        here++;
        bytesHere += size;
      } else {
        bytesLeft += size;
      }
    }
    return (
      total: files.length,
      here: here,
      bytesHere: bytesHere,
      bytesLeft: bytesLeft,
    );
  }

  Pictures copyWith({
    PicturePack? built,
    PicturePack? fetched,
    Set<String>? kept,
    bool? running,
    bool? failed,
  }) => Pictures(
    built: built ?? this.built,
    fetched: fetched ?? this.fetched,
    kept: kept ?? this.kept,
    running: running ?? this.running,
    failed: failed ?? this.failed,
  );
}

/// Pictures of foods. The small ones are downloaded together, so that nobody
/// can tell from the download what somebody eats, and after that they need no
/// internet. A large one comes when its food is opened, or all of them when
/// the user asks for that. A food without a picture shows its sign, and no
/// download ever shows an error in a list.
class PicturesNotifier extends Notifier<Pictures> {
  late Directory _dir;
  late Future<void> _ready;
  Future<PictureNews>? _update;
  Future<void>? _all;
  CancelToken? _stop;
  final _coming = <String, Future<Uint8List?>>{};

  File get _index => File(p.join(_dir.path, 'small.json'));
  File get _body => File(p.join(_dir.path, 'small.bin'));
  Directory get _large => Directory(p.join(_dir.path, 'large'));
  File _largeFile(FoodPicture picture) =>
      File(p.join(_large.path, picture.file));

  @override
  Pictures build() {
    _dir = Directory(p.join(ref.watch(appDirProvider).path, 'pictures'));
    _ready = _load();
    ref
      ..listen(settingsProvider.select((s) => s.foodPictures), (_, on) {
        on ? unawaited(update()) : stop();
      })
      ..onDispose(() => _stop?.cancel());
    unawaited(_ready.then((_) => update()));
    return const Pictures();
  }

  bool get _allowed => ref.mounted && ref.read(settingsProvider).foodPictures;

  Future<void> _load() async {
    PicturePack? built, fetched;
    var kept = const <String>{};
    try {
      final body = await rootBundle.load('assets/pictures/small.bin');
      built = PicturePack.read(
        await rootBundle.loadString('assets/pictures/small.json', cache: false),
        Uint8List.sublistView(body),
      );
    } on Object {
      // The signs do.
    }
    try {
      if (await _index.exists()) {
        fetched = PicturePack.read(
          await _index.readAsString(),
          await _body.readAsBytes(),
        );
      }
    } on Object {
      // It is downloaded again.
    }
    try {
      if (await _large.exists()) {
        kept = {
          await for (final f in _large.list())
            if (!f.path.endsWith('.part')) p.basename(f.path),
        };
      }
      // Version 0.8.0 kept its pictures in other files.
      for (final name in ['index.json', 'dishes.bin', 'found.json', 'found']) {
        final old = p.join(_dir.path, name);
        if (await FileSystemEntity.type(old) != FileSystemEntityType.notFound) {
          await File(old).delete(recursive: true);
        }
      }
    } on Object {
      // They only take room.
    }
    if (!ref.mounted) return;
    state = Pictures(built: built, fetched: fetched, kept: kept);
  }

  /// Asks one address after the other for a [file] that passes [good].
  Future<Uint8List> _get(
    String file, {
    required int most,
    required FutureOr<bool> Function(Uint8List) good,
    CancelToken? cancel,
  }) async {
    final http = ref.read(pictureHttpProvider);
    Object? problem;
    for (final address in pictureAddresses) {
      final stop = CancelToken();
      unawaited(cancel?.whenCancel.then((_) => stop.cancel()));
      try {
        final body = Uint8List.fromList(
          (await http.get<List<int>>(
            '$address$file',
            options: Options(responseType: ResponseType.bytes),
            cancelToken: stop,
            onReceiveProgress: (got, _) {
              if (got > most) stop.cancel();
            },
          )).data!,
        );
        if (await good(body)) return body;
      } on Object catch (e) {
        if (cancel?.isCancelled ?? false) rethrow;
        problem = e;
      }
    }
    throw problem ?? const FormatException('Damaged');
  }

  /// Gets the small pictures, or newer ones after a week or when [now].
  Future<PictureNews> update({bool now = false}) =>
      _update ??= _fetch(now).whenComplete(() => _update = null);

  Future<PictureNews> _fetch(bool atOnce) async {
    await _ready;
    if (!_allowed) return PictureNews.same;
    final now = ref.read(clockProvider)(), have = state.fetched;
    var news = PictureNews.same;
    try {
      if (atOnce ||
          have == null ||
          now.difference(await _index.lastModified()) >= packAge) {
        final index = utf8.decode(
          await _get(
            'index.json',
            most: PicturePack.mostBytes,
            good: (b) =>
                PicturePack.describe(utf8.decode(b, allowMalformed: true)) !=
                null,
          ),
        );
        final about = PicturePack.describe(index)!;
        if (about.sha != have?.sha) {
          final body = await _get(
            about.file,
            most: about.size,
            good: (b) => compute(_whole, (index, b)),
          );
          final pack = PicturePack.read(index, body);
          if (pack == null) return PictureNews.failed;
          // The index comes last. Without it all is downloaded again.
          await _dir.create(recursive: true);
          if (await _index.exists()) await _index.delete();
          await _write(_body, body);
          await _write(_index, utf8.encode(index));
          if (!ref.mounted) return PictureNews.same;
          state = state.copyWith(fetched: pack);
          await _tidy();
          news = PictureNews.fresh;
        }
        await _index.setLastModified(now);
      }
    } on Object {
      // Offline, no room, or not there. The next start tries again.
      return PictureNews.failed;
    }
    if (ref.mounted && ref.read(settingsProvider).allPictures) {
      unawaited(getAll());
    }
    return news;
  }

  /// Deletes large pictures that were replaced or taken out.
  Future<void> _tidy() async {
    final used = {for (final p in state.offered) p.file};
    for (final file in state.kept.difference(used)) {
      await File(p.join(_large.path, file)).delete();
    }
    state = state.copyWith(kept: state.kept.intersection(used));
  }

  Future<void> _write(File file, List<int> bytes) async {
    final part = File('${file.path}.part');
    await part.writeAsBytes(bytes, flush: true);
    await part.rename(file.path);
  }

  /// The large version of [picture], or null when it is not here and can't be
  /// downloaded now.
  Future<Uint8List?> large(FoodPicture picture) async {
    await _ready;
    if (!ref.mounted) return null;
    if (state.kept.contains(picture.file)) {
      try {
        final bytes = await _largeFile(picture).readAsBytes();
        if (picture.isLarge(bytes)) return bytes;
      } on Object {
        // It is downloaded again.
      }
    }
    if (!ref.mounted ||
        !await ref.read(singlePicturesProvider.future) ||
        !ref.mounted) {
      return null;
    }
    try {
      return await _download(picture);
    } on Object {
      return null;
    }
  }

  Future<Uint8List?> _download(FoodPicture picture, [CancelToken? cancel]) =>
      _coming[picture.file] ??=
          () async {
            final bytes = await _get(
              'large/${picture.file}',
              most: picture.size,
              good: picture.isLarge,
              cancel: cancel,
            );
            await _large.create(recursive: true);
            await _write(_largeFile(picture), bytes);
            if (ref.mounted) {
              state = state.copyWith(kept: {...state.kept, picture.file});
            }
            return bytes;
          }().whenComplete(() {
            // Not as an arrow: the download would then wait for itself.
            _coming.remove(picture.file);
          });

  /// Downloads every large picture that is not here yet. It goes on where it
  /// stopped, also after a new start of the app.
  Future<void> getAll() => _all ??= _getAll().whenComplete(() => _all = null);

  Future<void> _getAll() async {
    await _ready;
    if (!_allowed) return;
    final left = {
      for (final p in state.offered)
        if (!state.kept.contains(p.file)) p.file: p,
    }.values.toList();
    if (left.isEmpty) return;
    final stop = _stop = CancelToken();
    state = state.copyWith(running: true, failed: false);
    var misses = 0;
    Future<void> work() async {
      while (left.isNotEmpty && !stop.isCancelled) {
        final picture = left.removeLast();
        try {
          await _download(picture, stop);
          misses = 0;
        } on Object {
          // One may be gone. Several in a row mean that nothing comes now.
          if (++misses >= 8) left.clear();
        }
      }
    }

    await [for (var i = 0; i < 4; i++) work()].wait;
    if (!ref.mounted) return;
    state = state.copyWith(running: false, failed: misses > 0);
  }

  /// Stops [getAll]. What is here stays.
  void stop() => _stop?.cancel();

  /// Deletes the large pictures. The small ones stay.
  Future<void> deleteLarge() async {
    stop();
    await _all;
    if (await _large.exists()) await _large.delete(recursive: true);
    if (ref.mounted) state = state.copyWith(kept: const {}, failed: false);
  }
}

final picturesProvider = NotifierProvider<PicturesNotifier, Pictures>(
  PicturesNotifier.new,
);
