import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme_extension.dart';
import 'app_text_field.dart';

class AuthIdentifierField extends StatelessWidget {
  const AuthIdentifierField({
    super.key,
    this.fieldKey,
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.enabled = true,
    this.textInputAction = TextInputAction.next,
    this.prefixIconAsset = 'assets/icons/ic_user.svg',
    this.autofillHints = const [AutofillHints.username, AutofillHints.email],
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final GlobalKey<FormFieldState<String>>? fieldKey;
  final TextEditingController controller;
  final String hintText;
  final FocusNode? focusNode;
  final bool enabled;
  final TextInputAction textInputAction;
  final String prefixIconAsset;
  final Iterable<String> autofillHints;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final iconColor = context.appColors.inputIcon;

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final hasText = value.text.isNotEmpty;
        return AppTextField(
          fieldKey: fieldKey,
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          hintText: hintText,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.emailAddress,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          textDirection: hasText ? TextDirection.ltr : null,
          prefixIcon: SvgPicture.asset(
            prefixIconAsset,
            width: 24.r,
            height: 24.r,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            excludeFromSemantics: true,
          ),
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
        );
      },
    );
  }
}
