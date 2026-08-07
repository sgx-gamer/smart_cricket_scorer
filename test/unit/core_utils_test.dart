import 'package:flutter_test/flutter_test.dart';

import 'package:smart_cricket_scorer/core/error/result.dart';
import 'package:smart_cricket_scorer/core/error/failures.dart';
import 'package:smart_cricket_scorer/core/utils/validators.dart';

void main() {
  group('Result', () {
    test('Success.when returns onSuccess branch', () {
      const result = Success<int>(42);
      final value = result.when(
        onSuccess: (data) => data * 2,
        onFailure: (_) => -1,
      );
      expect(value, 84);
      expect(result.isSuccess, isTrue);
    });

    test('Error.when returns onFailure branch', () {
      const result = Error<int>(ValidationFailure('bad input'));
      final value = result.when(
        onSuccess: (data) => data,
        onFailure: (f) => -1,
      );
      expect(value, -1);
      expect(result.isFailure, isTrue);
      expect(result.failureOrNull, isA<ValidationFailure>());
    });
  });

  group('Validators', () {
    test('email rejects invalid format', () {
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('user@example.com'), isNull);
    });

    test('required rejects empty/whitespace', () {
      expect(Validators.required(''), isNotNull);
      expect(Validators.required('   '), isNotNull);
      expect(Validators.required('value'), isNull);
    });

    test('strongPassword enforces complexity rules', () {
      expect(Validators.strongPassword('weak'), isNotNull);
      expect(Validators.strongPassword('StrongPass1!'), isNull);
    });
  });
}
