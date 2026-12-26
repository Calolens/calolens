import 'dart:async';

import 'package:dio/dio.dart';

enum AiErrorKind {
  /// The key is missing, wrong or lacks permission.
  auth,

  /// No credit left, or a spending limit was reached.
  payment,
  rateLimited,

  /// The model name is unknown to the provider.
  modelNotFound,

  /// The provider declined to answer.
  refused,
  tooLarge,
  network,
  timeout,

  /// The provider answered, but not in a form the app can use.
  badResponse,
  server,

  /// The model does not know the food.
  notFood,

  /// The recording holds no words.
  noSpeech,
  cancelled,
}

/// Any failure of an AI call. [detail] is safe to show: it never holds the key.
class AiException implements Exception {
  const AiException(this.kind, [this.detail]);

  final AiErrorKind kind;
  final String? detail;

  /// Maps transport and status errors. Never copies headers or the request.
  factory AiException.from(Object error) {
    if (error is AiException) return error;
    if (error is TimeoutException) {
      return const AiException(AiErrorKind.timeout);
    }
    if (error is! DioException) {
      return AiException(AiErrorKind.badResponse, error.runtimeType.toString());
    }
    final status = error.response?.statusCode;
    if (status != null) {
      final data = error.response?.data;
      return AiException(
        _declined(data) ? AiErrorKind.refused : kindForStatus(status),
        _message(data),
      );
    }
    return AiException(switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => AiErrorKind.timeout,
      DioExceptionType.cancel => AiErrorKind.cancelled,
      // For example a Wi-Fi login page instead of JSON.
      _ when error.error is FormatException => AiErrorKind.badResponse,
      _ => AiErrorKind.network,
    });
  }

  /// A reply that says itself that it failed.
  factory AiException.fromReply(Object? data) => AiException(
    _declined(data) ? AiErrorKind.refused : AiErrorKind.badResponse,
    _message(data),
  );

  /// Google's codes for an answer that its safety rules stopped.
  static bool _declined(Object? data) {
    final error = data is Map ? data['error'] : null;
    return error is Map &&
        const {
          'safety',
          'recitation',
          'language',
          'prohibited_content',
          'spii',
          'blocklist',
          'content_blocked',
        }.contains(error['code']);
  }

  static AiErrorKind kindForStatus(int status) => switch (status) {
    401 || 403 => AiErrorKind.auth,
    402 => AiErrorKind.payment,
    404 => AiErrorKind.modelNotFound,
    408 || 504 => AiErrorKind.timeout,
    413 => AiErrorKind.tooLarge,
    429 => AiErrorKind.rateLimited,
    >= 500 => AiErrorKind.server,
    _ => AiErrorKind.badResponse,
  };

  static String? _message(Object? data) {
    Object? m = data;
    if (m is Map) m = m['error'] ?? m['message'] ?? m['detail'];
    if (m is Map) m = m['message'];
    if (m is! String) return null;
    // Some services echo part of a wrong key back.
    final clean = m.replaceAll(
      RegExp(r'\b(sk[-_][\w-]{4,}|[\w-]{28,})'),
      '[hidden]',
    );
    return clean.length > 200 ? '${clean.substring(0, 200)}...' : clean;
  }

  @override
  String toString() =>
      'AiException(${kind.name}${detail == null ? '' : ': $detail'})';
}
