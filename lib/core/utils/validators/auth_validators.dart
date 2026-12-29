abstract final class AuthValidators {
  static final RegExp _nonEmptyRegex = RegExp(r'\S');
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _minPasswordLengthRegex = RegExp(
    r'^.{8,}$',
    dotAll: true,
  );

  /// Validates a username or email field.
  ///
  /// Trims input; requires a non-empty value; if the value contains `@`,
  /// validates email format against [_emailRegex].
  static String? validateUsernameOrEmail(
    String? value, {
    required String emptyMessage,
    required String invalidEmailMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (!_nonEmptyRegex.hasMatch(trimmed)) {
      return emptyMessage;
    }
    if (trimmed.contains('@') && !_emailRegex.hasMatch(trimmed)) {
      return invalidEmailMessage;
    }
    return null;
  }

  /// Validates an email address field.
  ///
  /// Trims input; requires a non-empty value matching [_emailRegex].
  static String? validateEmail(
    String? value, {
    required String emptyMessage,
    required String invalidEmailMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (!_nonEmptyRegex.hasMatch(trimmed)) {
      return emptyMessage;
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return invalidEmailMessage;
    }
    return null;
  }

  /// Validates a password field.
  ///
  /// Requires a non-empty value and at least 8 characters.
  static String? validatePassword(
    String? value, {
    required String emptyMessage,
    required String minLengthMessage,
  }) {
    final raw = value ?? '';
    if (!_nonEmptyRegex.hasMatch(raw)) {
      return emptyMessage;
    }
    if (!_minPasswordLengthRegex.hasMatch(raw)) {
      return minLengthMessage;
    }
    return null;
  }

  /// Validates a confirm-password field against [password].
  ///
  /// Requires a non-empty value and an exact match with [password].
  static String? validateConfirmPassword(
    String? value, {
    required String password,
    required String emptyMessage,
    required String mismatchMessage,
  }) {
    final raw = value ?? '';
    if (!_nonEmptyRegex.hasMatch(raw)) {
      return emptyMessage;
    }
    if (raw != password) {
      return mismatchMessage;
    }
    return null;
  }
}
