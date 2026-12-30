import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_product_card.dart';
import '../../../../core/widgets/app_section_filter_header.dart';
import '../../../../core/widgets/app_status_views.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/similar_product_model.dart';
import 'product_details_localization_ext.dart';

class ProductSimilarSection extends StatelessWidget {
  const ProductSimilarSection({
    super.key,
    required this.totalItemsLabel,
    required this.products,
    required this.isCompact,
    required this.isSortActive,
    required this.isFilterActive,
    required this.onSortPressed,
    required this.onFilterPressed,
    required this.onResetFilters,
    required this.onProductTap,
  });

  final String totalItemsLabel;
  final List<SimilarProductModel> products;
  final bool isCompact;
  final bool isSortActive;
  final bool isFilterActive;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;
  final VoidCallback onResetFilters;
  final ValueChanged<SimilarProductModel> onProductTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final itemsTitle = isFilterActive
        ? s.wishlistFilteredItemsCount('${products.length}')
        : s.wishlistItemsCount(totalItemsLabel);
    final cardWidth = isCompact ? 164.w : 184.0;
    final imageHeight = isCompact ? 136.h : 152.0;
    final carouselHeight = imageHeight + 48.h + textScaler.scale(84.sp);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          child: Text(
            s.productSimilarToTitle,
            style: AppTextStyles.semiBold20.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 4.h, 16.w, 12.h),
          child: AppSectionFilterHeader(
            title: itemsTitle,
            sortLabel: s.sortLabel,
            filterLabel: s.filterLabel,
            onSortPressed: onSortPressed,
            onFilterPressed: onFilterPressed,
            isSortActive: isSortActive,
            isFilterActive: isFilterActive,
          ),
        ),
        if (products.isEmpty)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            child: AppFeedbackView(
              icon: Icons.filter_alt_off_rounded,
              message: s.productSimilarNoResults,
              actionLabel: s.wishlistResetFiltersAction,
              onActionPressed: onResetFilters,
            ),
          )
        else
          SizedBox(
            height: carouselHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 6.h),
              itemCount: products.length,
              separatorBuilder: (_, _) => SizedBox(width: 16.w),
              itemBuilder: (context, index) {
                final item = products[index];
                return Align(
                  alignment: AlignmentDirectional.topStart,
                  child: SizedBox(
                    width: cardWidth,
                    child: AppProductCard(
                      imagePath: item.imagePath,
                      title: item.key.localizedTitle(s),
                      description: item.key.localizedDescription(s),
                      priceText: item.formattedPrice,
                      variant: AppProductCardVariant.grid,
                      imageHeight: imageHeight,
                      rating: item.rating,
                      reviewCount: item.reviewCount,
                      formattedReviewCount: item.formattedReviewCount,
                      ratingSemanticLabel: s.productRatingSemantic(
                        item.rating.toStringAsFixed(1),
                        item.reviewCount,
                      ),
                      cacheWidth: 340,
                      cacheHeight: 280,
                      onTap: () => onProductTap(item),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
