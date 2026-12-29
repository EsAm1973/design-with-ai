import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/auth_failure.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators/auth_validators.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/auth_error_banner.dart';
import '../../../../core/widgets/auth_identifier_field.dart';
import '../../../../core/widgets/auth_password_field.dart';
import '../../../../generated/l10n.dart';
import '../manager/login_cubit/login_cubit.dart';
import '../manager/login_cubit/login_state.dart';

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
      AuthErrorCode.accountAlreadyExists => s.accountAlreadyExistsError,
      AuthErrorCode.genericSignUpFailed => s.signUpGenericError,
      AuthErrorCode.genericForgotPasswordFailed => s.forgotPasswordGenericError,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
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
                return AuthIdentifierField(
                  controller: _identifierController,
                  focusNode: _identifierFocusNode,
                  enabled: !isLoading,
                  hintText: s.usernameOrEmailHint,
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
                return AuthPasswordField(
                  controller: _passwordController,
                  focusNode: _passwordFocusNode,
                  enabled: !fieldState.isLoading,
                  hintText: s.passwordHint,
                  obscureText: fieldState.obscurePassword,
                  showPasswordTooltip: s.showPasswordTooltip,
                  hidePasswordTooltip: s.hidePasswordTooltip,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  onToggleVisibility: () =>
                      context.read<LoginCubit>().togglePasswordVisibility(),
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
