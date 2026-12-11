import 'dart:convert';

import 'package:flutter/foundation.dart';

class ApiLogger {
  ApiLogger._();

  static const _hiddenKeys = {
    'password',
    'token',
    'accessToken',
    'refreshToken',
  };

  static void request(String method, String url, Map<String, dynamic> body) {
    _log('➡️ $method $url\n   body: ${jsonEncode(_mask(body))}');
  }

  static void response(String url, int status, String body, Duration took) {
    final icon = status >= 200 && status < 300 ? '✅' : '❌';
    _log(
      '$icon $status $url (${took.inMilliseconds} ms)\n'
      '   response: ${_maskJson(body)}',
    );
  }

  static void failure(String url, String reason) {
    _log('⚠️ FAILED $url\n   reason: $reason');
  }

  static void _log(String message) {
    if (kDebugMode) debugPrint('[API] $message');
  }

  static String _maskJson(String body) {
    try {
      return jsonEncode(_mask(jsonDecode(body)));
    } on FormatException {
      return body;
    }
  }

  static dynamic _mask(dynamic value) {
    if (value is Map) {
      return value.map(
        (k, v) => MapEntry(k, _hiddenKeys.contains(k) ? '******' : _mask(v)),
      );
    }
    if (value is List) return value.map(_mask).toList();
    return value;
  }
}
