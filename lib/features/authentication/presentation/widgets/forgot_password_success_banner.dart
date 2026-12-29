import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';

class ForgotPasswordSuccessBanner extends StatelessWidget {
  const ForgotPasswordSuccessBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;

    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ext.successContainer,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: ext.success.withValues(alpha: 0.4)),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 12.w,
            vertical: 10.h,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.w,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 18.r,
                color: ext.success,
              ),
              Expanded(
                child: Text(
                  message,
                  style: AppTextStyles.medium12.copyWith(
                    color: ext.onSuccessContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
