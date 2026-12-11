import 'dart:convert';

import 'package:demo_project/services/api_exception.dart';
import 'package:demo_project/services/auth_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  AuthService serviceReturning(int status, Object body) => AuthService(
    client: MockClient((_) async => http.Response(jsonEncode(body), status)),
  );

  test('login sends identifier and password, returns body on 200', () async {
    late Map<String, dynamic> sent;
    final service = AuthService(
      client: MockClient((request) async {
        sent = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(jsonEncode({'token': 'abc'}), 200);
      }),
    );

    final data = await service.login(
      identifier: 'a@b.com',
      password: 'secret1',
    );

    expect(sent, {'identifier': 'a@b.com', 'password': 'secret1'});
    expect(data['token'], 'abc');
  });

  test('401 shows the server error message', () async {
    final service = serviceReturning(401, {'error': 'Invalid credentials.'});
    expect(
      service.login(identifier: 'a@b.com', password: 'wrong12'),
      throwsA(
        isA<ApiException>()
            .having((e) => e.message, 'message', 'Invalid credentials.')
            .having((e) => e.statusCode, 'statusCode', 401),
      ),
    );
  });

  test('500 without a message shows a generic server error', () async {
    final service = serviceReturning(500, {});
    expect(
      service.login(identifier: 'a@b.com', password: 'secret1'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.message,
          'message',
          'Server error. Please try again later.',
        ),
      ),
    );
  });

  test('network failure shows a connection message', () async {
    final service = AuthService(
      client: MockClient((_) async => throw http.ClientException('no route')),
    );
    expect(
      service.login(identifier: 'a@b.com', password: 'secret1'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.message,
          'message',
          contains('Could not connect'),
        ),
      ),
    );
  });
}
