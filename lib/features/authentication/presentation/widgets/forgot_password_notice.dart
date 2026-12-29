import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ForgotPasswordNotice extends StatelessWidget {
  const ForgotPasswordNotice({super.key});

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
        constraints: BoxConstraints(maxWidth: 282.w, minHeight: 48.h),
        child: Text.rich(
          TextSpan(
            style: baseStyle,
            children: [
              TextSpan(
                text: s.forgotPasswordNoticeStar,
                style: baseStyle.copyWith(color: ext.termsHighlight),
              ),
              TextSpan(text: s.forgotPasswordNoticeMessage),
            ],
          ),
          textAlign: TextAlign.start,
        ),
      ),
    );
  }
}
