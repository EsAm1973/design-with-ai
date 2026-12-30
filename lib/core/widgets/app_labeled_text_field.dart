import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import 'app_text_field.dart';

class AppLabeledTextField extends StatelessWidget {
  const AppLabeledTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.fieldKey,
    this.focusNode,
    this.suffixIcon,
    this.validator,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textDirection,
    this.labelSpacing,
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final GlobalKey<FormFieldState<String>>? fieldKey;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autocorrect;
  final bool enableSuggestions;
  final TextDirection? textDirection;
  final double? labelSpacing;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: labelSpacing ?? 15.h,
      children: [
        Text(
          label,
          style: AppTextStyles.regular12.copyWith(color: colorScheme.onSurface),
          textAlign: TextAlign.start,
        ),
        AppTextField(
          fieldKey: fieldKey,
          controller: controller,
          focusNode: focusNode,
          hintText: hintText,
          suffixIcon: suffixIcon,
          validator: validator,
          errorText: errorText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          inputFormatters: inputFormatters,
          textCapitalization: textCapitalization,
          obscureText: obscureText,
          enabled: enabled,
          readOnly: readOnly,
          autocorrect: autocorrect,
          enableSuggestions: enableSuggestions,
          textDirection: textDirection,
          fillColor: colorScheme.surface,
          borderColor: colorScheme.outlineVariant,
          borderRadius: 8.r,
          contentPadding: EdgeInsetsDirectional.symmetric(
            horizontal: 20.w,
            vertical: 15.h,
          ),
          textStyle: AppTextStyles.semiBold14.copyWith(
            color: colorScheme.onSurface,
          ),
          onTap: onTap,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
        ),
      ],
    );
  }
}
