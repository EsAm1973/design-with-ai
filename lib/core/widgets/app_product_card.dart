import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';
import 'app_rating_row.dart';

enum AppProductCardVariant { full, compact, grid }

class AppProductCard extends StatelessWidget {
  const AppProductCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.priceText,
    required this.onTap,
    this.oldPriceText,
    this.discountText,
    this.variant = AppProductCardVariant.full,
    this.description,
    this.rating,
    this.reviewCount,
    this.formattedReviewCount,
    this.ratingSemanticLabel,
    this.imageHeight,
    this.cacheWidth,
    this.cacheHeight,
  });

  final String imagePath;
  final String title;
  final String priceText;
  final String? oldPriceText;
  final String? discountText;
  final VoidCallback? onTap;
  final AppProductCardVariant variant;
  final String? description;
  final double? rating;
  final int? reviewCount;
  final String? formattedReviewCount;
  final String? ratingSemanticLabel;
  final double? imageHeight;
  final int? cacheWidth;
  final int? cacheHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;
    final isFull = variant == AppProductCardVariant.full;
    final isGrid = variant == AppProductCardVariant.grid;

    final cardRadius = isGrid ? 8.r : 6.r;
    final imageRadius = isGrid ? 8.r : 4.r;
    final resolvedImageHeight =
        imageHeight ?? (isGrid ? 136.h : (isFull ? 124.h : 100.h));
    final oldPriceColor = isFull ? ext.textSubtle : ext.textPriceOld;
    final hasDiscountRow =
        (oldPriceText != null && oldPriceText!.isNotEmpty) ||
        (discountText != null && discountText!.isNotEmpty);

    final titleStyle = switch (variant) {
      AppProductCardVariant.grid => AppTextStyles.medium16,
      AppProductCardVariant.full => AppTextStyles.medium12,
      AppProductCardVariant.compact => AppTextStyles.regular12,
    };

    final contentPadding = isGrid
        ? EdgeInsetsDirectional.fromSTEB(8.w, 8.h, 8.w, 8.h)
        : EdgeInsetsDirectional.fromSTEB(4.w, isFull ? 8.h : 4.h, 4.w, 4.h);

    final materialCard = Material(
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardRadius),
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
              borderRadius: BorderRadius.circular(imageRadius),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                height: resolvedImageHeight,
                fit: BoxFit.cover,
                cacheWidth: cacheWidth,
                cacheHeight: cacheHeight,
              ),
            ),
            Padding(
              padding: contentPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: isFull || isGrid ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle.copyWith(color: colorScheme.onSurface),
                  ),
                  if ((isFull || isGrid) &&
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
                  if (hasDiscountRow)
                    Row(
                      children: [
                        if (oldPriceText != null && oldPriceText!.isNotEmpty)
                          Flexible(
                            child: Text(
                              oldPriceText!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.light12.copyWith(
                                color: oldPriceColor,
                                decoration: TextDecoration.lineThrough,
                                decorationColor: ext.textPriceOld,
                              ),
                            ),
                          ),
                        if (oldPriceText != null &&
                            oldPriceText!.isNotEmpty &&
                            discountText != null &&
                            discountText!.isNotEmpty)
                          SizedBox(width: 4.w),
                        if (discountText != null && discountText!.isNotEmpty)
                          Flexible(
                            child: Text(
                              discountText!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.regular10.copyWith(
                                color: ext.discountCoral,
                              ),
                            ),
                          ),
                      ],
                    ),
                  if ((isFull || isGrid) &&
                      rating != null &&
                      reviewCount != null) ...[
                    SizedBox(height: 4.h),
                    AppRatingRow(
                      rating: rating!,
                      reviewCount: reviewCount!,
                      formattedReviewCount: formattedReviewCount,
                      semanticLabel: ratingSemanticLabel,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final cardContent = isGrid && !isDark
        ? DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(cardRadius),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withValues(alpha: 0.15),
                  offset: const Offset(0, 2),
                  blurRadius: 2,
                ),
              ],
            ),
            child: materialCard,
          )
        : materialCard;

    if (isGrid) return cardContent;
    return SizedBox(width: isFull ? 170.w : 142.w, child: cardContent);
  }
}
