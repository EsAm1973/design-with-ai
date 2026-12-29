import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/app_auth_header.dart';
import '../../../../core/widgets/auth_footer_link.dart';
import '../../../../core/widgets/auth_social_section.dart';
import '../../../../generated/l10n.dart';
import '../manager/login_cubit/login_cubit.dart';
import '../manager/login_cubit/login_state.dart';
import 'login_form.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  static const double _maxContentWidth = 440;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == LoginStatus.success,
      listener: (context, state) {
        context.go(AppRoutes.welcome);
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
                AppAuthHeader(title: s.loginTitle),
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
                  onActionPressed: () => context.go(AppRoutes.signUp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
