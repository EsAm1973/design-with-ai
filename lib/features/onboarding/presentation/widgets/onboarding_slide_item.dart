import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/onboarding_item_model.dart';

class OnboardingSlideItem extends StatelessWidget {
  const OnboardingSlideItem({super.key, required this.item});

  final OnboardingItemModel item;

  String _resolveTitle(S s) => switch (item.type) {
    OnboardingSlideType.chooseProducts => s.onboardingChooseProductsTitle,
    OnboardingSlideType.makePayment => s.onboardingMakePaymentTitle,
    OnboardingSlideType.getYourOrder => s.onboardingGetYourOrderTitle,
  };

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);

    return CustomScrollView(
      physics: const ClampingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 17.w),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                const Spacer(flex: 1),
                SizedBox(
                  height: 350.h,
                  child: Center(
                    child: Image.asset(
                      item.imagePath,
                      width: item.imageWidth.w,
                      height: item.imageHeight.h,
                      cacheWidth: item.cacheWidth,
                      cacheHeight: item.cacheHeight,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Text(
                  _resolveTitle(s),
                  style: AppTextStyles.extraBold24.copyWith(
                    color: colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.h),
                Text(
                  s.onboardingDescription,
                  style: AppTextStyles.semiBold14Relaxed.copyWith(
                    color: ext.textMuted,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
