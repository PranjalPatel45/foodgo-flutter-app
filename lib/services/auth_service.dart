import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/api_config.dart';
import 'api_exception.dart';
import 'api_logger.dart';

class AuthService {
  AuthService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<Map<String, dynamic>> login({
    required String identifier,
    required String password,
  }) {
    return _post(ApiConfig.login, {
      'identifier': identifier,
      'password': password,
    });
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String mobile,
    required String gender,
  }) {
    return _post(ApiConfig.register, {
      'name': name,
      'email': email,
      'password': password,
      'mobile': mobile,
      'gender': gender,
    });
  }

  Future<Map<String, dynamic>> _post(
    String url,
    Map<String, String> body,
  ) async {
    ApiLogger.request('POST', url, body);
    final stopwatch = Stopwatch()..start();
    final http.Response response;
    try {
      response = await _client
          .post(
            Uri.parse(url),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(ApiConfig.timeout);
    } on TimeoutException {
      ApiLogger.failure(url, 'Timeout after ${stopwatch.elapsed.inSeconds}s');
      throw const ApiException('Server is taking too long. Please try again.');
    } on http.ClientException catch (e) {
      ApiLogger.failure(url, e.message);
      throw const ApiException(
        'Could not connect. Please check your internet and try again.',
      );
    }

    ApiLogger.response(
      url,
      response.statusCode,
      response.body,
      stopwatch.elapsed,
    );
    final data = _decode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    }
    throw ApiException(
      _errorMessage(data, response.statusCode),
      statusCode: response.statusCode,
    );
  }

  Map<String, dynamic> _decode(String body) {
    try {
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
    } on FormatException {
      return <String, dynamic>{};
    }
  }

  String _errorMessage(Map<String, dynamic> data, int statusCode) {
    final message = data['error'] ?? data['message'];
    if (message is String && message.trim().isNotEmpty) return message;
    if (statusCode >= 500) return 'Server error. Please try again later.';
    return 'Something went wrong. Please try again.';
  }
}
