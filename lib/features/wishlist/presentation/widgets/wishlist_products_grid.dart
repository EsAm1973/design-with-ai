import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_product_card.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/wishlist_product_model.dart';
import 'wishlist_localization_ext.dart';

/// Pure-Flutter lazy sliver staggered masonry grid matching the alternating
/// short/tall card heights from the Trending Products / Wishlist Figma frame.
class WishlistProductsGrid extends StatelessWidget {
  const WishlistProductsGrid({
    super.key,
    required this.products,
    required this.crossAxisCount,
    required this.isCompact,
    required this.onProductTap,
  });

  final List<WishlistProductModel> products;
  final int crossAxisCount;
  final bool isCompact;
  final ValueChanged<WishlistProductModel> onProductTap;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final blockSize = crossAxisCount * 2;
    final blockCount = (products.length + blockSize - 1) ~/ blockSize;
    final shortImageHeight = isCompact ? 136.h : 160.0;
    final tallImageHeight = isCompact ? 196.h : 224.0;
    final gapHorizontal = isCompact ? 16.w : 16.0;
    final gapVertical = isCompact ? 16.h : 16.0;

    return SliverList.separated(
      itemCount: blockCount,
      separatorBuilder: (_, _) => SizedBox(height: gapVertical),
      itemBuilder: (context, blockIndex) {
        final baseIndex = blockIndex * blockSize;
        return _StaggeredGridBlock(
          products: products,
          baseIndex: baseIndex,
          crossAxisCount: crossAxisCount,
          shortImageHeight: shortImageHeight,
          tallImageHeight: tallImageHeight,
          gapHorizontal: gapHorizontal,
          gapVertical: gapVertical,
          l10n: s,
          onProductTap: onProductTap,
        );
      },
    );
  }
}

class _StaggeredGridBlock extends StatelessWidget {
  const _StaggeredGridBlock({
    required this.products,
    required this.baseIndex,
    required this.crossAxisCount,
    required this.shortImageHeight,
    required this.tallImageHeight,
    required this.gapHorizontal,
    required this.gapVertical,
    required this.l10n,
    required this.onProductTap,
  });

  final List<WishlistProductModel> products;
  final int baseIndex;
  final int crossAxisCount;
  final double shortImageHeight;
  final double tallImageHeight;
  final double gapHorizontal;
  final double gapVertical;
  final S l10n;
  final ValueChanged<WishlistProductModel> onProductTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: gapHorizontal,
      children: [
        for (var col = 0; col < crossAxisCount; col++)
          Expanded(
            child: _StaggeredGridColumn(
              products: products,
              topIndex: baseIndex + col,
              bottomIndex: baseIndex + crossAxisCount + col,
              topIsTall: col.isOdd,
              shortImageHeight: shortImageHeight,
              tallImageHeight: tallImageHeight,
              gapVertical: gapVertical,
              l10n: l10n,
              onProductTap: onProductTap,
            ),
          ),
      ],
    );
  }
}

class _StaggeredGridColumn extends StatelessWidget {
  const _StaggeredGridColumn({
    required this.products,
    required this.topIndex,
    required this.bottomIndex,
    required this.topIsTall,
    required this.shortImageHeight,
    required this.tallImageHeight,
    required this.gapVertical,
    required this.l10n,
    required this.onProductTap,
  });

  final List<WishlistProductModel> products;
  final int topIndex;
  final int bottomIndex;
  final bool topIsTall;
  final double shortImageHeight;
  final double tallImageHeight;
  final double gapVertical;
  final S l10n;
  final ValueChanged<WishlistProductModel> onProductTap;

  @override
  Widget build(BuildContext context) {
    if (topIndex >= products.length) {
      return const SizedBox.shrink();
    }

    final topProduct = products[topIndex];
    final hasBottom = bottomIndex < products.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _WishlistProductTile(
          product: topProduct,
          isTall: topIsTall,
          imageHeight: topIsTall ? tallImageHeight : shortImageHeight,
          l10n: l10n,
          onTap: () => onProductTap(topProduct),
        ),
        if (hasBottom) ...[
          SizedBox(height: gapVertical),
          _WishlistProductTile(
            product: products[bottomIndex],
            isTall: !topIsTall,
            imageHeight: !topIsTall ? tallImageHeight : shortImageHeight,
            l10n: l10n,
            onTap: () => onProductTap(products[bottomIndex]),
          ),
        ],
      ],
    );
  }
}

class _WishlistProductTile extends StatelessWidget {
  const _WishlistProductTile({
    required this.product,
    required this.isTall,
    required this.imageHeight,
    required this.l10n,
    required this.onTap,
  });

  final WishlistProductModel product;
  final bool isTall;
  final double imageHeight;
  final S l10n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppProductCard(
      imagePath: product.imagePath,
      title: product.key.localizedTitle(l10n),
      description: product.key.localizedDescription(l10n),
      priceText: product.formattedPrice,
      variant: AppProductCardVariant.grid,
      imageHeight: imageHeight,
      rating: product.rating,
      reviewCount: product.reviewCount,
      formattedReviewCount: product.formattedReviewCount,
      ratingSemanticLabel: l10n.productRatingSemantic(
        product.rating.toStringAsFixed(1),
        product.reviewCount,
      ),
      cacheWidth: 340,
      cacheHeight: isTall ? 400 : 280,
      onTap: onTap,
    );
  }
}
