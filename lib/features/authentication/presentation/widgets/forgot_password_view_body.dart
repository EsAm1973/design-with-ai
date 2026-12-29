import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_auth_header.dart';
import '../../../../generated/l10n.dart';
import 'forgot_password_form.dart';

class ForgotPasswordViewBody extends StatelessWidget {
  const ForgotPasswordViewBody({super.key});

  static const double _maxContentWidth = 440;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsetsDirectional.fromSTEB(29.w, 8.h, 29.w, 24.h),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppAuthHeader(title: s.forgotPasswordHeading),
              SizedBox(height: 32.h),
              const ForgotPasswordForm(),
            ],
          ),
        ),
      ),
    );
  }
}
