import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_carousel_nav_button.dart';
import '../../../../core/widgets/app_page_indicator.dart';
import '../../../../generated/l10n.dart';

class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({
    super.key,
    required this.images,
    required this.currentIndex,
    required this.onPageChanged,
  });

  final List<String> images;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.currentIndex);
  }

  @override
  void didUpdateWidget(covariant ProductImageCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex &&
        _pageController.hasClients) {
      final currentPage = _pageController.page?.round();
      if (currentPage != widget.currentIndex) {
        _pageController.animateToPage(
          widget.currentIndex,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
        );
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _animateTo(int index) {
    if (!_pageController.hasClients) return;
    final clamped = index.clamp(0, widget.images.length - 1);
    widget.onPageChanged(clamped);
    _pageController.animateToPage(
      clamped,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);
    final hasPrevious = widget.currentIndex > 0;
    final hasNext = widget.currentIndex < widget.images.length - 1;

    return LayoutBuilder(
      builder: (context, constraints) {
        final imageHeight = constraints.maxWidth >= 560
            ? (constraints.maxWidth * 0.44).clamp(213.0, 360.0)
            : constraints.maxWidth * (213 / 343);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: imageHeight,
              child: Stack(
                alignment: AlignmentDirectional.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: widget.images.length,
                      onPageChanged: widget.onPageChanged,
                      itemBuilder: (context, index) {
                        return Semantics(
                          image: true,
                          label: s.productDetailsImageSemantic(
                            index + 1,
                            widget.images.length,
                          ),
                          child: Image.asset(
                            widget.images[index],
                            width: double.infinity,
                            height: imageHeight,
                            fit: BoxFit.cover,
                            cacheWidth: 700,
                            cacheHeight: 440,
                          ),
                        );
                      },
                    ),
                  ),
                  if (hasPrevious)
                    PositionedDirectional(
                      start: 8.w,
                      child: AppCarouselNavButton(
                        isPrevious: true,
                        semanticLabel: s.productDetailsPreviousImageTooltip,
                        onPressed: () => _animateTo(widget.currentIndex - 1),
                      ),
                    ),
                  if (hasNext)
                    PositionedDirectional(
                      end: 8.w,
                      child: AppCarouselNavButton(
                        semanticLabel: s.productDetailsNextImageTooltip,
                        onPressed: () => _animateTo(widget.currentIndex + 1),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            AppPageIndicator(
              count: widget.images.length,
              currentIndex: widget.currentIndex,
              activeWidth: 10.r,
              activeHeight: 10.r,
              inactiveSize: 8.r,
              spacing: 4.w,
              activeColor: colorScheme.primary,
              inactiveColor: ext.promoIndicatorInactive,
            ),
          ],
        );
      },
    );
  }
}
