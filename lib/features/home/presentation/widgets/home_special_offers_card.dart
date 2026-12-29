import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class HomeSpecialOffersCard extends StatelessWidget {
  const HomeSpecialOffersCard({
    super.key,
    required this.imagePath,
    required this.onTap,
  });

  static const String badgeAssetPath =
      'assets/images/home_special_offers_badge@3x.png';

  final String imagePath;
  final VoidCallback onTap;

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
        borderRadius: BorderRadius.circular(6.r),
        side: isDark
            ? BorderSide(color: ext.cardBorder, width: 1)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 8.w,
            vertical: 12.h,
          ),
          child: Row(
            spacing: 24.w,
            children: [
              Image.asset(
                imagePath,
                width: 75.w,
                height: 60.h,
                fit: BoxFit.contain,
                cacheWidth: 150,
                cacheHeight: 120,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8.h,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8.w,
                      children: [
                        Flexible(
                          child: Text(
                            s.specialOffersTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.medium16.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                        Image.asset(
                          badgeAssetPath,
                          width: 20.r,
                          height: 20.r,
                          fit: BoxFit.contain,
                          cacheWidth: 60,
                          cacheHeight: 60,
                        ),
                      ],
                    ),
                    Text(
                      s.specialOffersSubtitle,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.light12.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
