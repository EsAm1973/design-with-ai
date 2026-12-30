import 'auth_validators.dart';

abstract final class ProfileValidators {
  static final RegExp _nonEmptyRegex = RegExp(r'\S');

  static const Map<String, String> _arabicDigitsMap = {
    '٠': '0',
    '١': '1',
    '٢': '2',
    '٣': '3',
    '٤': '4',
    '٥': '5',
    '٦': '6',
    '٧': '7',
    '٨': '8',
    '٩': '9',
    '۰': '0',
    '۱': '1',
    '۲': '2',
    '۳': '3',
    '۴': '4',
    '۵': '5',
    '۶': '6',
    '۷': '7',
    '۸': '8',
    '۹': '9',
  };

  /// Converts Eastern Arabic-Indic and Persian digits to Latin ASCII digits.
  static String normalizeArabicDigits(String value) {
    final buffer = StringBuffer();
    for (final rune in value.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(_arabicDigitsMap[char] ?? char);
    }
    return buffer.toString();
  }

  /// Trims input and normalizes Arabic digits for numeric/code fields.
  static String normalizeNumericInput(String value) {
    return normalizeArabicDigits(value).trim();
  }

  /// Validates an email address using [AuthValidators.validateEmail].
  static String? validateEmail(
    String? value, {
    required String emptyMessage,
    required String invalidEmailMessage,
  }) {
    return AuthValidators.validateEmail(
      value,
      emptyMessage: emptyMessage,
      invalidEmailMessage: invalidEmailMessage,
    );
  }

  /// Validates that a trimmed text field is not empty.
  static String? validateRequired(
    String? value, {
    required String emptyMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (!_nonEmptyRegex.hasMatch(trimmed)) {
      return emptyMessage;
    }
    return null;
  }

  /// Validates that a required numeric/code field is non-empty after normalizing digits.
  static String? validateRequiredNumeric(
    String? value, {
    required String emptyMessage,
  }) {
    final normalized = normalizeNumericInput(value ?? '');
    if (!_nonEmptyRegex.hasMatch(normalized)) {
      return emptyMessage;
    }
    return null;
  }

  /// Validates that a dropdown selection is present.
  static String? validateSelection(
    String? value, {
    required String emptyMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return emptyMessage;
    }
    return null;
  }
}
