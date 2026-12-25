import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Answers requests in order from [replies] and records what was sent.
class FakeHttp implements HttpClientAdapter {
  FakeHttp(this.replies);

  /// Each entry is a status and body, or an error to throw.
  final List<Object> replies;
  final requests = <RequestOptions>[];
  final bodies = <String>[];

  Map<String, Object?> json(int i) =>
      jsonDecode(bodies[i]) as Map<String, Object?>;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final bytes = <int>[];
    if (requestStream != null) await requestStream.forEach(bytes.addAll);
    bodies.add(utf8.decode(bytes, allowMalformed: true));
    final r = replies.removeAt(0);
    if (r is! (int, Object)) throw r;
    return ResponseBody.fromString(
      r.$2 is String ? r.$2 as String : jsonEncode(r.$2),
      r.$1,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
