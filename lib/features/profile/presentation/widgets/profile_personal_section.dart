import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators/profile_validators.dart';
import '../../../../core/widgets/app_labeled_text_field.dart';
import '../../../../generated/l10n.dart';
import 'profile_section_header.dart';

class ProfilePersonalSection extends StatelessWidget {
  const ProfilePersonalSection({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.emailFocusNode,
    required this.pincodeFocusNode,
    required this.enabled,
    required this.onChanged,
    required this.onChangePasswordPressed,
    this.emailErrorText,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode emailFocusNode;
  final FocusNode pincodeFocusNode;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final VoidCallback onChangePasswordPressed;
  final String? emailErrorText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileSectionHeader(
          title: s.profilePersonalDetailsTitle,
          isPrimary: true,
        ),
        SizedBox(height: 20.h),
        AppLabeledTextField(
          label: s.profileEmailLabel,
          controller: emailController,
          focusNode: emailFocusNode,
          hintText: s.profileEmailHint,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          textDirection: TextDirection.ltr,
          autocorrect: false,
          enableSuggestions: false,
          enabled: enabled,
          errorText: emailErrorText,
          validator: (value) => ProfileValidators.validateEmail(
            value,
            emptyMessage: s.emailRequiredError,
            invalidEmailMessage: s.invalidEmailError,
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => pincodeFocusNode.requestFocus(),
        ),
        SizedBox(height: 28.h),
        AppLabeledTextField(
          label: s.profilePasswordLabel,
          controller: passwordController,
          hintText: '',
          obscureText: true,
          readOnly: true,
          enabled: enabled,
          autocorrect: false,
          enableSuggestions: false,
          textDirection: TextDirection.ltr,
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: enabled ? onChangePasswordPressed : null,
            style: TextButton.styleFrom(
              foregroundColor: colorScheme.primary,
              minimumSize: const Size(48, 48),
              padding: EdgeInsetsDirectional.symmetric(horizontal: 4.w),
              tapTargetSize: MaterialTapTargetSize.padded,
            ),
            child: Text(
              s.profileChangePasswordAction,
              style: AppTextStyles.medium12.copyWith(
                color: colorScheme.primary,
                decoration: TextDecoration.underline,
                decorationColor: colorScheme.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
