import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';

class AppRatingRow extends StatelessWidget {
  const AppRatingRow({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.formattedReviewCount,
    this.semanticLabel,
    this.starCount = 5,
    this.starSize,
    this.spacing,
    this.textStyle,
    this.textColor,
  });

  static const String starFilledAsset = 'assets/icons/ic_star_filled.svg';
  static const String starEmptyAsset = 'assets/icons/ic_star_empty.svg';

  final double rating;
  final int reviewCount;
  final String? formattedReviewCount;
  final String? semanticLabel;
  final int starCount;
  final double? starSize;
  final double? spacing;
  final TextStyle? textStyle;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;
    final filledStars = rating.floor().clamp(0, starCount);
    final resolvedStarSize = starSize ?? 14.r;
    final resolvedSpacing = spacing ?? 4.w;
    final resolvedStyle = (textStyle ?? AppTextStyles.regular10).copyWith(
      color: textColor ?? ext.ratingCount,
    );

    return Semantics(
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < starCount; i++)
            SvgPicture.asset(
              i < filledStars ? starFilledAsset : starEmptyAsset,
              width: resolvedStarSize,
              height: resolvedStarSize,
              colorFilter: ColorFilter.mode(
                i < filledStars ? ext.ratingStar : ext.textSubtle,
                BlendMode.srcIn,
              ),
            ),
          SizedBox(width: resolvedSpacing),
          Flexible(
            child: Text(
              formattedReviewCount ?? '$reviewCount',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: resolvedStyle,
            ),
          ),
        ],
      ),
    );
  }
}
