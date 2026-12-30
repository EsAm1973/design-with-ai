import 'package:material_ui/material_ui.dart';

/// Raw color palette extracted from the Stylish Figma file (light)
/// and WCAG AA contrast-checked derived values (dark).
///
/// Feature widgets must read colors from `Theme.of(context)` and
/// `Theme.of(context).extension<AppThemeExtension>()`, never directly from
/// [AppColors], so light and dark themes switch cleanly.
abstract final class AppColors {
  // Brand colors (from Figma)
  static const Color brandPrimary = Color(0xFFF83758);
  static const Color brandSecondary = Color(0xFF4392F9);
  static const Color brandPrimaryContainer = Color(0xFFFCF3F6);
  static const Color brandAccentPink = Color(0xFFFA7189);
  static const Color brandBannerPink = Color(0xFFFD6E87);
  static const Color brandPromoBlush = Color(0xFFFFCCD5);
  static const Color brandDiscountCoral = Color(0xFFFE735C);
  static const Color termsHighlightLight = Color(0xFFFF4B26);
  static const Color brandRatingStar = Color(0xFFEDB310);
  static const Color brandRatingCount = Color(0xFFA4A9B3);
  static const Color brandNavActive = Color(0xFFEB3030);
  static const Color brandIndicatorActive = Color(0xFF17223B);
  static const Color brandIndicatorInactive = Color(0x3317223B);
  static const Color promoIndicatorActiveLight = Color(0xFFFFA3B3);
  static const Color promoIndicatorInactiveLight = Color(0xFFDEDBDB);
  static const Color promoGoldStart = Color(0xFFEFAD18);
  static const Color promoGoldEnd = Color(0xFFF8D7B4);
  static const Color promoNeutralSurfaceLight = Color(0x4CE7E7EB);
  static const Color carouselNavSurfaceLight = Color(0xD9DEDBDB);

  // Gradients (from Figma Shop page CTAs)
  static const Color cartGradientStart = Color(0xFF3F92FF);
  static const Color cartGradientEnd = Color(0xFF0B3689);
  static const Color buyGradientStart = Color(0xFF71F9A9);
  static const Color buyGradientEnd = Color(0xFF31B769);

  // Full-bleed hero image overlay (from Figma Get Started screen)
  static const Color heroOverlayScrim = Color(0xA1000000);
  static const Color onHeroTitle = Color(0xFFFFFFFF);
  static const Color onHeroSubtitle = Color(0xFFF2F2F2);

  // Light palette (from Figma)
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color scaffoldLight = Color(0xFFFDFDFD);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceContainerLowLight = Color(0xFFF9F9F9);
  static const Color surfaceContainerLight = Color(0xFFF4F4F4);
  static const Color inputFillLight = Color(0xFFF3F3F3);
  static const Color surfaceMutedLight = Color(0xFFF2F2F2);

  static const Color onSurfaceLight = Color(0xFF000000);
  static const Color textPrimarySoftLight = Color(0xFF232327);
  static const Color iconCharcoalLight = Color(0xFF323232);
  static const Color categoryLabelLight = Color(0xFF21003D);
  static const Color onSurfaceVariantLight = Color(0xFF575757);
  static const Color textSecondaryLight = Color(0xFF676767);
  static const Color inputIconLight = Color(0xFF626262);
  static const Color textMutedLight = Color(0xFFA8A8A9);
  static const Color textSubtleLight = Color(0xFFBBBBBB);
  static const Color onboardingPrevLight = Color(0xFFC4C4C4);
  static const Color onboardingCounterMutedLight = Color(0xFFA0A0A1);
  static const Color textPriceOldLight = Color(0xFF808488);
  static const Color textSummaryLight = Color(0xFF4C5059);

  static const Color outlineLight = Color(0xFFA8A8A9);
  static const Color outlineVariantLight = Color(0xFFC8C8C8);
  static const Color dividerLight = Color(0xFFC6C6C6);
  static const Color cardBorderLight = Color(0xFFD9D9D9);
  static const Color chipBorderLight = Color(0xFF828282);
  static const Color dropdownChevronLight = Color(0xFF9CA4AB);

  static const Color errorLight = Color(0xFFEB3030);
  static const Color onErrorLight = Color(0xFFFFFFFF);
  static const Color errorContainerLight = Color(0xFFFDECEC);
  static const Color onErrorContainerLight = Color(0xFF8C1414);

  static const Color successLight = Color(0xFF1E7E45);
  static const Color successContainerLight = Color(0xFFEAF7EF);
  static const Color onSuccessContainerLight = Color(0xFF134E2B);

  // Dark palette (derived; Figma has no dark screens — WCAG AA verified)
  static const Color primaryDark = Color(0xFFF83758);
  static const Color onPrimaryDark = Color(0xFFFFFFFF);
  static const Color primaryContainerDark = Color(0xFF3A1720);
  static const Color onPrimaryContainerDark = Color(0xFFFFB3C0);
  static const Color secondaryDark = Color(0xFF64A8FF);
  static const Color onSecondaryDark = Color(0xFF091A33);

  static const Color scaffoldDark = Color(0xFF121216);
  static const Color surfaceDark = Color(0xFF1C1C22);
  static const Color surfaceContainerLowDark = Color(0xFF18181E);
  static const Color surfaceContainerDark = Color(0xFF24242C);
  static const Color inputFillDark = Color(0xFF22222A);
  static const Color surfaceMutedDark = Color(0xFF2A2A33);

  static const Color onSurfaceDark = Color(0xFFF5F5F7);
  static const Color textPrimarySoftDark = Color(0xFFE6E6EB);
  static const Color iconCharcoalDark = Color(0xFFD6D6DE);
  static const Color categoryLabelDark = Color(0xFFE6D9F5);
  static const Color onSurfaceVariantDark = Color(0xFFB3B3BC);
  static const Color textSecondaryDark = Color(0xFF9898A3);
  static const Color inputIconDark = Color(0xFFA8A8B3);
  static const Color textMutedDark = Color(0xFF8E8E98);
  static const Color textSubtleDark = Color(0xFF7A7A85);
  static const Color onboardingPrevDark = Color(0xFF9A9AA6);
  static const Color onboardingCounterMutedDark = Color(0xFF8C8C96);
  static const Color textPriceOldDark = Color(0xFF9A9FA6);
  static const Color textSummaryDark = Color(0xFFC7CBD4);

  static const Color outlineDark = Color(0xFF454552);
  static const Color outlineVariantDark = Color(0xFF32323D);
  static const Color dividerDark = Color(0xFF2E2E38);
  static const Color cardBorderDark = Color(0xFF2E2E38);
  static const Color chipBorderDark = Color(0xFF6E6E7A);
  static const Color dropdownChevronDark = Color(0xFF9AA3AE);

  static const Color errorDark = Color(0xFFFF6B6B);
  static const Color onErrorDark = Color(0xFF1F0505);
  static const Color errorContainerDark = Color(0xFF3D1418);
  static const Color onErrorContainerDark = Color(0xFFFFB4B4);

  static const Color successDark = Color(0xFF4ADE80);
  static const Color successContainerDark = Color(0xFF132D1E);
  static const Color onSuccessContainerDark = Color(0xFFB6F2CA);

  static const Color accentPinkDark = Color(0xFFFF7F95);
  static const Color bannerPinkDark = Color(0xFFD94D68);
  static const Color promoBlushDark = Color(0xFF3D1B24);
  static const Color discountCoralDark = Color(0xFFFF8873);
  static const Color termsHighlightDark = Color(0xFFFF6E52);
  static const Color ratingStarDark = Color(0xFFF5C431);
  static const Color ratingCountDark = Color(0xFF9096A2);
  static const Color cartGradientStartDark = Color(0xFF4A9BFF);
  static const Color cartGradientEndDark = Color(0xFF1749A8);
  static const Color buyGradientStartDark = Color(0xFF4DE68E);
  static const Color buyGradientEndDark = Color(0xFF249A55);
  static const Color indicatorActiveDark = Color(0xFFF5F5F7);
  static const Color indicatorInactiveDark = Color(0x4DF5F5F7);
  static const Color promoIndicatorActiveDark = Color(0xFFFF7F95);
  static const Color promoIndicatorInactiveDark = Color(0xFF3D3D4A);
  static const Color promoNeutralSurfaceDark = Color(0xFF24242C);
  static const Color carouselNavSurfaceDark = Color(0xD932323D);
  static const Color navActiveDark = Color(0xFFF83758);
}
