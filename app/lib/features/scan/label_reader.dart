import 'dart:async';
import 'dart:isolate';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';

import 'table_sight.dart';
import 'text_finder.dart';
import 'text_reader.dart';

/// What was read from one picture of a packet.
class LabelLook {
  const LabelLook(this.reading, {this.table});

  final LabelReading reading;

  /// The part of the picture with the table, the right way up.
  final Pixels? table;
}

/// Reads packets on this phone. The models are in the app, so it works without
/// internet, and no picture leaves the phone.
class LabelReader {
  SendPort? _to;
  Isolate? _isolate;
  Future<void>? _starting;
  final _answers = ReceivePort();
  final _waiting = <int, Completer<Object?>>{};
  final _listeners = <int, void Function(TableSight)>{};
  var _last = 0;
  var _closed = false;

  /// [onSeen] hears where the table is, each time another row was read.
  Future<LabelLook> readLabel(
    Pixels photo, {
    void Function(TableSight)? onSeen,
  }) async => await _ask(photo, table: true, onSeen: onSeen) as LabelLook;

  /// All text on a picture, such as the front of a packet.
  Future<List<PrintedText>> readText(Pixels photo) async =>
      await _ask(photo, table: false) as List<PrintedText>;

  Future<Object?> _ask(
    Pixels photo, {
    required bool table,
    void Function(TableSight)? onSeen,
  }) async {
    await (_starting ??= _start());
    if (_closed) throw StateError('The reader is closed.');
    final id = ++_last;
    final done = _waiting[id] = Completer<Object?>();
    if (onSeen != null) _listeners[id] = onSeen;
    _to!.send((
      id,
      TransferableTypedData.fromList([photo.rgba]),
      photo.width,
      photo.height,
      table,
    ));
    return done.future.whenComplete(() => _listeners.remove(id));
  }

  Future<void> _start() async {
    const folder = 'assets/text_reader';
    final (finder, reader, short, letters) = await (
      rootBundle.load('$folder/finder.tflite'),
      rootBundle.load('$folder/reader.tflite'),
      rootBundle.load('$folder/reader_short.tflite'),
      rootBundle.loadString('$folder/letters.txt'),
    ).wait;
    final ready = Completer<SendPort>();
    _answers.listen((m) {
      switch (m) {
        case final SendPort port:
          ready.complete(port);
        case (final int id, final TableSight sight):
          _listeners[id]?.call(sight);
        case (final int id, final Object? answer):
          _waiting.remove(id)?.complete(answer);
        case (final int id, final String problem, _):
          _waiting.remove(id)?.completeError(StateError(problem));
        // The isolate itself has failed.
        case [final Object problem, _]:
          if (!ready.isCompleted) ready.completeError(problem);
          _failAll(problem);
      }
    });
    _isolate = await Isolate.spawn(_work, (
      _answers.sendPort,
      finder.buffer.asUint8List(finder.offsetInBytes, finder.lengthInBytes),
      reader.buffer.asUint8List(reader.offsetInBytes, reader.lengthInBytes),
      short.buffer.asUint8List(short.offsetInBytes, short.lengthInBytes),
      letters,
    ), onError: _answers.sendPort);
    _to = await ready.future;
    if (_closed) _stop();
  }

  void _failAll(Object problem) {
    for (final w in _waiting.values) {
      w.completeError(problem);
    }
    _waiting.clear();
  }

  void close() {
    if (_closed) return;
    _closed = true;
    _stop();
    _failAll(StateError('The reader is closed.'));
    _answers.close();
  }

  /// The isolate finishes its picture and then ends by itself.
  void _stop() {
    _to?.send(null);
    _isolate = null;
  }

  bool get isOpen => _isolate != null;
}

void _work((SendPort, Uint8List, Uint8List, Uint8List, String) start) {
  final (to, finder, reader, short, letters) = start;
  final engine = TextEngine(finder, reader, short, letters);
  final questions = ReceivePort();
  to.send(questions.sendPort);
  questions.listen((m) {
    if (m is! (int, TransferableTypedData, int, int, bool)) {
      engine.close();
      questions.close();
      return;
    }
    final (id, data, width, height, table) = m;
    try {
      final photo = Pixels(data.materialize().asUint8List(), width, height);
      to.send((
        id,
        table
            ? engine.readTable(photo, onSeen: (s) => to.send((id, s)))
            : engine.read(photo),
      ));
    } on Object catch (e) {
      to.send((id, '$e', null));
    }
  });
}

/// Opens with the first picture, and ends with the page that uses it.
final labelReaderProvider = Provider.autoDispose<LabelReader>((ref) {
  final reader = LabelReader();
  ref.onDispose(reader.close);
  return reader;
});

/// The longest side of a photo that is read. More would only take longer.
const labelPhotoSide = 2800;

/// Opens a photo file, the right way up. Null when it is not a picture.
Future<Pixels?> pixelsOf(Uint8List file) async {
  try {
    final buffer = await ui.ImmutableBuffer.fromUint8List(file);
    final codec = await ui.instantiateImageCodecWithSize(
      buffer,
      getTargetSize: (w, h) => w <= labelPhotoSide && h <= labelPhotoSide
          ? ui.TargetImageSize(width: w, height: h)
          : w > h
          ? ui.TargetImageSize(width: labelPhotoSide)
          : ui.TargetImageSize(height: labelPhotoSide),
    );
    final frame = await codec.getNextFrame();
    codec.dispose();
    return await pixelsOfImage(frame.image);
  } on Object {
    return null;
  }
}

/// Takes the pixels out of [image], and lets go of it.
Future<Pixels?> pixelsOfImage(ui.Image image) async {
  try {
    final data = await image.toByteData();
    return data == null
        ? null
        : Pixels(data.buffer.asUint8List(), image.width, image.height);
  } finally {
    image.dispose();
  }
}

/// A picture file of [photo], to show it.
Future<Uint8List?> pictureOf(Pixels photo) async {
  final done = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    photo.rgba,
    photo.width,
    photo.height,
    ui.PixelFormat.rgba8888,
    done.complete,
  );
  final image = await done.future;
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List();
  } finally {
    image.dispose();
  }
}
