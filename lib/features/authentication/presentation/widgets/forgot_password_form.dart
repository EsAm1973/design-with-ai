import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/auth_failure.dart';
import '../../../../core/utils/validators/auth_validators.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/auth_error_banner.dart';
import '../../../../core/widgets/auth_identifier_field.dart';
import '../../../../generated/l10n.dart';
import '../manager/forgot_password_cubit/forgot_password_cubit.dart';
import '../manager/forgot_password_cubit/forgot_password_state.dart';
import 'forgot_password_notice.dart';
import 'forgot_password_success_banner.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();

  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final cubit = context.read<ForgotPasswordCubit>();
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
    cubit.submit(email: _emailController.text);
  }

  void _handleEmailChanged(String _) {
    context.read<ForgotPasswordCubit>().clearFeedback();
  }

  String _resolveErrorMessage(S s, AuthErrorCode code) {
    return switch (code) {
      AuthErrorCode.genericForgotPasswordFailed => s.forgotPasswordGenericError,
      AuthErrorCode.genericLoginFailed => s.loginGenericError,
      AuthErrorCode.accountAlreadyExists => s.accountAlreadyExistsError,
      AuthErrorCode.genericSignUpFailed => s.signUpGenericError,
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
            BlocSelector<ForgotPasswordCubit, ForgotPasswordState, bool>(
              selector: (state) => state.isLoading,
              builder: (context, isLoading) {
                return AuthIdentifierField(
                  controller: _emailController,
                  focusNode: _emailFocusNode,
                  enabled: !isLoading,
                  hintText: s.enterEmailHint,
                  prefixIconAsset: 'assets/icons/ic_mail.svg',
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.done,
                  validator: (value) => AuthValidators.validateEmail(
                    value,
                    emptyMessage: s.emailRequiredError,
                    invalidEmailMessage: s.invalidEmailError,
                  ),
                  onChanged: _handleEmailChanged,
                  onFieldSubmitted: (_) => _handleSubmit(),
                );
              },
            ),
            SizedBox(height: 26.h),
            const ForgotPasswordNotice(),
            BlocSelector<
              ForgotPasswordCubit,
              ForgotPasswordState,
              ({ForgotPasswordStatus status, AuthErrorCode? errorCode})
            >(
              selector: (state) =>
                  (status: state.status, errorCode: state.errorCode),
              builder: (context, feedback) {
                if (feedback.status == ForgotPasswordStatus.failure &&
                    feedback.errorCode != null) {
                  return Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: 12.h,
                      bottom: 16.h,
                    ),
                    child: AuthErrorBanner(
                      message: _resolveErrorMessage(s, feedback.errorCode!),
                    ),
                  );
                }
                if (feedback.status == ForgotPasswordStatus.success) {
                  return Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: 12.h,
                      bottom: 16.h,
                    ),
                    child: ForgotPasswordSuccessBanner(
                      message: s.forgotPasswordSuccessMessage,
                    ),
                  );
                }
                return SizedBox(height: 26.h);
              },
            ),
            BlocSelector<ForgotPasswordCubit, ForgotPasswordState, bool>(
              selector: (state) => state.isLoading,
              builder: (context, isLoading) {
                return AppPrimaryButton(
                  label: s.submitButton,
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
