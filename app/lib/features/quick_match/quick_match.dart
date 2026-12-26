import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_litert/flutter_litert.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:image/image.dart' as img;
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;

import '../../core/state.dart';
import '../../core/text.dart';
import '../../l10n/app_localizations.dart';

/// The photo half of SigLIP 2 (Apache-2.0), pinned to one revision. The dish
/// vectors in assets/quick_match come from the text half of the same model.
const quickMatchUrl =
    'https://huggingface.co/litert-community/SigLIP2-base-patch16-224/resolve/'
    '93716993cac555d3dbbf5e72887083d37427fa1e/siglip2_base_224_fp16.tflite';
const quickMatchBytes = 185437744;
const quickMatchSha256 =
    'a30ebb7b3ee15eaa68a18f9ab6a2ed740c15c343d25d898dc482317473320854';

const _side = 224;

sealed class QuickMatchState {
  const QuickMatchState();
}

/// Why the download ended early.
enum DownloadProblem {
  /// The part that arrived is kept, so it can go on from there.
  stopped,

  /// As [stopped], because the phone is full.
  full,

  /// The file was wrong and is gone, so it starts again.
  damaged,
}

class QuickMatchAbsent extends QuickMatchState {
  const QuickMatchAbsent({
    bool failed = false,
    DownloadProblem? problem,
    this.missing = quickMatchBytes,
    this.tries = 1,
  }) : problem = problem ?? (failed ? DownloadProblem.stopped : null);

  final DownloadProblem? problem;

  /// The bytes that had not arrived when it failed.
  final int missing;

  /// How often the download failed in a row.
  final int tries;

  bool get failed => problem != null;
}

/// What went wrong with the download and what to do.
String quickMatchProblem(AppLocalizations l, QuickMatchAbsent s) =>
    l.again(s.tries, switch (s.problem!) {
      DownloadProblem.stopped => l.quickMatchFailed,
      DownloadProblem.full => l.quickMatchFull((s.missing / 1e6).ceil()),
      DownloadProblem.damaged => l.quickMatchDamaged,
    });

class QuickMatchLoading extends QuickMatchState {
  const QuickMatchLoading(this.progress);

  final double progress;
}

class QuickMatchReady extends QuickMatchState {
  const QuickMatchReady(this.model);

  final File model;
}

/// Downloads, checks and removes the model. Nothing starts by itself.
class QuickMatchModel extends Notifier<QuickMatchState> {
  CancelToken? _cancel;
  int _tries = 0;

  /// Ends when the last download has let go of its file.
  Future<void> _last = Future.value();

  File get _file =>
      File(p.join(ref.read(appDirProvider).path, 'quick-match.tflite'));
  File get _part => File('${_file.path}.part');

  @override
  QuickMatchState build() {
    ref.onDispose(() => _cancel?.cancel());
    if (_file.existsSync()) return QuickMatchReady(_file);
    // The app was closed during a download.
    return QuickMatchAbsent(failed: _part.existsSync());
  }

  Future<void> download() {
    if (state is! QuickMatchAbsent) return _last;
    final cancel = _cancel = CancelToken();
    final have = _part.existsSync() ? _part.lengthSync() : 0;
    state = QuickMatchLoading(min(1, have / quickMatchBytes));
    return _last = _last.then((_) => _download(_file, _part, cancel));
  }

  Future<void> _download(File file, File part, CancelToken cancel) async {
    DownloadProblem? problem;
    try {
      await fetch(part, cancel);
      if (await part.length() < quickMatchBytes) {
        throw const HttpException('The file ended early');
      }
      final ok = await _matches(part.path);
      if (!ok) throw const FormatException('Checksum mismatch');
      if (!cancel.isCancelled) await part.rename(file.path);
    } on FormatException {
      problem = DownloadProblem.damaged;
    } on FileSystemException catch (e) {
      const noSpace = 28;
      problem = e.osError?.errorCode == noSpace
          ? DownloadProblem.full
          : DownloadProblem.stopped;
    } on Object {
      problem = DownloadProblem.stopped;
    }
    if (!ref.mounted) return;
    if (cancel.isCancelled || problem == DownloadProblem.damaged) {
      for (final f in [part, file]) {
        if (f.existsSync()) await f.delete();
      }
    }
    // After a cancel the state belongs to what came next.
    if (cancel.isCancelled || !ref.mounted) return;
    if (problem == null) {
      state = QuickMatchReady(file);
      return;
    }
    final have = part.existsSync() ? part.lengthSync() : 0;
    state = QuickMatchAbsent(
      problem: problem,
      missing: quickMatchBytes - have,
      tries: ++_tries,
    );
  }

  @visibleForTesting
  Future<void> fetch(File part, CancelToken cancel) async {
    var have = part.existsSync() ? await part.length() : 0;
    if (have >= quickMatchBytes) return;
    final dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 20)));
    try {
      final r = await dio.get<ResponseBody>(
        quickMatchUrl,
        cancelToken: cancel,
        options: Options(
          responseType: ResponseType.stream,
          headers: {if (have > 0) 'Range': 'bytes=$have-'},
          receiveTimeout: const Duration(seconds: 60),
        ),
      );
      // A server that ignores the range sends the file from the start.
      final resumed = r.statusCode == 206;
      if (!resumed) have = 0;
      final sink = part.openWrite(
        mode: resumed ? FileMode.append : FileMode.write,
      );
      try {
        var shown = 0;
        await for (final chunk in r.data!.stream) {
          sink.add(chunk);
          have += chunk.length;
          if (have > quickMatchBytes) {
            throw const FormatException('The file is too large');
          }
          if (have - shown > 1 << 20) {
            shown = have;
            // Waits for the disk, so memory stays low.
            await sink.flush();
            if (ref.mounted && !cancel.isCancelled) {
              state = QuickMatchLoading(have / quickMatchBytes);
            }
          }
        }
      } finally {
        await sink.close();
      }
    } finally {
      dio.close();
    }
  }

  /// Stops at once and leaves nothing behind.
  void cancel() {
    if (state is! QuickMatchLoading) return;
    _cancel?.cancel();
    _tries = 0;
    state = const QuickMatchAbsent();
  }

  /// Deletes the model, or the part of it that has arrived.
  Future<void> remove() async {
    for (final f in [_file, _part]) {
      if (f.existsSync()) await f.delete();
    }
    _tries = 0;
    state = const QuickMatchAbsent();
  }
}

Future<bool> _matches(String path) => Isolate.run(() async {
  final digest = await sha256.bind(File(path).openRead()).first;
  return digest.toString() == quickMatchSha256;
});

final quickMatchProvider = NotifierProvider<QuickMatchModel, QuickMatchState>(
  QuickMatchModel.new,
);

class QuickMatchException implements Exception {
  const QuickMatchException();
}

/// Up to five foods that look like the photo, best first. Empty when the
/// photo does not look like food.
Future<List<Food>> suggestFoods(Ref ref, File model, Uint8List jpeg) async {
  final ids = [
    for (final id in jsonDecode(
      await rootBundle.loadString('assets/quick_match/foods.json'),
    ) as List<Object?>)
      id as String?,
  ];
  final data = await rootBundle.load('assets/quick_match/vectors.bin');
  final vectors = Uint8List.sublistView(data);
  final List<double> scores;
  try {
    scores = await scoreFoods(model.path, jpeg, vectors, ids.length);
  } on Object {
    throw const QuickMatchException();
  }
  final top = bestMatches(ids, scores);
  final foods = {
    for (final f in await ref.read(foodsProvider).byIds(top)) f.id: f,
  };
  return [for (final id in top) ?foods[id]];
}

final suggestFoodsProvider =
    Provider<Future<List<Food>> Function(File, Uint8List)>(
      (ref) =>
          (model, jpeg) => suggestFoods(ref, model, jpeg),
    );

/// The five best foods. A null id stands for something that is not food.
List<String> bestMatches(List<String?> ids, List<double> scores) {
  final order = [for (var i = 0; i < ids.length; i++) i]
    ..sort((a, b) => scores[b].compareTo(scores[a]));
  if (order.isEmpty || ids[order.first] == null) return const [];
  return [for (final i in order) ?ids[i]].take(5).toList();
}

/// How closely the photo matches each food, in the order of [vectors].
Future<List<double>> scoreFoods(
  String model,
  Uint8List jpeg,
  Uint8List vectors,
  int count,
) => Isolate.run(() {
  final photo = quickMatchInput(jpeg);
  // One core stays free, so the screen keeps moving.
  final threads = (Platform.numberOfProcessors - 1).clamp(1, 4);
  // The interpreter does not use its fast CPU path unless it is added here.
  final fast = XNNPackDelegate(
    options: XNNPackDelegateOptions(numThreads: threads),
  );
  final options = InterpreterOptions()
    ..threads = threads
    ..addDelegate(fast);
  final net = Interpreter.fromFile(File(model), options: options);
  try {
    net.allocateTensors();
    net.getInputTensor(0).data = Uint8List.sublistView(photo);
    net.invoke();
    final out = Float32List.fromList(
      Float32List.sublistView(Uint8List.fromList(net.getOutputTensor(0).data)),
    );
    final all = ByteData.sublistView(vectors);
    final size = out.length;
    return [
      for (var i = 0; i < count; i++)
        () {
          var dot = 0.0;
          for (var j = 0; j < size; j++) {
            dot += out[j] * all.getFloat32((i * size + j) * 4, Endian.little);
          }
          return dot;
        }(),
    ];
  } finally {
    net.close();
    fast.delete();
  }
});

/// The model wants 224 x 224 pixels, one colour plane after another, scaled
/// to -1..1.
Float32List quickMatchInput(Uint8List jpeg) {
  final small = img.copyResize(
    img.decodeImage(jpeg)!,
    width: _side,
    height: _side,
    interpolation: img.Interpolation.average,
  );
  final out = Float32List(3 * _side * _side);
  const plane = _side * _side;
  for (final px in small) {
    final i = px.y * _side + px.x;
    out[i] = px.r / 127.5 - 1;
    out[plane + i] = px.g / 127.5 - 1;
    out[2 * plane + i] = px.b / 127.5 - 1;
  }
  return out;
}
