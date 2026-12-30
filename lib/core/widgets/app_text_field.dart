import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.fieldKey,
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.prefixIcon,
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
    this.fillColor,
    this.borderColor,
    this.borderRadius,
    this.contentPadding,
    this.textStyle,
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final GlobalKey<FormFieldState<String>>? fieldKey;
  final TextEditingController controller;
  final String hintText;
  final FocusNode? focusNode;
  final Widget? prefixIcon;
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
  final Color? fillColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? textStyle;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final customRadius = borderRadius;
    final customBorderColor = borderColor;

    OutlineInputBorder? buildBorder({Color? color, double width = 1}) {
      if (customRadius == null && customBorderColor == null) return null;
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(customRadius ?? 10.r),
        borderSide: BorderSide(
          color: color ?? colorScheme.outline,
          width: width,
        ),
      );
    }

    return TextFormField(
      key: fieldKey,
      controller: controller,
      focusNode: focusNode,
      validator: validator,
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
      textAlign: TextAlign.start,
      onTap: onTap,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      style:
          textStyle ??
          AppTextStyles.medium14.copyWith(color: colorScheme.onSurface),
      decoration: InputDecoration(
        hintText: hintText,
        errorText: errorText,
        errorMaxLines: 2,
        fillColor: fillColor,
        border: buildBorder(color: customBorderColor),
        enabledBorder: buildBorder(color: customBorderColor),
        focusedBorder: buildBorder(color: colorScheme.primary, width: 1.5),
        errorBorder: buildBorder(color: colorScheme.error, width: 1.5),
        focusedErrorBorder: buildBorder(color: colorScheme.error, width: 1.5),
        contentPadding:
            contentPadding ??
            EdgeInsetsDirectional.symmetric(horizontal: 12.w, vertical: 17.h),
        prefixIcon: prefixIcon == null
            ? null
            : Padding(
                padding: EdgeInsetsDirectional.only(start: 11.w, end: 6.w),
                child: SizedBox(
                  width: 24.r,
                  height: 24.r,
                  child: Center(child: prefixIcon),
                ),
              ),
        prefixIconConstraints: prefixIcon == null
            ? null
            : BoxConstraints(minWidth: 41.w, minHeight: 55.h),
        suffixIcon: suffixIcon,
        suffixIconConstraints: suffixIcon == null
            ? null
            : BoxConstraints(minWidth: 48.w, minHeight: 48.h),
      ),
    );
  }
}
