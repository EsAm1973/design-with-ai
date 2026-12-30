import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_carousel_nav_button.dart';
import '../../../../core/widgets/app_product_card.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/home_product_model.dart';
import 'home_localization_ext.dart';

class HomeProductsCarousel extends StatefulWidget {
  const HomeProductsCarousel({
    super.key,
    required this.products,
    required this.variant,
    required this.onProductTap,
  });

  final List<HomeProductModel> products;
  final AppProductCardVariant variant;
  final ValueChanged<HomeProductModel> onProductTap;

  @override
  State<HomeProductsCarousel> createState() => _HomeProductsCarouselState();
}

class _HomeProductsCarouselState extends State<HomeProductsCarousel> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollForward() {
    if (!_scrollController.hasClients) return;
    final step = widget.variant == AppProductCardVariant.full ? 182.w : 158.w;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final nextOffset = (_scrollController.offset + step).clamp(0.0, maxScroll);
    _scrollController.animateTo(
      nextOffset,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) return const SizedBox.shrink();

    final s = S.of(context);
    final isFull = widget.variant == AppProductCardVariant.full;
    final spacing = isFull ? 12.w : 16.w;
    final textScaler = MediaQuery.textScalerOf(context);
    final carouselHeight = isFull
        ? 168.h + textScaler.scale(96.sp)
        : 122.h + textScaler.scale(84.sp);

    return SizedBox(
      height: carouselHeight,
      child: Stack(
        alignment: AlignmentDirectional.centerEnd,
        children: [
          ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            itemCount: widget.products.length,
            separatorBuilder: (_, _) => SizedBox(width: spacing),
            itemBuilder: (context, index) {
              final product = widget.products[index];
              final title = product.key.localizedTitle(s);
              final description = product.key.localizedDescription(s);
              final discountText = isFull
                  ? s.discountOffLabel(product.discountPercent)
                  : s.discountOffSpacedLabel(product.discountPercent);
              final ratingSemantic =
                  product.rating != null && product.reviewCount != null
                  ? s.productRatingSemantic(
                      product.rating!.toStringAsFixed(1),
                      product.reviewCount!,
                    )
                  : null;

              return Align(
                alignment: AlignmentDirectional.topStart,
                child: AppProductCard(
                  imagePath: product.imagePath,
                  title: title,
                  description: description,
                  priceText: '₹${product.currentPrice}',
                  oldPriceText: '₹${product.oldPrice}',
                  discountText: discountText,
                  variant: widget.variant,
                  rating: product.rating,
                  reviewCount: product.reviewCount,
                  ratingSemanticLabel: ratingSemantic,
                  cacheWidth: product.cacheWidth,
                  cacheHeight: product.cacheHeight,
                  onTap: () => widget.onProductTap(product),
                ),
              );
            },
          ),
          if (widget.products.length > 1)
            PositionedDirectional(
              end: 12.w,
              child: AppCarouselNavButton(
                onPressed: _scrollForward,
                semanticLabel: s.scrollNextTooltip,
              ),
            ),
        ],
      ),
    );
  }
}
