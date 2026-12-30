import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_product_card.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/app_section_filter_header.dart';
import '../../../../core/widgets/app_status_views.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/home_category_model.dart';
import '../../data/models/home_data_model.dart';
import '../../data/models/home_product_model.dart';
import '../../data/models/home_promo_banner_model.dart';
import '../manager/home_cubit/home_cubit.dart';
import '../manager/home_cubit/home_state.dart';
import 'home_categories_section.dart';
import 'home_flat_heels_banner.dart';
import 'home_hero_carousel.dart';
import 'home_localization_ext.dart';
import 'home_new_arrivals_card.dart';
import 'home_products_carousel.dart';
import 'home_promo_section_header.dart';
import 'home_special_offers_card.dart';
import 'home_sponsored_card.dart';

typedef HomeDetailsCallback = void Function(String title, {String? entityId});

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({
    super.key,
    required this.onOpenDetails,
    this.onOpenProductDetails,
    this.onOpenProfile,
    this.onOpenTrendingProducts,
    this.onSortPressed,
    this.onFilterPressed,
    this.onCategoryPressed,
    this.onVoiceSearchPressed,
  });

  final HomeDetailsCallback onOpenDetails;
  final ValueChanged<String>? onOpenProductDetails;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenTrendingProducts;
  final VoidCallback? onSortPressed;
  final VoidCallback? onFilterPressed;
  final ValueChanged<HomeCategoryModel>? onCategoryPressed;
  final VoidCallback? onVoiceSearchPressed;

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  static const double _maxContentWidth = 840;
  static const String _clockIconAsset = 'assets/icons/ic_clock.svg';
  static const String _calendarIconAsset = 'assets/icons/ic_calendar.svg';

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
    context.read<HomeCubit>().clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.status == HomeStatus.initial ||
            state.status == HomeStatus.loading) {
          return AppLoadingView(label: s.homeLoadingLabel);
        }
        if (state.status == HomeStatus.error) {
          return AppFeedbackView(
            icon: Icons.error_outline_rounded,
            message: s.homeErrorMessage,
            actionLabel: s.homeRetryButton,
            onActionPressed: () => context.read<HomeCubit>().loadHome(),
          );
        }
        final data = state.data;
        if (state.status == HomeStatus.empty || data == null) {
          return AppFeedbackView(
            icon: Icons.inventory_2_outlined,
            message: s.homeEmptyMessage,
            actionLabel: s.homeRetryButton,
            onActionPressed: () => context.read<HomeCubit>().loadHome(),
          );
        }

        return Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: _HomeContentScrollView(
              data: data,
              state: state,
              searchController: _searchController,
              clockIconAsset: _clockIconAsset,
              calendarIconAsset: _calendarIconAsset,
              onClearSearch: _handleClearSearch,
              onOpenDetails: widget.onOpenDetails,
              onOpenProductDetails: widget.onOpenProductDetails,
              onOpenProfile:
                  widget.onOpenProfile ??
                  () => widget.onOpenDetails(s.profileTitle),
              onOpenTrendingProducts:
                  widget.onOpenTrendingProducts ??
                  () => widget.onOpenDetails(s.trendingProducts),
              onSortPressed: widget.onSortPressed ?? () {},
              onFilterPressed: widget.onFilterPressed ?? () {},
              onCategoryPressed: widget.onCategoryPressed ?? (_) {},
              onVoiceSearchPressed: widget.onVoiceSearchPressed ?? () {},
            ),
          ),
        );
      },
    );
  }
}

class _HomeContentScrollView extends StatelessWidget {
  const _HomeContentScrollView({
    required this.data,
    required this.state,
    required this.searchController,
    required this.clockIconAsset,
    required this.calendarIconAsset,
    required this.onClearSearch,
    required this.onOpenDetails,
    required this.onOpenProductDetails,
    required this.onOpenProfile,
    required this.onOpenTrendingProducts,
    required this.onSortPressed,
    required this.onFilterPressed,
    required this.onCategoryPressed,
    required this.onVoiceSearchPressed,
  });

  final HomeDataModel data;
  final HomeState state;
  final TextEditingController searchController;
  final String clockIconAsset;
  final String calendarIconAsset;
  final VoidCallback onClearSearch;
  final HomeDetailsCallback onOpenDetails;
  final ValueChanged<String>? onOpenProductDetails;
  final VoidCallback onOpenProfile;
  final VoidCallback onOpenTrendingProducts;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;
  final ValueChanged<HomeCategoryModel> onCategoryPressed;
  final VoidCallback onVoiceSearchPressed;

  void _openProductDetails(S s, HomeProductModel product) {
    final openProduct = onOpenProductDetails;
    if (openProduct != null) {
      openProduct(product.id);
      return;
    }
    onOpenDetails(product.key.localizedTitle(s), entityId: product.id);
  }

  void _openBannerDetails(S s, HomePromoBannerModel banner) {
    onOpenDetails(s.promoOfferTitle, entityId: banner.id);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);
    final cubit = context.read<HomeCubit>();
    final horizontalPad = EdgeInsetsDirectional.symmetric(horizontal: 16.w);
    final isSearching = state.hasActiveSearch;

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
        if (isSearching && !state.hasSearchResults)
          SliverFillRemaining(
            hasScrollBody: false,
            child: AppFeedbackView(
              icon: Icons.search_off_rounded,
              message: s.homeSearchNoResults(state.searchQuery.trim()),
              actionLabel: s.homeClearSearchAction,
              onActionPressed: onClearSearch,
            ),
          )
        else ...[
          if (!isSearching) ...[
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 4.h),
              sliver: SliverToBoxAdapter(
                child: AppSectionFilterHeader(
                  title: s.allFeatured,
                  sortLabel: s.sortLabel,
                  filterLabel: s.filterLabel,
                  onSortPressed: onSortPressed,
                  onFilterPressed: onFilterPressed,
                ),
              ),
            ),
            SliverPadding(
              padding: horizontalPad,
              sliver: SliverToBoxAdapter(
                child: HomeCategoriesSection(
                  categories: data.categories,
                  onCategoryPressed: onCategoryPressed,
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 0),
              sliver: SliverToBoxAdapter(
                child: HomeHeroCarousel(
                  banners: data.promoBanners,
                  currentIndex: state.currentBannerIndex,
                  onPageChanged: cubit.setBannerIndex,
                  onShopNowPressed: (banner) => _openBannerDetails(s, banner),
                ),
              ),
            ),
          ],
          if (state.filteredDealProducts.isNotEmpty) ...[
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 16.h),
              sliver: SliverToBoxAdapter(
                child: HomePromoSectionHeader(
                  title: s.dealOfTheDay,
                  subtitle: s.dealRemainingTime,
                  iconAsset: clockIconAsset,
                  backgroundColor: colorScheme.secondary,
                  onViewAllPressed: () => onOpenDetails(s.dealOfTheDay),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: HomeProductsCarousel(
                products: state.filteredDealProducts,
                variant: AppProductCardVariant.full,
                onProductTap: (product) => _openProductDetails(s, product),
              ),
            ),
          ],
          if (!isSearching) ...[
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 0),
              sliver: SliverToBoxAdapter(
                child: HomeSpecialOffersCard(
                  imagePath: data.specialOffersAssetPath,
                  onTap: () => onOpenDetails(s.specialOffersTitle),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 0),
              sliver: SliverToBoxAdapter(
                child: HomeFlatHeelsBanner(
                  glitterAssetPath: data.flatHeelsGlitterAssetPath,
                  shoesAssetPath: data.flatHeelsShoesAssetPath,
                  onVisitNowPressed: () => onOpenDetails(s.flatAndHeelsTitle),
                ),
              ),
            ),
          ],
          if (state.filteredTrendingProducts.isNotEmpty) ...[
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 16.h),
              sliver: SliverToBoxAdapter(
                child: HomePromoSectionHeader(
                  title: s.trendingProducts,
                  subtitle: s.trendingLastDate,
                  iconAsset: calendarIconAsset,
                  backgroundColor: ext.bannerPink,
                  onViewAllPressed: onOpenTrendingProducts,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: HomeProductsCarousel(
                products: state.filteredTrendingProducts,
                variant: AppProductCardVariant.compact,
                onProductTap: (product) => _openProductDetails(s, product),
              ),
            ),
          ],
          if (!isSearching) ...[
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 0),
              sliver: SliverToBoxAdapter(
                child: HomeNewArrivalsCard(
                  imagePath: data.summerSaleAssetPath,
                  onViewAllPressed: () => onOpenDetails(s.newArrivalsTitle),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 24.h),
              sliver: SliverToBoxAdapter(
                child: HomeSponsoredCard(
                  imagePath: data.sponsoredAssetPath,
                  onTap: () => onOpenDetails(s.sponsoredTitle),
                ),
              ),
            ),
          ] else
            SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        ],
      ],
    );
  }
}
