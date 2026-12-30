import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/product_sort_filter.dart';
import '../../../../core/widgets/app_filter_bottom_sheet.dart';
import '../../../../core/widgets/app_sort_bottom_sheet.dart';
import '../../../../core/widgets/app_status_views.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/product_details_model.dart';
import '../../data/models/similar_product_model.dart';
import '../manager/product_details_cubit/product_details_cubit.dart';
import '../manager/product_details_cubit/product_details_state.dart';
import 'product_delivery_banner.dart';
import 'product_details_app_bar.dart';
import 'product_details_localization_ext.dart';
import 'product_gradient_action_button.dart';
import 'product_image_carousel.dart';
import 'product_info_section.dart';
import 'product_policy_badges_row.dart';
import 'product_secondary_actions_row.dart';
import 'product_similar_section.dart';
import 'product_size_selector.dart';

class ProductDetailsViewBody extends StatefulWidget {
  const ProductDetailsViewBody({
    super.key,
    required this.onBackPressed,
    required this.onOpenCart,
    required this.onOpenProduct,
    this.productId,
  });

  final VoidCallback onBackPressed;
  final VoidCallback onOpenCart;
  final ValueChanged<SimilarProductModel> onOpenProduct;
  final String? productId;

  @override
  State<ProductDetailsViewBody> createState() => _ProductDetailsViewBodyState();
}

class _ProductDetailsViewBodyState extends State<ProductDetailsViewBody> {
  static const double _maxContentWidth = 840;

  final GlobalKey _similarSectionKey = GlobalKey();

  void _scrollToSimilarSection() {
    final targetContext = _similarSectionKey.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

  void _openSortSheet(BuildContext context, ProductSortOption current) {
    final cubit = context.read<ProductDetailsCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (_) => AppSortBottomSheet(
        selectedOption: current,
        onSelected: cubit.setSortOption,
      ),
    );
  }

  void _openFilterSheet(
    BuildContext context, {
    required int? minRating,
    required ProductPriceRange priceRange,
  }) {
    final cubit = context.read<ProductDetailsCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (_) => AppFilterBottomSheet(
        initialMinRating: minRating,
        initialPriceRange: priceRange,
        onApply: ({required minRating, required priceRange}) =>
            cubit.applyFilters(minRating: minRating, priceRange: priceRange),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      builder: (context, state) {
        if (state.status == ProductDetailsStatus.initial ||
            state.status == ProductDetailsStatus.loading) {
          return Column(
            children: [
              ProductDetailsAppBar(
                onBackPressed: widget.onBackPressed,
                onCartPressed: widget.onOpenCart,
              ),
              Expanded(
                child: AppLoadingView(label: s.productDetailsLoadingLabel),
              ),
            ],
          );
        }
        if (state.status == ProductDetailsStatus.error) {
          return Column(
            children: [
              ProductDetailsAppBar(
                onBackPressed: widget.onBackPressed,
                onCartPressed: widget.onOpenCart,
              ),
              Expanded(
                child: AppFeedbackView(
                  icon: Icons.error_outline_rounded,
                  message: s.productDetailsErrorMessage,
                  actionLabel: s.homeRetryButton,
                  onActionPressed: () => context
                      .read<ProductDetailsCubit>()
                      .loadProduct(productId: widget.productId),
                ),
              ),
            ],
          );
        }
        final product = state.product;
        if (state.status == ProductDetailsStatus.empty || product == null) {
          return Column(
            children: [
              ProductDetailsAppBar(
                onBackPressed: widget.onBackPressed,
                onCartPressed: widget.onOpenCart,
              ),
              Expanded(
                child: AppFeedbackView(
                  icon: Icons.inventory_2_outlined,
                  message: s.productDetailsEmptyMessage,
                  actionLabel: s.homeRetryButton,
                  onActionPressed: () => context
                      .read<ProductDetailsCubit>()
                      .loadProduct(productId: widget.productId),
                ),
              ),
            ],
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 600;

            return Align(
              alignment: AlignmentDirectional.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: _ProductDetailsContentScrollView(
                  product: product,
                  state: state,
                  isCompact: isCompact,
                  similarSectionKey: _similarSectionKey,
                  onBackPressed: widget.onBackPressed,
                  onOpenCart: widget.onOpenCart,
                  onViewSimilarPressed: _scrollToSimilarSection,
                  onSortPressed: () =>
                      _openSortSheet(context, state.sortOption),
                  onFilterPressed: () => _openFilterSheet(
                    context,
                    minRating: state.minRating,
                    priceRange: state.priceRange,
                  ),
                  onOpenProduct: widget.onOpenProduct,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _ProductDetailsContentScrollView extends StatelessWidget {
  const _ProductDetailsContentScrollView({
    required this.product,
    required this.state,
    required this.isCompact,
    required this.similarSectionKey,
    required this.onBackPressed,
    required this.onOpenCart,
    required this.onViewSimilarPressed,
    required this.onSortPressed,
    required this.onFilterPressed,
    required this.onOpenProduct,
  });

  final ProductDetailsModel product;
  final ProductDetailsState state;
  final bool isCompact;
  final GlobalKey similarSectionKey;
  final VoidCallback onBackPressed;
  final VoidCallback onOpenCart;
  final VoidCallback onViewSimilarPressed;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;
  final ValueChanged<SimilarProductModel> onOpenProduct;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<ProductDetailsCubit>();
    final bottomPadding = 24.h + MediaQuery.paddingOf(context).bottom;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: ProductDetailsAppBar(
            onBackPressed: onBackPressed,
            onCartPressed: onOpenCart,
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 0),
          sliver: SliverToBoxAdapter(
            child: ProductImageCarousel(
              images: product.images,
              currentIndex: state.currentImageIndex,
              onPageChanged: cubit.setImageIndex,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 0),
          sliver: SliverToBoxAdapter(
            child: ProductSizeSelector(
              sizes: product.availableSizes,
              selectedSize: state.selectedSize,
              onSizeSelected: cubit.selectSize,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 0),
          sliver: SliverToBoxAdapter(
            child: ProductInfoSection(
              title: product.key.localizedTitle(s),
              subtitle: product.key.localizedSubtitle(s),
              rating: product.rating,
              reviewCount: product.reviewCount,
              formattedReviewCount: product.formattedReviewCount,
              formattedOldPrice: product.formattedOldPrice,
              formattedCurrentPrice: product.formattedCurrentPrice,
              discountPercent: product.discountPercent,
              description: product.key.localizedDescription(s),
              isDescriptionExpanded: state.isDescriptionExpanded,
              onToggleDescription: cubit.toggleDescriptionExpanded,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 0),
          sliver: const SliverToBoxAdapter(child: ProductPolicyBadgesRow()),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 0),
          sliver: SliverToBoxAdapter(
            child: ProductActionButtonsRow(
              onGoToCartPressed: onOpenCart,
              onBuyNowPressed: onOpenCart,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 0),
          sliver: const SliverToBoxAdapter(child: ProductDeliveryBanner()),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(4.w, 16.h, 4.w, 0),
          sliver: SliverToBoxAdapter(
            child: ProductSecondaryActionsRow(
              onViewSimilarPressed: onViewSimilarPressed,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.only(top: 20.h, bottom: bottomPadding),
          sliver: SliverToBoxAdapter(
            child: KeyedSubtree(
              key: similarSectionKey,
              child: ProductSimilarSection(
                totalItemsLabel: product.similarItemsCountLabel,
                products: state.visibleSimilarProducts,
                isCompact: isCompact,
                isSortActive: state.hasActiveSort,
                isFilterActive: state.hasActiveFilter,
                onSortPressed: onSortPressed,
                onFilterPressed: onFilterPressed,
                onResetFilters: cubit.resetFilters,
                onProductTap: onOpenProduct,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
