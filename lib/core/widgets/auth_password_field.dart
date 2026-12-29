import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme_extension.dart';
import 'app_text_field.dart';

class AuthPasswordField extends StatelessWidget {
  const AuthPasswordField({
    super.key,
    this.fieldKey,
    required this.controller,
    required this.hintText,
    required this.obscureText,
    required this.showPasswordTooltip,
    required this.hidePasswordTooltip,
    required this.onToggleVisibility,
    this.focusNode,
    this.enabled = true,
    this.textInputAction = TextInputAction.done,
    this.autofillHints = const [AutofillHints.password],
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final GlobalKey<FormFieldState<String>>? fieldKey;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final String showPasswordTooltip;
  final String hidePasswordTooltip;
  final VoidCallback onToggleVisibility;
  final FocusNode? focusNode;
  final bool enabled;
  final TextInputAction textInputAction;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final iconColor = context.appColors.inputIcon;

    return AppTextField(
      fieldKey: fieldKey,
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      hintText: hintText,
      obscureText: obscureText,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      prefixIcon: SvgPicture.asset(
        'assets/icons/ic_lock.svg',
        width: 16.r,
        height: 20.r,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        excludeFromSemantics: true,
      ),
      suffixIcon: IconButton(
        tooltip: obscureText ? showPasswordTooltip : hidePasswordTooltip,
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        onPressed: enabled ? onToggleVisibility : null,
        icon: SvgPicture.asset(
          obscureText
              ? 'assets/icons/ic_eye.svg'
              : 'assets/icons/ic_eye_off.svg',
          width: 20.r,
          height: 20.r,
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          excludeFromSemantics: true,
        ),
      ),
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
    );
  }
}
