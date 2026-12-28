import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:cryptography/dart.dart';
import 'package:path/path.dart' as p;

/// What a backup looks like as a file.
///
/// An open one is a plain ZIP: the diary as JSON, and photos that any phone or
/// computer can show. A locked one is the same ZIP, encrypted in blocks, after
/// a magic line and one line of JSON with the key settings.
///
/// Each block is sealed with AES-256-GCM. Its nonce holds its number and
/// whether it is the last, so that blocks cannot be swapped, repeated or cut
/// off without notice. The header is authenticated with each of them.
///
/// Before 0.12.0 all backups were locked, as one piece without a ZIP.
const _magic = 'CALOLENS-BACKUP-';
const _oldMagic = '${_magic}1', _newMagic = '${_magic}2';

const _diary = 'diary.json';

/// OWASP's Argon2id baseline: 19 MiB, 2 passes, 1 lane.
const _memoryKiB = 19456;
const _passes = 2;

const _blockSize = 65536, _tag = 16;

/// No diary and no photo comes close to these. A crafted file could.
const _mostJson = 256 * 1024 * 1024, _mostPhoto = 32 * 1024 * 1024;

class BackupException implements Exception {
  const BackupException(this.kind);

  final BackupProblem kind;

  @override
  String toString() => 'BackupException(${kind.name})';
}

enum BackupProblem { notABackup, tooNew, wrongPassphrase, damaged }

/// True when [file] is locked, false when it is open. Throws when it cannot be
/// a backup.
Future<bool> isLocked(File file) async {
  final f = await file.open();
  final Uint8List start;
  try {
    start = await f.read(64);
  } finally {
    await f.close();
  }
  if (ascii.decode(start, allowInvalid: true).startsWith(_magic)) return true;
  if (start.length > 4 && start[0] == 0x50 && start[1] == 0x4b) return false;
  throw const BackupException(BackupProblem.notABackup);
}

/// A photo to put into a backup, and what it is called there.
typedef PhotoIn = ({String name, File file, DateTime taken});

/// Writes a backup to [to]. It is locked when there is a [passphrase]. A photo
/// that cannot be read is left out.
Future<void> writeBackup(
  File to, {
  required String json,
  List<PhotoIn> photos = const [],
  String? passphrase,
  void Function(double)? onProgress,
}) => _inBackground(onProgress, _writer(to, json, photos, passphrase));

/// A diary that was read, and the key for its photos.
class OpenedBackup {
  const OpenedBackup(this.json, this._key);

  final String json;
  final List<int>? _key;
}

/// Reads the diary of a backup.
Future<OpenedBackup> readBackup(File file, String? passphrase) =>
    _inBackground(null, _reader(file, passphrase));

/// Copies photos out of a backup: [wanted] has their names in it, and where
/// each of them goes. Returns the names that worked.
Future<Set<String>> readPhotos(
  File file,
  OpenedBackup opened,
  Map<String, File> wanted, {
  void Function(double)? onProgress,
}) => _inBackground(onProgress, _photoReader(file, opened._key, wanted));

typedef _Work<T> = Future<T> Function(void Function(double) tell);

// These are top-level, because a closure in a class would try to send all of
// the class to the other isolate.
_Work<void> _writer(
  File to,
  String json,
  List<PhotoIn> photos,
  String? passphrase,
) =>
    (tell) => _write(to, json, photos, passphrase, tell);

_Work<OpenedBackup> _reader(File file, String? passphrase) =>
    (tell) => _read(file, passphrase);

_Work<Set<String>> _photoReader(
  File file,
  List<int>? key,
  Map<String, File> wanted,
) =>
    (tell) => _readPhotos(file, key, wanted, tell);

/// Runs [work] beside the app, which stays smooth meanwhile.
Future<T> _inBackground<T>(
  void Function(double)? onProgress,
  _Work<T> work,
) async {
  final port = ReceivePort();
  final told = port.listen((v) => onProgress?.call(v as double));
  try {
    return await _run(port.sendPort, work);
  } finally {
    await told.cancel();
    port.close();
  }
}

Future<T> _run<T>(SendPort port, _Work<T> work) => Isolate.run(() {
  var last = 0;
  return work((share) {
    final percent = (share * 100).floor();
    if (percent > last) port.send((last = percent) / 100);
  });
});

// Writing.

Future<void> _write(
  File to,
  String json,
  List<PhotoIn> photos,
  String? passphrase,
  void Function(double) tell,
) async {
  final file = to.openSync(mode: FileMode.write);
  try {
    final _Out out = passphrase == null
        ? _PlainOut(file)
        : await _LockedOut.start(file, passphrase);
    final zip = _ZipOut(out);
    final text = utf8.encode(json);
    zip.add(_diary, text, DateTime.now(), small: true);
    for (final (i, photo) in photos.indexed) {
      final Uint8List bytes;
      try {
        bytes = photo.file.readAsBytesSync();
      } on FileSystemException {
        continue;
      }
      // Photos are small already.
      zip.add(photo.name, bytes, photo.taken);
      tell((i + 1) / photos.length);
    }
    zip.close();
    out.close();
    file.flushSync();
  } finally {
    file.closeSync();
  }
}

abstract interface class _Out {
  void add(List<int> bytes);
  void close();
}

class _PlainOut implements _Out {
  _PlainOut(this._file);

  final RandomAccessFile _file;

  @override
  void add(List<int> bytes) => _file.writeFromSync(bytes);

  @override
  void close() {}
}

class _LockedOut implements _Out {
  _LockedOut(this._file, this._lock);

  static Future<_LockedOut> start(
    RandomAccessFile file,
    String passphrase,
  ) async {
    final random = Random.secure();
    List<int> bytes(int n) => [for (var i = 0; i < n; i++) random.nextInt(256)];
    final salt = bytes(16), nonce = bytes(7);
    final header = utf8.encode(
      '$_newMagic\n${jsonEncode({'kdf': 'argon2id', 'memoryKiB': _memoryKiB, 'passes': _passes, 'salt': base64Encode(salt), 'nonce': base64Encode(nonce), 'block': _blockSize})}\n',
    );
    final key = await _deriveKey(passphrase, salt, _memoryKiB, _passes);
    file.writeFromSync(header);
    return _LockedOut(file, _Lock(key, nonce, header));
  }

  final RandomAccessFile _file;
  final _Lock _lock;
  final _block = Uint8List(_blockSize);
  int _filled = 0, _count = 0;

  @override
  void add(List<int> bytes) {
    var at = 0;
    while (at < bytes.length) {
      // Only when more comes is it clear that this block is not the last.
      if (_filled == _blockSize) _flush(last: false);
      final n = min(_blockSize - _filled, bytes.length - at);
      _block.setRange(_filled, _filled + n, bytes, at);
      _filled += n;
      at += n;
    }
  }

  void _flush({required bool last}) {
    _file.writeFromSync(
      _lock.seal(Uint8List.sublistView(_block, 0, _filled), _count++, last),
    );
    _filled = 0;
  }

  @override
  void close() => _flush(last: true);
}

/// Seals and opens single blocks.
class _Lock {
  _Lock(this._key, this._nonce, this._header);

  static final _aes = DartAesGcm.with256bits();

  final SecretKeyData _key;
  final List<int> _nonce, _header;

  Uint8List _nonceOf(int number, bool last) => Uint8List(12)
    ..setRange(0, 7, _nonce)
    ..buffer.asByteData().setUint32(7, number)
    ..[11] = last ? 1 : 0;

  Uint8List seal(Uint8List block, int number, bool last) {
    final box = _aes.encryptSync(
      block,
      secretKeyData: _key,
      nonce: _nonceOf(number, last),
      aad: _header,
    );
    return Uint8List(block.length + _tag)
      ..setAll(0, box.cipherText)
      ..setAll(block.length, box.mac.bytes);
  }

  /// Throws a [SecretBoxAuthenticationError] when anything is not as sealed.
  Uint8List open(Uint8List sealed, int number, bool last) {
    final end = sealed.length - _tag;
    return Uint8List.fromList(
      _aes.decryptSync(
        SecretBox(
          Uint8List.sublistView(sealed, 0, end),
          nonce: _nonceOf(number, last),
          mac: Mac(Uint8List.sublistView(sealed, end)),
        ),
        secretKeyData: _key,
        aad: _header,
      ),
    );
  }
}

Future<SecretKeyData> _deriveKey(
  String passphrase,
  List<int> salt,
  int memory,
  int passes,
) async => SecretKeyData(
  await (await Argon2id(
        parallelism: 1,
        memory: memory,
        iterations: passes,
        hashLength: 32,
      ).deriveKey(secretKey: SecretKey(utf8.encode(passphrase)), nonce: salt))
      .extractBytes(),
);

/// Writes a ZIP from its start to its end.
class _ZipOut {
  _ZipOut(this._out);

  final _Out _out;
  final _index = BytesBuilder(copy: false);
  int _at = 0, _count = 0;

  void _add(List<int> bytes) {
    _out.add(bytes);
    _at += bytes.length;
  }

  void add(String name, List<int> bytes, DateTime time, {bool small = false}) {
    final data = small ? ZLibEncoder(raw: true).convert(bytes) : bytes;
    if (_at + data.length > 0xf0000000 || _count == 0xffff) {
      throw const FileSystemException('Too much for one backup');
    }
    final title = utf8.encode(name);
    final date =
        ((max(time.year, 1980) - 1980) << 9) | (time.month << 5) | time.day;
    // Shared by both headers: version, flags (names are UTF-8), method, time,
    // sizes and the length of the name.
    final common = ByteData(26)
      ..setUint16(0, 20, Endian.little)
      ..setUint16(2, 0x800, Endian.little)
      ..setUint16(4, small ? 8 : 0, Endian.little)
      ..setUint16(
        6,
        (time.hour << 11) | (time.minute << 5) | (time.second ~/ 2),
        Endian.little,
      )
      ..setUint16(8, date, Endian.little)
      ..setUint32(10, _crc32(bytes), Endian.little)
      ..setUint32(14, data.length, Endian.little)
      ..setUint32(18, bytes.length, Endian.little)
      ..setUint16(22, title.length, Endian.little);
    final shared = common.buffer.asUint8List();
    final place = ByteData(14)..setUint32(10, _at, Endian.little);
    _index
      ..add([0x50, 0x4b, 1, 2, 20, 0])
      ..add(shared)
      ..add(place.buffer.asUint8List())
      ..add(title);
    _add([0x50, 0x4b, 3, 4]);
    _add(shared);
    _add(title);
    _add(data);
    _count++;
  }

  void close() {
    final index = _index.takeBytes();
    final end = ByteData(18)
      ..setUint16(4, _count, Endian.little)
      ..setUint16(6, _count, Endian.little)
      ..setUint32(8, index.length, Endian.little)
      ..setUint32(12, _at, Endian.little);
    _add(index);
    _add([0x50, 0x4b, 5, 6]);
    _add(end.buffer.asUint8List());
  }
}

final _crcTable = Uint32List.fromList([
  for (var i = 0; i < 256; i++)
    Iterable.generate(8)
        .fold(i, (c, _) => c.isOdd ? 0xedb88320 ^ (c >> 1) : c >> 1),
]);

int _crc32(List<int> bytes) {
  var c = 0xffffffff;
  for (final b in bytes) {
    c = _crcTable[(c ^ b) & 0xff] ^ (c >> 8);
  }
  return c ^ 0xffffffff;
}

// Reading.

Future<OpenedBackup> _read(File path, String? passphrase) async {
  final file = path.openSync();
  try {
    final header = _Header.read(file);
    if (header == null) {
      return OpenedBackup(_ZipIn(_PlainIn(file)).diary(), null);
    }
    final key = await _deriveKey(
      passphrase ?? '',
      header.salt,
      header.memory,
      header.passes,
    );
    if (header.old) return OpenedBackup(_readOld(file, header, key), null);
    final source = _LockedIn(file, header, key);
    try {
      source.block(0);
    } on BackupException {
      // A wrong passphrase and a changed start look the same.
      throw const BackupException(BackupProblem.wrongPassphrase);
    }
    return OpenedBackup(_ZipIn(source).diary(), key.bytes);
  } finally {
    file.closeSync();
  }
}

Future<Set<String>> _readPhotos(
  File path,
  List<int>? key,
  Map<String, File> wanted,
  void Function(double) tell,
) async {
  final file = path.openSync();
  final done = <String>{};
  try {
    final header = _Header.read(file);
    final zip = _ZipIn(
      header == null
          ? _PlainIn(file)
          : _LockedIn(file, header, SecretKeyData(key!)),
    );
    for (final (i, MapEntry(key: name, value: to)) in wanted.entries.indexed) {
      final photo = zip.photo(name);
      if (photo != null) {
        to.writeAsBytesSync(photo);
        done.add(name);
      }
      tell((i + 1) / wanted.length);
    }
    return done;
  } finally {
    file.closeSync();
  }
}

String _readOld(RandomAccessFile file, _Header header, SecretKeyData key) {
  final all = (file..setPositionSync(0)).readSync(file.lengthSync());
  if (all.length < header.length + _tag + 1) {
    throw const BackupException(BackupProblem.notABackup);
  }
  final List<int> clear;
  try {
    clear = DartAesGcm.with256bits().decryptSync(
      SecretBox(
        all.sublist(header.length, all.length - _tag),
        nonce: header.nonce,
        mac: Mac(all.sublist(all.length - _tag)),
      ),
      secretKeyData: key,
      aad: header.bytes,
    );
  } on SecretBoxAuthenticationError {
    throw const BackupException(BackupProblem.wrongPassphrase);
  }
  try {
    return utf8.decode(_inflate(gzip.decoder, clear, _mostJson));
  } on FormatException {
    throw const BackupException(BackupProblem.damaged);
  }
}

/// The two lines at the start of a locked backup.
class _Header {
  _Header._(
    this.bytes, {
    required this.old,
    required this.memory,
    required this.passes,
    required this.salt,
    required this.nonce,
    required this.block,
  });

  /// Null for an open backup.
  static _Header? read(RandomAccessFile file) {
    final start = (file..setPositionSync(0)).readSync(1100);
    if (!ascii.decode(start, allowInvalid: true).startsWith(_magic)) {
      return null;
    }
    const strange = BackupException(BackupProblem.notABackup);
    final first = start.indexOf(10), second = start.indexOf(10, first + 1);
    if (first < 0 || first > 40 || second < 0 || second > 1000) throw strange;
    final magic = ascii.decode(start.sublist(0, first), allowInvalid: true);
    final old = magic == _oldMagic;
    if (!old && magic != _newMagic) {
      throw const BackupException(BackupProblem.tooNew);
    }
    final _Header header;
    try {
      final h = jsonDecode(
        utf8.decode(start.sublist(first + 1, second)),
      ) as Map<String, Object?>;
      header = _Header._(
        start.sublist(0, second + 1),
        old: old,
        memory: h['memoryKiB']! as int,
        passes: h['passes']! as int,
        salt: base64Decode(h['salt']! as String),
        nonce: base64Decode(h['nonce']! as String),
        block: old ? 0 : h['block']! as int,
      );
    } on FormatException {
      throw strange;
    } on TypeError {
      throw strange;
    }
    // A crafted file must not be able to use up the phone's memory or battery.
    if (header.memory < 8 ||
        header.memory > 65536 ||
        header.passes < 1 ||
        header.passes > 10 ||
        header.salt.length != 16 ||
        header.nonce.length != (old ? 12 : 7) ||
        (!old && (header.block < 1024 || header.block > 1 << 20))) {
      throw strange;
    }
    return header;
  }

  final Uint8List bytes;
  final bool old;
  final int memory, passes, block;
  final List<int> salt, nonce;

  int get length => bytes.length;
}

/// The bytes of a ZIP, read from anywhere in it.
abstract interface class _In {
  int get length;
  Uint8List read(int from, int count);
}

const _damaged = BackupException(BackupProblem.damaged);

class _PlainIn implements _In {
  _PlainIn(this._file) : length = _file.lengthSync();

  final RandomAccessFile _file;

  @override
  final int length;

  @override
  Uint8List read(int from, int count) {
    if (from < 0 || count < 0 || from + count > length) throw _damaged;
    return (_file..setPositionSync(from)).readSync(count);
  }
}

class _LockedIn implements _In {
  factory _LockedIn(RandomAccessFile file, _Header header, SecretKeyData key) {
    final body = file.lengthSync() - header.length;
    final blocks = (body / (header.block + _tag)).ceil();
    if (blocks < 1 || body - blocks * _tag < 0) throw _damaged;
    return _LockedIn._(
      file,
      header,
      _Lock(key, header.nonce, header.bytes),
      blocks,
      body - blocks * _tag,
    );
  }

  _LockedIn._(this._file, this._header, this._lock, this._blocks, this.length);

  final RandomAccessFile _file;
  final _Header _header;
  final _Lock _lock;
  final int _blocks;
  (int, Uint8List)? _open;

  @override
  final int length;

  Uint8List block(int n) {
    if (_open case (final open, final bytes) when open == n) return bytes;
    final size = _header.block + _tag;
    _file.setPositionSync(_header.length + n * size);
    try {
      final clear = _lock.open(_file.readSync(size), n, n == _blocks - 1);
      _open = (n, clear);
      return clear;
    } on SecretBoxAuthenticationError {
      throw _damaged;
    }
  }

  @override
  Uint8List read(int from, int count) {
    if (from < 0 || count < 0 || from + count > length) throw _damaged;
    final out = Uint8List(count);
    for (var done = 0; done < count;) {
      final at = from + done, clear = block(at ~/ _header.block);
      final start = at % _header.block;
      final n = min(clear.length - start, count - done);
      out.setRange(done, done + n, clear, start);
      done += n;
    }
    return out;
  }
}

/// Finds files in a ZIP by its index. It may also be one that a computer
/// unpacked and packed again. Nothing in it decides where a file is written.
class _ZipIn {
  _ZipIn(this._in) {
    // The end of the index is followed by nothing or a short comment.
    final tail = min(_in.length, 22 + 0xffff);
    final end = _in.read(_in.length - tail, tail);
    var at = tail - 22;
    while (at >= 0 && !_signed(end, at, 5, 6)) {
      at--;
    }
    if (at < 0) throw _damaged;
    final d = ByteData.sublistView(end);
    final size = d.getUint32(at + 12, Endian.little);
    if (size > 32 * 1024 * 1024) throw _damaged;
    final index = _in.read(d.getUint32(at + 16, Endian.little), size);
    final data = ByteData.sublistView(index);
    for (var i = 0; i + 46 <= size;) {
      if (!_signed(index, i, 1, 2)) throw _damaged;
      final name = data.getUint16(i + 28, Endian.little);
      final more =
          data.getUint16(i + 30, Endian.little) +
          data.getUint16(i + 32, Endian.little);
      if (i + 46 + name > size) throw _damaged;
      final title = utf8.decode(
        Uint8List.sublistView(index, i + 46, i + 46 + name),
        allowMalformed: true,
      );
      _files[title] = (
        packed: data.getUint16(i + 10, Endian.little) == 8,
        plain: data.getUint16(i + 10, Endian.little) == 0,
        crc: data.getUint32(i + 16, Endian.little),
        size: data.getUint32(i + 20, Endian.little),
        clear: data.getUint32(i + 24, Endian.little),
        at: data.getUint32(i + 42, Endian.little),
      );
      i += 46 + name + more;
    }
    // Some programs put everything into one more folder.
    final diary = _files.keys
        .where((n) => n == _diary || n.endsWith('/$_diary'))
        .where((n) => !n.startsWith('__MACOSX'))
        .fold<String?>(
          null,
          (a, b) => a == null || b.length < a.length ? b : a,
        );
    if (diary == null) throw const BackupException(BackupProblem.notABackup);
    _folder = diary.substring(0, diary.length - _diary.length);
  }

  final _In _in;
  final _files =
      <
        String,
        ({bool packed, bool plain, int crc, int size, int clear, int at})
      >{};
  late final String _folder;

  static bool _signed(Uint8List b, int at, int x, int y) =>
      b[at] == 0x50 && b[at + 1] == 0x4b && b[at + 2] == x && b[at + 3] == y;

  Uint8List? _get(String name, int most) {
    final f = _files['$_folder$name'];
    if (f == null) return null;
    if (f.clear > most || f.size > most || !(f.packed || f.plain)) {
      throw _damaged;
    }
    final head = _in.read(f.at, 30);
    if (!_signed(head, 0, 3, 4)) throw _damaged;
    final d = ByteData.sublistView(head);
    final from =
        f.at +
        30 +
        d.getUint16(26, Endian.little) +
        d.getUint16(28, Endian.little);
    final data = _in.read(from, f.size);
    final Uint8List clear;
    try {
      clear = f.packed ? _inflate(ZLibDecoder(raw: true), data, f.clear) : data;
    } on FormatException {
      throw _damaged;
    }
    if (clear.length != f.clear || _crc32(clear) != f.crc) throw _damaged;
    return clear;
  }

  String diary() {
    try {
      return utf8.decode(_get(_diary, _mostJson)!);
    } on FormatException {
      throw _damaged;
    }
  }

  /// Null when it is not there, broken or not a photo. The diary is worth
  /// more than one picture.
  Uint8List? photo(String name) {
    try {
      final b = _get(name, _mostPhoto);
      final jpeg =
          b != null &&
          b.length > 3 &&
          b[0] == 0xff &&
          b[1] == 0xd8 &&
          b[2] == 0xff;
      return jpeg ? b : null;
    } on BackupException {
      return null;
    }
  }
}

/// Unpacks, but never to more than [most] bytes.
Uint8List _inflate(
  Converter<List<int>, List<int>> how,
  List<int> data,
  int most,
) {
  final out = _Limited(most);
  final into = how.startChunkedConversion(out);
  for (var i = 0; i < data.length; i += 65536) {
    into.add(data.sublist(i, min(i + 65536, data.length)));
  }
  into.close();
  return out.bytes.takeBytes();
}

class _Limited implements Sink<List<int>> {
  _Limited(this._most);

  final int _most;
  final bytes = BytesBuilder(copy: false);

  @override
  void add(List<int> data) {
    if (bytes.length + data.length > _most) throw _damaged;
    bytes.add(data);
  }

  @override
  void close() {}
}

/// "photos/2026-12-24 lunch.jpg", or with a number when that name is [taken].
String photoName(String day, String slot, Set<String> taken) {
  // Both come from the diary, but only plain names go into a file.
  final base = p.posix.join(
    'photos',
    '$day $slot'.replaceAll(RegExp('[^0-9A-Za-z -]'), ''),
  );
  var name = '$base.jpg';
  for (var i = 2; !taken.add(name); i++) {
    name = '$base $i.jpg';
  }
  return name;
}
