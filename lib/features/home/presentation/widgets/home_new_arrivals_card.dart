import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_promo_action_button.dart';
import '../../../../generated/l10n.dart';

class HomeNewArrivalsCard extends StatelessWidget {
  const HomeNewArrivalsCard({
    super.key,
    required this.imagePath,
    required this.onViewAllPressed,
  });

  final String imagePath;
  final VoidCallback onViewAllPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;
    final s = S.of(context);

    return Material(
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
        side: isDark
            ? BorderSide(color: ext.cardBorder, width: 1)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onViewAllPressed,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: 343 / 200,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                cacheWidth: 686,
                cacheHeight: 400,
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.w, 8.h, 12.w, 16.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 4.h,
                      children: [
                        Text(
                          s.newArrivalsTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.medium20.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          s.summerCollectionsSubtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.regular16.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AppPromoActionButton(
                    label: s.viewAll,
                    variant: AppPromoActionVariant.filled,
                    onPressed: onViewAllPressed,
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
