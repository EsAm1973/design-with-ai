import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/core/utils/validators/auth_validators.dart';
import 'package:design_with_ai/generated/l10n.dart';

void main() {
  group('AuthValidators', () {
    test('validateUsernameOrEmail handles required, username, and @ email regex in EN and AR', () async {
      for (final locale in const [Locale('en'), Locale('ar')]) {
        final s = await S.load(locale);

        expect(
          AuthValidators.validateUsernameOrEmail(
            null,
            emptyMessage: s.usernameOrEmailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          s.usernameOrEmailRequiredError,
        );
        expect(
          AuthValidators.validateUsernameOrEmail(
            '   ',
            emptyMessage: s.usernameOrEmailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          s.usernameOrEmailRequiredError,
        );

        // Plain usernames (no @)
        expect(
          AuthValidators.validateUsernameOrEmail(
            'zikola_99',
            emptyMessage: s.usernameOrEmailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          isNull,
        );

        // Valid emails (including surrounding spaces trimmed)
        expect(
          AuthValidators.validateUsernameOrEmail(
            '  user.name+tag@example.co  ',
            emptyMessage: s.usernameOrEmailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          isNull,
        );

        // Invalid emails containing @
        for (final invalid in [
          'user@',
          '@domain.com',
          'user@domain',
          'user@domain.c',
          'user name@domain.com',
          'a@@b.com',
        ]) {
          expect(
            AuthValidators.validateUsernameOrEmail(
              invalid,
              emptyMessage: s.usernameOrEmailRequiredError,
              invalidEmailMessage: s.invalidEmailError,
            ),
            s.invalidEmailError,
            reason: 'Expected "$invalid" to fail email validation',
          );
        }
      }
    });

    test(
      'validatePassword handles required and min 8 characters in EN and AR',
      () async {
        for (final locale in const [Locale('en'), Locale('ar')]) {
          final s = await S.load(locale);

          expect(
            AuthValidators.validatePassword(
              null,
              emptyMessage: s.passwordRequiredError,
              minLengthMessage: s.passwordMinLengthError,
            ),
            s.passwordRequiredError,
          );
          expect(
            AuthValidators.validatePassword(
              '',
              emptyMessage: s.passwordRequiredError,
              minLengthMessage: s.passwordMinLengthError,
            ),
            s.passwordRequiredError,
          );
          expect(
            AuthValidators.validatePassword(
              '   ',
              emptyMessage: s.passwordRequiredError,
              minLengthMessage: s.passwordMinLengthError,
            ),
            s.passwordRequiredError,
          );
          expect(
            AuthValidators.validatePassword(
              '1234567',
              emptyMessage: s.passwordRequiredError,
              minLengthMessage: s.passwordMinLengthError,
            ),
            s.passwordMinLengthError,
          );
          expect(
            AuthValidators.validatePassword(
              '12345678',
              emptyMessage: s.passwordRequiredError,
              minLengthMessage: s.passwordMinLengthError,
            ),
            isNull,
          );
          expect(
            AuthValidators.validatePassword(
              'P@ssw0rd!2026',
              emptyMessage: s.passwordRequiredError,
              minLengthMessage: s.passwordMinLengthError,
            ),
            isNull,
          );
        }
      },
    );

    test(
      'validateConfirmPassword handles required and exact match in EN and AR',
      () async {
        for (final locale in const [Locale('en'), Locale('ar')]) {
          final s = await S.load(locale);

          expect(
            AuthValidators.validateConfirmPassword(
              null,
              password: 'password123',
              emptyMessage: s.confirmPasswordRequiredError,
              mismatchMessage: s.passwordsDoNotMatchError,
            ),
            s.confirmPasswordRequiredError,
          );
          expect(
            AuthValidators.validateConfirmPassword(
              '   ',
              password: 'password123',
              emptyMessage: s.confirmPasswordRequiredError,
              mismatchMessage: s.passwordsDoNotMatchError,
            ),
            s.confirmPasswordRequiredError,
          );
          expect(
            AuthValidators.validateConfirmPassword(
              'different123',
              password: 'password123',
              emptyMessage: s.confirmPasswordRequiredError,
              mismatchMessage: s.passwordsDoNotMatchError,
            ),
            s.passwordsDoNotMatchError,
          );
          expect(
            AuthValidators.validateConfirmPassword(
              'password123',
              password: 'password123',
              emptyMessage: s.confirmPasswordRequiredError,
              mismatchMessage: s.passwordsDoNotMatchError,
            ),
            isNull,
          );
        }
      },
    );

    test(
      'validateEmail handles required, plain text, invalid, and valid emails in EN and AR',
      () async {
        for (final locale in const [Locale('en'), Locale('ar')]) {
          final s = await S.load(locale);

          expect(
            AuthValidators.validateEmail(
              null,
              emptyMessage: s.emailRequiredError,
              invalidEmailMessage: s.invalidEmailError,
            ),
            s.emailRequiredError,
          );
          expect(
            AuthValidators.validateEmail(
              '   ',
              emptyMessage: s.emailRequiredError,
              invalidEmailMessage: s.invalidEmailError,
            ),
            s.emailRequiredError,
          );

          for (final invalid in [
            'plainusername',
            'user@',
            '@domain.com',
            'user@domain',
            'user@domain.c',
            'user name@domain.com',
            'a@@b.com',
          ]) {
            expect(
              AuthValidators.validateEmail(
                invalid,
                emptyMessage: s.emailRequiredError,
                invalidEmailMessage: s.invalidEmailError,
              ),
              s.invalidEmailError,
              reason: 'Expected "$invalid" to fail validateEmail',
            );
          }

          expect(
            AuthValidators.validateEmail(
              '  user.name+tag@example.co  ',
              emptyMessage: s.emailRequiredError,
              invalidEmailMessage: s.invalidEmailError,
            ),
            isNull,
          );
        }
      },
    );

    test('validateEmail handles required, plain text, invalid, and valid emails in EN and AR', () async {
      for (final locale in const [Locale('en'), Locale('ar')]) {
        final s = await S.load(locale);

        expect(
          AuthValidators.validateEmail(
            null,
            emptyMessage: s.emailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          s.emailRequiredError,
        );
        expect(
          AuthValidators.validateEmail(
            '   ',
            emptyMessage: s.emailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          s.emailRequiredError,
        );

        for (final invalid in [
          'plainusername',
          'user@',
          '@domain.com',
          'user@domain',
          'user@domain.c',
          'user name@domain.com',
          'a@@b.com',
        ]) {
          expect(
            AuthValidators.validateEmail(
              invalid,
              emptyMessage: s.emailRequiredError,
              invalidEmailMessage: s.invalidEmailError,
            ),
            s.invalidEmailError,
            reason: 'Expected "$invalid" to fail validateEmail',
          );
        }

        expect(
          AuthValidators.validateEmail(
            '  user.name+tag@example.co  ',
            emptyMessage: s.emailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          isNull,
        );
      }
    });
  });
}
