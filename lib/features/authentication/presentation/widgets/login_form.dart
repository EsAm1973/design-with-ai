import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/auth_failure.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/utils/validators/auth_validators.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../generated/l10n.dart';
import '../manager/login_cubit/login_cubit.dart';
import '../manager/login_cubit/login_state.dart';
import 'auth_error_banner.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key, required this.onForgotPassword});

  final VoidCallback onForgotPassword;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _identifierFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    _identifierFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final cubit = context.read<LoginCubit>();
    if (cubit.state.isLoading) return;

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      if (_autovalidateMode != AutovalidateMode.onUserInteraction) {
        setState(() {
          _autovalidateMode = AutovalidateMode.onUserInteraction;
        });
      }
      return;
    }

    FocusScope.of(context).unfocus();
    cubit.login(
      identifier: _identifierController.text,
      password: _passwordController.text,
    );
  }

  void _handleInputChanged(String _) {
    context.read<LoginCubit>().clearError();
  }

  String _resolveErrorMessage(S s, AuthErrorCode code) {
    return switch (code) {
      AuthErrorCode.genericLoginFailed => s.loginGenericError,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);

    return AutofillGroup(
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidateMode,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocSelector<LoginCubit, LoginState, bool>(
              selector: (state) => state.isLoading,
              builder: (context, isLoading) {
                return _IdentifierTextField(
                  controller: _identifierController,
                  focusNode: _identifierFocusNode,
                  enabled: !isLoading,
                  hintText: s.usernameOrEmailHint,
                  iconColor: ext.inputIcon,
                  validator: (value) => AuthValidators.validateUsernameOrEmail(
                    value,
                    emptyMessage: s.usernameOrEmailRequiredError,
                    invalidEmailMessage: s.invalidEmailError,
                  ),
                  onChanged: _handleInputChanged,
                  onFieldSubmitted: (_) => _passwordFocusNode.requestFocus(),
                );
              },
            ),
            SizedBox(height: 31.h),
            BlocSelector<
              LoginCubit,
              LoginState,
              ({bool isLoading, bool obscurePassword})
            >(
              selector: (state) => (
                isLoading: state.isLoading,
                obscurePassword: state.obscurePassword,
              ),
              builder: (context, fieldState) {
                return AppTextField(
                  controller: _passwordController,
                  focusNode: _passwordFocusNode,
                  enabled: !fieldState.isLoading,
                  hintText: s.passwordHint,
                  obscureText: fieldState.obscurePassword,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  prefixIcon: SvgPicture.asset(
                    'assets/icons/ic_lock.svg',
                    width: 16.r,
                    height: 20.r,
                    colorFilter: ColorFilter.mode(
                      ext.inputIcon,
                      BlendMode.srcIn,
                    ),
                    excludeFromSemantics: true,
                  ),
                  suffixIcon: IconButton(
                    tooltip: fieldState.obscurePassword
                        ? s.showPasswordTooltip
                        : s.hidePasswordTooltip,
                    constraints: const BoxConstraints(
                      minWidth: 48,
                      minHeight: 48,
                    ),
                    onPressed: fieldState.isLoading
                        ? null
                        : () => context
                              .read<LoginCubit>()
                              .togglePasswordVisibility(),
                    icon: SvgPicture.asset(
                      fieldState.obscurePassword
                          ? 'assets/icons/ic_eye.svg'
                          : 'assets/icons/ic_eye_off.svg',
                      width: 20.r,
                      height: 20.r,
                      colorFilter: ColorFilter.mode(
                        ext.inputIcon,
                        BlendMode.srcIn,
                      ),
                      excludeFromSemantics: true,
                    ),
                  ),
                  validator: (value) => AuthValidators.validatePassword(
                    value,
                    emptyMessage: s.passwordRequiredError,
                    minLengthMessage: s.passwordMinLengthError,
                  ),
                  onChanged: _handleInputChanged,
                  onFieldSubmitted: (_) => _handleSubmit(),
                );
              },
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: widget.onForgotPassword,
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.primary,
                  alignment: AlignmentDirectional.topEnd,
                  minimumSize: const Size(48, 48),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: EdgeInsetsDirectional.only(top: 9.h, start: 8.w),
                ),
                child: Text(
                  s.forgotPassword,
                  style: AppTextStyles.regular12.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
            BlocSelector<LoginCubit, LoginState, AuthErrorCode?>(
              selector: (state) => state.errorCode,
              builder: (context, errorCode) {
                if (errorCode == null) {
                  return SizedBox(height: 28.h);
                }
                return Padding(
                  padding: EdgeInsetsDirectional.only(top: 4.h, bottom: 16.h),
                  child: AuthErrorBanner(
                    message: _resolveErrorMessage(s, errorCode),
                  ),
                );
              },
            ),
            BlocSelector<LoginCubit, LoginState, bool>(
              selector: (state) => state.isLoading,
              builder: (context, isLoading) {
                return AppPrimaryButton(
                  label: s.loginButton,
                  isLoading: isLoading,
                  borderRadius: 4.r,
                  onPressed: _handleSubmit,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _IdentifierTextField extends StatelessWidget {
  const _IdentifierTextField({
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.hintText,
    required this.iconColor,
    required this.validator,
    required this.onChanged,
    required this.onFieldSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final String hintText;
  final Color iconColor;
  final FormFieldValidator<String> validator;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final hasText = value.text.isNotEmpty;
        return AppTextField(
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          hintText: hintText,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.username, AutofillHints.email],
          textDirection: hasText ? TextDirection.ltr : null,
          prefixIcon: SvgPicture.asset(
            'assets/icons/ic_user.svg',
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
