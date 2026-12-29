import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class SignUpTermsNotice extends StatelessWidget {
  const SignUpTermsNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;
    final s = S.of(context);
    final baseStyle = AppTextStyles.regular12.copyWith(
      color: ext.textSecondary,
    );

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 264.w),
        child: Text.rich(
          TextSpan(
            style: baseStyle,
            children: [
              TextSpan(text: s.signUpTermsPrefix),
              TextSpan(
                text: s.signUpTermsHighlight,
                style: baseStyle.copyWith(color: ext.termsHighlight),
              ),
              TextSpan(text: s.signUpTermsSuffix),
            ],
          ),
          textAlign: TextAlign.start,
        ),
      ),
    );
  }
}
