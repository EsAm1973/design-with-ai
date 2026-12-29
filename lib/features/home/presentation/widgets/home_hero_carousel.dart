import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_page_indicator.dart';
import '../../../../core/widgets/app_promo_action_button.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/home_promo_banner_model.dart';

class HomeHeroCarousel extends StatefulWidget {
  const HomeHeroCarousel({
    super.key,
    required this.banners,
    required this.currentIndex,
    required this.onPageChanged,
    required this.onShopNowPressed,
  });

  final List<HomePromoBannerModel> banners;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<HomePromoBannerModel> onShopNowPressed;

  @override
  State<HomeHeroCarousel> createState() => _HomeHeroCarouselState();
}

class _HomeHeroCarouselState extends State<HomeHeroCarousel> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) return const SizedBox.shrink();

    final ext = context.appColors;
    final textScaler = MediaQuery.textScalerOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final proportionalHeight = constraints.maxWidth >= 560
            ? (constraints.maxWidth * 0.34).clamp(189.h, 280.0)
            : 189.h;
        final bannerHeight = math.max(
          proportionalHeight,
          112.h + textScaler.scale(84.sp),
        );

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: bannerHeight,
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.banners.length,
                onPageChanged: widget.onPageChanged,
                itemBuilder: (context, index) {
                  final banner = widget.banners[index];
                  return _HeroPromoBannerSlide(
                    banner: banner,
                    onShopNowPressed: () => widget.onShopNowPressed(banner),
                  );
                },
              ),
            ),
            SizedBox(height: 12.h),
            AppPageIndicator(
              count: widget.banners.length,
              currentIndex: widget.currentIndex,
              activeWidth: 9.r,
              activeHeight: 9.r,
              inactiveSize: 8.r,
              spacing: 5.w,
              activeColor: ext.promoIndicatorActive,
              inactiveColor: ext.promoIndicatorInactive,
            ),
          ],
        );
      },
    );
  }
}

class _HeroPromoBannerSlide extends StatelessWidget {
  const _HeroPromoBannerSlide({
    required this.banner,
    required this.onShopNowPressed,
  });

  final HomePromoBannerModel banner;
  final VoidCallback onShopNowPressed;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Transform.flip(
            flipX: isRtl,
            child: Image.asset(
              banner.imagePath,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              cacheWidth: banner.cacheWidth,
              cacheHeight: banner.cacheHeight,
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FractionallySizedBox(
              widthFactor: 0.62,
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 14.w,
                  end: 8.w,
                  top: 16.h,
                  bottom: 16.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.promoOfferTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bold20.copyWith(
                        color: ext.onHeroTitle,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      s.promoOfferLine1,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.regular12.copyWith(
                        color: ext.onHeroTitle,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      s.promoOfferLine2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.regular12.copyWith(
                        color: ext.onHeroTitle,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    AppPromoActionButton(
                      label: s.shopNow,
                      variant: AppPromoActionVariant.outlined,
                      borderRadius: 6.r,
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 8.w,
                        vertical: 8.h,
                      ),
                      onPressed: onShopNowPressed,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
