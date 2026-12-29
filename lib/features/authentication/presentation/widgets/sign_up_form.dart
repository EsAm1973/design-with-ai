import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/auth_failure.dart';
import '../../../../core/utils/validators/auth_validators.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/auth_error_banner.dart';
import '../../../../core/widgets/auth_identifier_field.dart';
import '../../../../core/widgets/auth_password_field.dart';
import '../../../../generated/l10n.dart';
import '../manager/sign_up_cubit/sign_up_cubit.dart';
import '../manager/sign_up_cubit/sign_up_state.dart';
import 'sign_up_terms_notice.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> _confirmPasswordFieldKey =
      GlobalKey<FormFieldState<String>>();
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _identifierFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmPasswordFocusNode = FocusNode();

  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _identifierFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final cubit = context.read<SignUpCubit>();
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
    cubit.signUp(
      identifier: _identifierController.text,
      password: _passwordController.text,
    );
  }

  void _handleInputChanged(String _) {
    context.read<SignUpCubit>().clearError();
  }

  void _handlePasswordChanged(String value) {
    context.read<SignUpCubit>().clearError();
    if (_confirmPasswordController.text.isNotEmpty ||
        _autovalidateMode == AutovalidateMode.onUserInteraction) {
      _confirmPasswordFieldKey.currentState?.validate();
    }
  }

  String _resolveErrorMessage(S s, AuthErrorCode code) {
    return switch (code) {
      AuthErrorCode.accountAlreadyExists => s.accountAlreadyExistsError,
      AuthErrorCode.genericSignUpFailed => s.signUpGenericError,
      AuthErrorCode.genericLoginFailed => s.loginGenericError,
      AuthErrorCode.genericForgotPasswordFailed => s.forgotPasswordGenericError,
    };
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return AutofillGroup(
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidateMode,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocSelector<SignUpCubit, SignUpState, bool>(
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
              SignUpCubit,
              SignUpState,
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
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.newPassword],
                  onToggleVisibility: () =>
                      context.read<SignUpCubit>().togglePasswordVisibility(),
                  validator: (value) => AuthValidators.validatePassword(
                    value,
                    emptyMessage: s.passwordRequiredError,
                    minLengthMessage: s.passwordMinLengthError,
                  ),
                  onChanged: _handlePasswordChanged,
                  onFieldSubmitted: (_) =>
                      _confirmPasswordFocusNode.requestFocus(),
                );
              },
            ),
            SizedBox(height: 31.h),
            BlocSelector<
              SignUpCubit,
              SignUpState,
              ({bool isLoading, bool obscureConfirmPassword})
            >(
              selector: (state) => (
                isLoading: state.isLoading,
                obscureConfirmPassword: state.obscureConfirmPassword,
              ),
              builder: (context, fieldState) {
                return AuthPasswordField(
                  fieldKey: _confirmPasswordFieldKey,
                  controller: _confirmPasswordController,
                  focusNode: _confirmPasswordFocusNode,
                  enabled: !fieldState.isLoading,
                  hintText: s.confirmPasswordHint,
                  obscureText: fieldState.obscureConfirmPassword,
                  showPasswordTooltip: s.showPasswordTooltip,
                  hidePasswordTooltip: s.hidePasswordTooltip,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.newPassword],
                  onToggleVisibility: () => context
                      .read<SignUpCubit>()
                      .toggleConfirmPasswordVisibility(),
                  validator: (value) => AuthValidators.validateConfirmPassword(
                    value,
                    password: _passwordController.text,
                    emptyMessage: s.confirmPasswordRequiredError,
                    mismatchMessage: s.passwordsDoNotMatchError,
                  ),
                  onChanged: _handleInputChanged,
                  onFieldSubmitted: (_) => _handleSubmit(),
                );
              },
            ),
            SizedBox(height: 19.h),
            const SignUpTermsNotice(),
            BlocSelector<SignUpCubit, SignUpState, AuthErrorCode?>(
              selector: (state) => state.errorCode,
              builder: (context, errorCode) {
                if (errorCode == null) {
                  return SizedBox(height: 38.h);
                }
                return Padding(
                  padding: EdgeInsetsDirectional.only(top: 16.h, bottom: 16.h),
                  child: AuthErrorBanner(
                    message: _resolveErrorMessage(s, errorCode),
                  ),
                );
              },
            ),
            BlocSelector<SignUpCubit, SignUpState, bool>(
              selector: (state) => state.isLoading,
              builder: (context, isLoading) {
                return AppPrimaryButton(
                  label: s.createAccountButton,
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
