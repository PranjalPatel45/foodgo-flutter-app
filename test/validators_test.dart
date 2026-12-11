import 'package:demo_project/core/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('emailOrMobile', () {
    test('empty is rejected', () {
      expect(Validators.emailOrMobile(''), isNotNull);
    });
    test('valid email passes', () {
      expect(Validators.emailOrMobile('user@example.com'), isNull);
    });
    test('bad email is rejected', () {
      expect(Validators.emailOrMobile('user@'), isNotNull);
    });
    test('valid 10-digit mobile passes', () {
      expect(Validators.emailOrMobile('9876543210'), isNull);
    });
    test('short mobile is rejected', () {
      expect(Validators.emailOrMobile('98765'), isNotNull);
    });
  });

  group('password', () {
    test('empty is rejected', () => expect(Validators.password(''), isNotNull));
    test(
      'short is rejected',
      () => expect(Validators.password('12345'), isNotNull),
    );
    test(
      '6+ chars passes',
      () => expect(Validators.password('123456'), isNull),
    );
  });
}
