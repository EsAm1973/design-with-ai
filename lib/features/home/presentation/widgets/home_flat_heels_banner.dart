import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_promo_action_button.dart';
import '../../../../generated/l10n.dart';

class HomeFlatHeelsBanner extends StatelessWidget {
  const HomeFlatHeelsBanner({
    super.key,
    required this.glitterAssetPath,
    required this.shoesAssetPath,
    required this.onVisitNowPressed,
  });

  final String glitterAssetPath;
  final String shoesAssetPath;
  final VoidCallback onVisitNowPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final s = S.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: isDark ? Border.all(color: ext.cardBorder, width: 1) : null,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: 172.h),
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(8.w, 8.h, 4.w, 8.h),
                child: ColoredBox(color: ext.promoNeutralSurface),
              ),
            ),
            PositionedDirectional(
              start: 0,
              top: 8.h,
              bottom: 8.h,
              width: 78.w,
              child: IgnorePointer(
                child: Transform.flip(
                  flipX: isRtl,
                  child: Image.asset(
                    glitterAssetPath,
                    fit: BoxFit.cover,
                    cacheWidth: 156,
                    cacheHeight: 312,
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              width: 11.w,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    colors: [ext.promoGoldStart, ext.promoGoldEnd],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 20.h, 16.w, 20.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Transform.flip(
                    flipX: isRtl,
                    child: Image.asset(
                      shoesAssetPath,
                      width: 136.w,
                      height: 108.h,
                      fit: BoxFit.contain,
                      cacheWidth: 288,
                      cacheHeight: 216,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            s.flatAndHeelsTitle,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.medium16.copyWith(
                              color: ext.textPrimarySoft,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            s.flatAndHeelsSubtitle,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.regular10.copyWith(
                              color: ext.textPrimarySoft,
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        AppPromoActionButton(
                          label: s.visitNow,
                          variant: AppPromoActionVariant.filled,
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          textStyle: AppTextStyles.medium12,
                          onPressed: onVisitNowPressed,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
