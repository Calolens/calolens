import 'dart:io';
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Deletes the copies of photos, recordings and backups that the picker and
/// the recorder leave in the temporary folder. A picked photo there is the
/// original, with its place and time.
///
/// With [olderThan], newer files stay. Android can close the app while the
/// camera is open, and the photo is then waiting for the next start.
Future<void> clearTemporaryFiles({Duration? olderThan}) async {
  try {
    await clearFolder(await getTemporaryDirectory(), olderThan: olderThan);
  } on Exception {
    // The next start tries again.
  }
}

/// Reads a photo that was just picked and deletes the copies of the picker.
Future<Uint8List> takePhoto(XFile picked) async {
  try {
    return await picked.readAsBytes();
  } finally {
    await clearTemporaryFiles();
  }
}

/// Empties [dir], except for the names in [keep].
Future<void> clearFolder(
  Directory dir, {
  Duration? olderThan,
  Set<String> keep = const {},
}) async {
  final limit = olderThan == null ? null : DateTime.now().subtract(olderThan);
  await for (final f in dir.list()) {
    if (keep.contains(p.basename(f.path))) continue;
    try {
      if (limit == null || (await f.stat()).modified.isBefore(limit)) {
        await f.delete(recursive: true);
      }
    } on FileSystemException {
      // In use or already gone.
    }
  }
}
