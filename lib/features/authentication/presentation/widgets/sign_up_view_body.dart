import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/app_auth_header.dart';
import '../../../../core/widgets/auth_footer_link.dart';
import '../../../../core/widgets/auth_social_section.dart';
import '../../../../generated/l10n.dart';
import '../manager/sign_up_cubit/sign_up_cubit.dart';
import '../manager/sign_up_cubit/sign_up_state.dart';
import 'sign_up_form.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  static const double _maxContentWidth = 440;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocListener<SignUpCubit, SignUpState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == SignUpStatus.success,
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
                AppAuthHeader(title: s.signUpHeading),
                SizedBox(height: 33.h),
                const SignUpForm(),
                SizedBox(height: 40.h),
                const AuthSocialSection(),
                SizedBox(height: 16.h),
                AuthFooterLink(
                  promptText: s.alreadyHaveAccount,
                  actionText: s.loginButton,
                  onActionPressed: () => context.go(AppRoutes.login),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
