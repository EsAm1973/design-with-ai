import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../generated/l10n.dart';

class WelcomeBottomOverlay extends StatelessWidget {
  const WelcomeBottomOverlay({super.key, this.onGetStarted});

  static const double _maxContentWidth = 440;

  final VoidCallback? onGetStarted;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final s = S.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            appColors.heroOverlayScrim.withValues(alpha: 0),
            appColors.heroOverlayScrim,
            appColors.heroOverlayScrim,
          ],
          stops: const [0.0, 0.24, 1.0],
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: 34.h),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(36.w, 68.h, 36.w, 0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxContentWidth),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    s.welcomeHeadline,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.semiBold34.copyWith(
                      color: appColors.onHeroTitle,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    s.welcomeSubtitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.regular14Relaxed.copyWith(
                      color: appColors.onHeroSubtitle,
                    ),
                  ),
                  SizedBox(height: 42.h),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 17.w),
                    child: AppPrimaryButton(
                      label: s.welcomeGetStarted,
                      height: 55.h < 48 ? 48 : 55.h,
                      textStyle: AppTextStyles.semiBold23,
                      onPressed: onGetStarted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
