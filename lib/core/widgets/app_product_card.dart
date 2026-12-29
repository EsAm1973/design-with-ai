import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';
import 'app_rating_row.dart';

enum AppProductCardVariant { full, compact }

class AppProductCard extends StatelessWidget {
  const AppProductCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.priceText,
    required this.oldPriceText,
    required this.discountText,
    required this.onTap,
    this.variant = AppProductCardVariant.full,
    this.description,
    this.rating,
    this.reviewCount,
    this.ratingSemanticLabel,
    this.cacheWidth,
    this.cacheHeight,
  });

  final String imagePath;
  final String title;
  final String priceText;
  final String oldPriceText;
  final String discountText;
  final VoidCallback? onTap;
  final AppProductCardVariant variant;
  final String? description;
  final double? rating;
  final int? reviewCount;
  final String? ratingSemanticLabel;
  final int? cacheWidth;
  final int? cacheHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;
    final isFull = variant == AppProductCardVariant.full;

    final cardWidth = isFull ? 170.w : 142.w;
    final imageHeight = isFull ? 124.h : 100.h;
    final oldPriceColor = isFull ? ext.textSubtle : ext.textPriceOld;

    return SizedBox(
      width: cardWidth,
      child: Material(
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: Image.asset(
                  imagePath,
                  width: cardWidth,
                  height: imageHeight,
                  fit: BoxFit.cover,
                  cacheWidth: cacheWidth,
                  cacheHeight: cacheHeight,
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  4.w,
                  isFull ? 8.h : 4.h,
                  4.w,
                  4.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: isFull ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          (isFull
                                  ? AppTextStyles.medium12
                                  : AppTextStyles.regular12)
                              .copyWith(color: colorScheme.onSurface),
                    ),
                    if (isFull &&
                        description != null &&
                        description!.isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      Text(
                        description!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.regular10.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                    SizedBox(height: 4.h),
                    Text(
                      priceText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.medium12.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            oldPriceText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.light12.copyWith(
                              color: oldPriceColor,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: ext.textPriceOld,
                            ),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            discountText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.regular10.copyWith(
                              color: ext.discountCoral,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (isFull && rating != null && reviewCount != null) ...[
                      SizedBox(height: 4.h),
                      AppRatingRow(
                        rating: rating!,
                        reviewCount: reviewCount!,
                        semanticLabel: ratingSemanticLabel,
                      ),
                    ],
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
