import 'package:design_with_ai/core/utils/validators/profile_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfileValidators', () {
    test('normalizes Eastern Arabic and Persian digits to Latin', () {
      expect(ProfileValidators.normalizeArabicDigits('٤٥٠١١٦'), '450116');
      expect(ProfileValidators.normalizeArabicDigits('۴۵۰۱۱۶'), '450116');
      expect(ProfileValidators.normalizeNumericInput('  ٤٥٠١١٦  '), '450116');
    });

    test('validateEmail trims and validates email format', () {
      expect(
        ProfileValidators.validateEmail(
          '  aashifa@gmail.com  ',
          emptyMessage: 'empty',
          invalidEmailMessage: 'invalid',
        ),
        isNull,
      );
      expect(
        ProfileValidators.validateEmail(
          '   ',
          emptyMessage: 'empty',
          invalidEmailMessage: 'invalid',
        ),
        'empty',
      );
      expect(
        ProfileValidators.validateEmail(
          'not-an-email',
          emptyMessage: 'empty',
          invalidEmailMessage: 'invalid',
        ),
        'invalid',
      );
    });

    test('validateRequired rejects null, empty, and whitespace-only', () {
      expect(
        ProfileValidators.validateRequired(null, emptyMessage: 'required'),
        'required',
      );
      expect(
        ProfileValidators.validateRequired('   ', emptyMessage: 'required'),
        'required',
      );
      expect(
        ProfileValidators.validateRequired('London', emptyMessage: 'required'),
        isNull,
      );
    });

    test('validateRequiredNumeric handles Arabic digits and whitespace', () {
      expect(
        ProfileValidators.validateRequiredNumeric(
          '   ',
          emptyMessage: 'required',
        ),
        'required',
      );
      expect(
        ProfileValidators.validateRequiredNumeric(
          '٤٥٠١١٦',
          emptyMessage: 'required',
        ),
        isNull,
      );
    });

    test('validateSelection rejects null and empty strings', () {
      expect(
        ProfileValidators.validateSelection(null, emptyMessage: 'required'),
        'required',
      );
      expect(
        ProfileValidators.validateSelection('', emptyMessage: 'required'),
        'required',
      );
      expect(
        ProfileValidators.validateSelection('N1 2LL', emptyMessage: 'required'),
        isNull,
      );
    });
  });
}
