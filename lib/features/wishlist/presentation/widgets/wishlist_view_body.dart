import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_filter_bottom_sheet.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/app_section_filter_header.dart';
import '../../../../core/widgets/app_sort_bottom_sheet.dart';
import '../../../../core/widgets/app_status_views.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/wishlist_data_model.dart';
import '../../data/models/wishlist_product_model.dart';
import '../manager/wishlist_cubit/wishlist_cubit.dart';
import '../manager/wishlist_cubit/wishlist_state.dart';
import 'wishlist_localization_ext.dart';
import 'wishlist_products_grid.dart';

typedef WishlistDetailsCallback = void Function(
  String title, {
  String? entityId,
});

class WishlistViewBody extends StatefulWidget {
  const WishlistViewBody({
    super.key,
    required this.onOpenDetails,
    this.onOpenProductDetails,
    this.onOpenProfile,
    this.onVoiceSearchPressed,
  });

  final WishlistDetailsCallback onOpenDetails;
  final ValueChanged<String>? onOpenProductDetails;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onVoiceSearchPressed;

  @override
  State<WishlistViewBody> createState() => _WishlistViewBodyState();
}

class _WishlistViewBodyState extends State<WishlistViewBody> {
  static const double _maxContentWidth = 840;

  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleClearSearch() {
    _searchController.clear();
    context.read<WishlistCubit>().clearSearch();
  }

  void _handleResetAllFilters() {
    _searchController.clear();
    context.read<WishlistCubit>().resetAllFilters();
  }

  void _openSortSheet(BuildContext context, WishlistSortOption current) {
    final cubit = context.read<WishlistCubit>();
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
    required WishlistPriceRange priceRange,
  }) {
    final cubit = context.read<WishlistCubit>();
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

    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        if (state.status == WishlistStatus.initial ||
            state.status == WishlistStatus.loading) {
          return AppLoadingView(label: s.wishlistLoadingLabel);
        }
        if (state.status == WishlistStatus.error) {
          return AppFeedbackView(
            icon: Icons.error_outline_rounded,
            message: s.wishlistErrorMessage,
            actionLabel: s.homeRetryButton,
            onActionPressed: () => context.read<WishlistCubit>().loadWishlist(),
          );
        }
        final data = state.data;
        if (state.status == WishlistStatus.empty || data == null) {
          return AppFeedbackView(
            icon: Icons.favorite_border_rounded,
            message: s.wishlistEmptyMessage,
            actionLabel: s.homeRetryButton,
            onActionPressed: () => context.read<WishlistCubit>().loadWishlist(),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final availableWidth = constraints.maxWidth;
            final isCompact = availableWidth < 600;
            final crossAxisCount = availableWidth >= 840
                ? 4
                : (availableWidth >= 600 ? 3 : 2);

            return Align(
              alignment: AlignmentDirectional.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: _WishlistContentScrollView(
                  data: data,
                  state: state,
                  crossAxisCount: crossAxisCount,
                  isCompact: isCompact,
                  searchController: _searchController,
                  onClearSearch: _handleClearSearch,
                  onResetAllFilters: _handleResetAllFilters,
                  onOpenDetails: widget.onOpenDetails,
                  onOpenProductDetails: widget.onOpenProductDetails,
                  onOpenProfile:
                      widget.onOpenProfile ??
                      () => widget.onOpenDetails(s.profileTitle),
                  onSortPressed: () =>
                      _openSortSheet(context, state.sortOption),
                  onFilterPressed: () => _openFilterSheet(
                    context,
                    minRating: state.minRating,
                    priceRange: state.priceRange,
                  ),
                  onVoiceSearchPressed: widget.onVoiceSearchPressed ?? () {},
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _WishlistContentScrollView extends StatelessWidget {
  const _WishlistContentScrollView({
    required this.data,
    required this.state,
    required this.crossAxisCount,
    required this.isCompact,
    required this.searchController,
    required this.onClearSearch,
    required this.onResetAllFilters,
    required this.onOpenDetails,
    required this.onOpenProductDetails,
    required this.onOpenProfile,
    required this.onSortPressed,
    required this.onFilterPressed,
    required this.onVoiceSearchPressed,
  });

  final WishlistDataModel data;
  final WishlistState state;
  final int crossAxisCount;
  final bool isCompact;
  final TextEditingController searchController;
  final VoidCallback onClearSearch;
  final VoidCallback onResetAllFilters;
  final WishlistDetailsCallback onOpenDetails;
  final ValueChanged<String>? onOpenProductDetails;
  final VoidCallback onOpenProfile;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;
  final VoidCallback onVoiceSearchPressed;

  void _openProductDetails(S s, WishlistProductModel product) {
    final openProduct = onOpenProductDetails;
    if (openProduct != null) {
      openProduct(product.id);
      return;
    }
    onOpenDetails(product.key.localizedTitle(s), entityId: product.id);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<WishlistCubit>();
    final itemsTitle = state.hasActiveCriteria
        ? s.wishlistFilteredItemsCount('${state.visibleProducts.length}')
        : s.wishlistItemsCount(data.totalItemsLabel);

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: AppTopBar(
            avatarAssetPath: data.avatarAssetPath,
            brandName: s.appName,
            menuSemanticLabel: s.menuTitle,
            profileSemanticLabel: s.profileTitle,
            onMenuPressed: () => onOpenDetails(s.menuTitle),
            onAvatarPressed: onOpenProfile,
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 4.h),
          sliver: SliverToBoxAdapter(
            child: AppSearchBar(
              controller: searchController,
              hintText: s.searchAnyProductHint,
              showClearButton: state.searchQuery.isNotEmpty,
              clearTooltip: s.clearSearchTooltip,
              voiceTooltip: s.voiceSearchTooltip,
              onChanged: cubit.updateSearchQuery,
              onSubmitted: cubit.updateSearchQuery,
              onClear: onClearSearch,
              onVoicePressed: onVoiceSearchPressed,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 4.h),
          sliver: SliverToBoxAdapter(
            child: AppSectionFilterHeader(
              title: itemsTitle,
              sortLabel: s.sortLabel,
              filterLabel: s.filterLabel,
              onSortPressed: onSortPressed,
              onFilterPressed: onFilterPressed,
              isSortActive: state.hasActiveSort,
              isFilterActive: state.hasActiveFilter,
            ),
          ),
        ),
        if (!state.hasResults)
          SliverFillRemaining(
            hasScrollBody: false,
            child: AppFeedbackView(
              icon: Icons.search_off_rounded,
              message: s.wishlistSearchNoResults,
              actionLabel: s.wishlistResetFiltersAction,
              onActionPressed: onResetAllFilters,
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 24.h),
            sliver: WishlistProductsGrid(
              products: state.visibleProducts,
              crossAxisCount: crossAxisCount,
              isCompact: isCompact,
              onProductTap: (product) => _openProductDetails(s, product),
            ),
          ),
      ],
    );
  }
}
