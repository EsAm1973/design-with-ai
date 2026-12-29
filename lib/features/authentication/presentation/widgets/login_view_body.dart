import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../manager/login_cubit/login_cubit.dart';
import '../manager/login_cubit/login_state.dart';
import 'auth_footer_link.dart';
import 'auth_social_section.dart';
import 'login_form.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  static const double _maxContentWidth = 440;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == LoginStatus.success,
      listener: (context, state) {
        context.go(AppRoutes.main);
      },
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsetsDirectional.fromSTEB(29.w, 19.h, 29.w, 24.h),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.loginTitle,
                  style: AppTextStyles.bold36.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 33.h),
                LoginForm(
                  onForgotPassword: () =>
                      context.push(AppRoutes.forgotPassword),
                ),
                SizedBox(height: 75.h),
                const AuthSocialSection(),
                SizedBox(height: 16.h),
                AuthFooterLink(
                  promptText: s.createAnAccount,
                  actionText: s.signUp,
                  onActionPressed: () => context.push(AppRoutes.signUp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
