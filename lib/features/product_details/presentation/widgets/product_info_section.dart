import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_rating_row.dart';
import '../../../../generated/l10n.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.reviewCount,
    required this.formattedReviewCount,
    required this.formattedOldPrice,
    required this.formattedCurrentPrice,
    required this.discountPercent,
    required this.description,
    required this.isDescriptionExpanded,
    required this.onToggleDescription,
  });

  final String title;
  final String subtitle;
  final double rating;
  final int reviewCount;
  final String formattedReviewCount;
  final String formattedOldPrice;
  final String formattedCurrentPrice;
  final int discountPercent;
  final String description;
  final bool isDescriptionExpanded;
  final VoidCallback onToggleDescription;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: AppTextStyles.semiBold20.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          subtitle,
          style: AppTextStyles.regular14.copyWith(color: colorScheme.onSurface),
        ),
        SizedBox(height: 8.h),
        AppRatingRow(
          rating: rating,
          reviewCount: reviewCount,
          formattedReviewCount: formattedReviewCount,
          starSize: 18.r,
          spacing: 8.w,
          textStyle: AppTextStyles.medium14,
          textColor: ext.chipBorder,
          semanticLabel: s.productRatingSemantic(
            rating.toStringAsFixed(1),
            reviewCount,
          ),
        ),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 4.h,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              formattedOldPrice,
              style: AppTextStyles.regular14.copyWith(
                color: ext.textPriceOld,
                decoration: TextDecoration.lineThrough,
                decorationColor: ext.textPriceOld,
              ),
            ),
            Text(
              formattedCurrentPrice,
              style: AppTextStyles.medium14.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            Text(
              s.productDiscountOffSpaced(discountPercent),
              style: AppTextStyles.semiBold14.copyWith(color: ext.accentPink),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          s.productDetailsTitle,
          style: AppTextStyles.medium14.copyWith(color: colorScheme.onSurface),
        ),
        SizedBox(height: 4.h),
        _ExpandableDescriptionText(
          description: description,
          isExpanded: isDescriptionExpanded,
          moreLabel: s.productDescriptionMore,
          lessLabel: s.productDescriptionLess,
          onToggle: onToggleDescription,
        ),
      ],
    );
  }
}

class _ExpandableDescriptionText extends StatelessWidget {
  const _ExpandableDescriptionText({
    required this.description,
    required this.isExpanded,
    required this.moreLabel,
    required this.lessLabel,
    required this.onToggle,
  });

  static const int _collapsedCharLimit = 225;

  final String description;
  final bool isExpanded;
  final String moreLabel;
  final String lessLabel;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final baseStyle = AppTextStyles.regular12.copyWith(
      color: colorScheme.onSurface,
    );
    final needsTruncation = description.length > _collapsedCharLimit;

    if (!needsTruncation) {
      return Text(description, style: baseStyle);
    }

    final displayText = isExpanded
        ? '$description '
        : _truncateAtWordBoundary(description, _collapsedCharLimit);

    return Semantics(
      button: true,
      hint: isExpanded ? lessLabel : moreLabel,
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(4.r),
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(vertical: 2.h),
          child: Text.rich(
            TextSpan(
              style: baseStyle,
              children: [
                TextSpan(text: displayText),
                if (!isExpanded)
                  TextSpan(
                    text: ' ...',
                    style: baseStyle.copyWith(color: ext.chipBorder),
                  ),
                TextSpan(
                  text: isExpanded ? lessLabel : moreLabel,
                  style: baseStyle.copyWith(color: ext.accentPink),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _truncateAtWordBoundary(String text, int maxChars) {
    if (text.length <= maxChars) return text;
    final slice = text.substring(0, maxChars);
    final lastSpace = slice.lastIndexOf(' ');
    if (lastSpace > maxChars ~/ 2) {
      return slice.substring(0, lastSpace);
    }
    return slice;
  }
}
