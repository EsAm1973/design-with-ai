import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Brand and semantic colors not covered by [ColorScheme],
/// supporting both light and dark modes via `Theme.of(context)`.
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.scaffoldBackground,
    required this.inputFill,
    required this.inputIcon,
    required this.textPrimarySoft,
    required this.textSecondary,
    required this.textMuted,
    required this.textSubtle,
    required this.onboardingPrev,
    required this.onboardingCounterMuted,
    required this.textPriceOld,
    required this.textSummary,
    required this.divider,
    required this.cardBorder,
    required this.chipBorder,
    required this.accentPink,
    required this.bannerPink,
    required this.promoBlush,
    required this.discountCoral,
    required this.termsHighlight,
    required this.ratingStar,
    required this.ratingCount,
    required this.cartGradientStart,
    required this.cartGradientEnd,
    required this.buyGradientStart,
    required this.buyGradientEnd,
    required this.indicatorActive,
    required this.indicatorInactive,
    required this.navActive,
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.heroOverlayScrim,
    required this.onHeroTitle,
    required this.onHeroSubtitle,
    required this.iconCharcoal,
    required this.categoryLabel,
    required this.promoIndicatorActive,
    required this.promoIndicatorInactive,
    required this.promoNeutralSurface,
    required this.promoGoldStart,
    required this.promoGoldEnd,
    required this.carouselNavSurface,
    required this.dropdownChevron,
  });

  final Color scaffoldBackground;
  final Color inputFill;
  final Color inputIcon;
  final Color textPrimarySoft;
  final Color textSecondary;
  final Color textMuted;
  final Color textSubtle;
  final Color onboardingPrev;
  final Color onboardingCounterMuted;
  final Color textPriceOld;
  final Color textSummary;
  final Color divider;
  final Color cardBorder;
  final Color chipBorder;
  final Color accentPink;
  final Color bannerPink;
  final Color promoBlush;
  final Color discountCoral;
  final Color termsHighlight;
  final Color ratingStar;
  final Color ratingCount;
  final Color cartGradientStart;
  final Color cartGradientEnd;
  final Color buyGradientStart;
  final Color buyGradientEnd;
  final Color indicatorActive;
  final Color indicatorInactive;
  final Color navActive;
  final Color success;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color heroOverlayScrim;
  final Color onHeroTitle;
  final Color onHeroSubtitle;
  final Color iconCharcoal;
  final Color categoryLabel;
  final Color promoIndicatorActive;
  final Color promoIndicatorInactive;
  final Color promoNeutralSurface;
  final Color promoGoldStart;
  final Color promoGoldEnd;
  final Color carouselNavSurface;
  final Color dropdownChevron;

  static const AppThemeExtension light = AppThemeExtension(
    scaffoldBackground: AppColors.scaffoldLight,
    inputFill: AppColors.inputFillLight,
    inputIcon: AppColors.inputIconLight,
    textPrimarySoft: AppColors.textPrimarySoftLight,
    textSecondary: AppColors.textSecondaryLight,
    textMuted: AppColors.textMutedLight,
    textSubtle: AppColors.textSubtleLight,
    onboardingPrev: AppColors.onboardingPrevLight,
    onboardingCounterMuted: AppColors.onboardingCounterMutedLight,
    textPriceOld: AppColors.textPriceOldLight,
    textSummary: AppColors.textSummaryLight,
    divider: AppColors.dividerLight,
    cardBorder: AppColors.cardBorderLight,
    chipBorder: AppColors.chipBorderLight,
    accentPink: AppColors.brandAccentPink,
    bannerPink: AppColors.brandBannerPink,
    promoBlush: AppColors.brandPromoBlush,
    discountCoral: AppColors.brandDiscountCoral,
    termsHighlight: AppColors.termsHighlightLight,
    ratingStar: AppColors.brandRatingStar,
    ratingCount: AppColors.brandRatingCount,
    cartGradientStart: AppColors.cartGradientStart,
    cartGradientEnd: AppColors.cartGradientEnd,
    buyGradientStart: AppColors.buyGradientStart,
    buyGradientEnd: AppColors.buyGradientEnd,
    indicatorActive: AppColors.brandIndicatorActive,
    indicatorInactive: AppColors.brandIndicatorInactive,
    navActive: AppColors.brandNavActive,
    success: AppColors.successLight,
    successContainer: AppColors.successContainerLight,
    onSuccessContainer: AppColors.onSuccessContainerLight,
    heroOverlayScrim: AppColors.heroOverlayScrim,
    onHeroTitle: AppColors.onHeroTitle,
    onHeroSubtitle: AppColors.onHeroSubtitle,
    iconCharcoal: AppColors.iconCharcoalLight,
    categoryLabel: AppColors.categoryLabelLight,
    promoIndicatorActive: AppColors.promoIndicatorActiveLight,
    promoIndicatorInactive: AppColors.promoIndicatorInactiveLight,
    promoNeutralSurface: AppColors.promoNeutralSurfaceLight,
    promoGoldStart: AppColors.promoGoldStart,
    promoGoldEnd: AppColors.promoGoldEnd,
    carouselNavSurface: AppColors.carouselNavSurfaceLight,
    dropdownChevron: AppColors.dropdownChevronLight,
  );

  static const AppThemeExtension dark = AppThemeExtension(
    scaffoldBackground: AppColors.scaffoldDark,
    inputFill: AppColors.inputFillDark,
    inputIcon: AppColors.inputIconDark,
    textPrimarySoft: AppColors.textPrimarySoftDark,
    textSecondary: AppColors.textSecondaryDark,
    textMuted: AppColors.textMutedDark,
    textSubtle: AppColors.textSubtleDark,
    onboardingPrev: AppColors.onboardingPrevDark,
    onboardingCounterMuted: AppColors.onboardingCounterMutedDark,
    textPriceOld: AppColors.textPriceOldDark,
    textSummary: AppColors.textSummaryDark,
    divider: AppColors.dividerDark,
    cardBorder: AppColors.cardBorderDark,
    chipBorder: AppColors.chipBorderDark,
    accentPink: AppColors.accentPinkDark,
    bannerPink: AppColors.bannerPinkDark,
    promoBlush: AppColors.promoBlushDark,
    discountCoral: AppColors.discountCoralDark,
    termsHighlight: AppColors.termsHighlightDark,
    ratingStar: AppColors.ratingStarDark,
    ratingCount: AppColors.ratingCountDark,
    cartGradientStart: AppColors.cartGradientStartDark,
    cartGradientEnd: AppColors.cartGradientEndDark,
    buyGradientStart: AppColors.buyGradientStartDark,
    buyGradientEnd: AppColors.buyGradientEndDark,
    indicatorActive: AppColors.indicatorActiveDark,
    indicatorInactive: AppColors.indicatorInactiveDark,
    navActive: AppColors.navActiveDark,
    success: AppColors.successDark,
    successContainer: AppColors.successContainerDark,
    onSuccessContainer: AppColors.onSuccessContainerDark,
    heroOverlayScrim: AppColors.heroOverlayScrim,
    onHeroTitle: AppColors.onHeroTitle,
    onHeroSubtitle: AppColors.onHeroSubtitle,
    iconCharcoal: AppColors.iconCharcoalDark,
    categoryLabel: AppColors.categoryLabelDark,
    promoIndicatorActive: AppColors.promoIndicatorActiveDark,
    promoIndicatorInactive: AppColors.promoIndicatorInactiveDark,
    promoNeutralSurface: AppColors.promoNeutralSurfaceDark,
    promoGoldStart: AppColors.promoGoldStart,
    promoGoldEnd: AppColors.promoGoldEnd,
    carouselNavSurface: AppColors.carouselNavSurfaceDark,
    dropdownChevron: AppColors.dropdownChevronDark,
  );

  @override
  AppThemeExtension copyWith({
    Color? scaffoldBackground,
    Color? inputFill,
    Color? inputIcon,
    Color? textPrimarySoft,
    Color? textSecondary,
    Color? textMuted,
    Color? textSubtle,
    Color? onboardingPrev,
    Color? onboardingCounterMuted,
    Color? textPriceOld,
    Color? textSummary,
    Color? divider,
    Color? cardBorder,
    Color? chipBorder,
    Color? accentPink,
    Color? bannerPink,
    Color? promoBlush,
    Color? discountCoral,
    Color? termsHighlight,
    Color? ratingStar,
    Color? ratingCount,
    Color? cartGradientStart,
    Color? cartGradientEnd,
    Color? buyGradientStart,
    Color? buyGradientEnd,
    Color? indicatorActive,
    Color? indicatorInactive,
    Color? navActive,
    Color? success,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? heroOverlayScrim,
    Color? onHeroTitle,
    Color? onHeroSubtitle,
    Color? iconCharcoal,
    Color? categoryLabel,
    Color? promoIndicatorActive,
    Color? promoIndicatorInactive,
    Color? promoNeutralSurface,
    Color? promoGoldStart,
    Color? promoGoldEnd,
    Color? carouselNavSurface,
    Color? dropdownChevron,
  }) {
    return AppThemeExtension(
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      inputFill: inputFill ?? this.inputFill,
      inputIcon: inputIcon ?? this.inputIcon,
      textPrimarySoft: textPrimarySoft ?? this.textPrimarySoft,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textSubtle: textSubtle ?? this.textSubtle,
      onboardingPrev: onboardingPrev ?? this.onboardingPrev,
      onboardingCounterMuted:
          onboardingCounterMuted ?? this.onboardingCounterMuted,
      textPriceOld: textPriceOld ?? this.textPriceOld,
      textSummary: textSummary ?? this.textSummary,
      divider: divider ?? this.divider,
      cardBorder: cardBorder ?? this.cardBorder,
      chipBorder: chipBorder ?? this.chipBorder,
      accentPink: accentPink ?? this.accentPink,
      bannerPink: bannerPink ?? this.bannerPink,
      promoBlush: promoBlush ?? this.promoBlush,
      discountCoral: discountCoral ?? this.discountCoral,
      termsHighlight: termsHighlight ?? this.termsHighlight,
      ratingStar: ratingStar ?? this.ratingStar,
      ratingCount: ratingCount ?? this.ratingCount,
      cartGradientStart: cartGradientStart ?? this.cartGradientStart,
      cartGradientEnd: cartGradientEnd ?? this.cartGradientEnd,
      buyGradientStart: buyGradientStart ?? this.buyGradientStart,
      buyGradientEnd: buyGradientEnd ?? this.buyGradientEnd,
      indicatorActive: indicatorActive ?? this.indicatorActive,
      indicatorInactive: indicatorInactive ?? this.indicatorInactive,
      navActive: navActive ?? this.navActive,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      heroOverlayScrim: heroOverlayScrim ?? this.heroOverlayScrim,
      onHeroTitle: onHeroTitle ?? this.onHeroTitle,
      onHeroSubtitle: onHeroSubtitle ?? this.onHeroSubtitle,
      iconCharcoal: iconCharcoal ?? this.iconCharcoal,
      categoryLabel: categoryLabel ?? this.categoryLabel,
      promoIndicatorActive: promoIndicatorActive ?? this.promoIndicatorActive,
      promoIndicatorInactive:
          promoIndicatorInactive ?? this.promoIndicatorInactive,
      promoNeutralSurface: promoNeutralSurface ?? this.promoNeutralSurface,
      promoGoldStart: promoGoldStart ?? this.promoGoldStart,
      promoGoldEnd: promoGoldEnd ?? this.promoGoldEnd,
      carouselNavSurface: carouselNavSurface ?? this.carouselNavSurface,
      dropdownChevron: dropdownChevron ?? this.dropdownChevron,
    );
  }

  @override
  AppThemeExtension lerp(
    covariant ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) return this;
    return AppThemeExtension(
      scaffoldBackground: Color.lerp(
        scaffoldBackground,
        other.scaffoldBackground,
        t,
      )!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      inputIcon: Color.lerp(inputIcon, other.inputIcon, t)!,
      textPrimarySoft: Color.lerp(textPrimarySoft, other.textPrimarySoft, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textSubtle: Color.lerp(textSubtle, other.textSubtle, t)!,
      onboardingPrev: Color.lerp(onboardingPrev, other.onboardingPrev, t)!,
      onboardingCounterMuted: Color.lerp(
        onboardingCounterMuted,
        other.onboardingCounterMuted,
        t,
      )!,
      textPriceOld: Color.lerp(textPriceOld, other.textPriceOld, t)!,
      textSummary: Color.lerp(textSummary, other.textSummary, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      chipBorder: Color.lerp(chipBorder, other.chipBorder, t)!,
      accentPink: Color.lerp(accentPink, other.accentPink, t)!,
      bannerPink: Color.lerp(bannerPink, other.bannerPink, t)!,
      promoBlush: Color.lerp(promoBlush, other.promoBlush, t)!,
      discountCoral: Color.lerp(discountCoral, other.discountCoral, t)!,
      termsHighlight: Color.lerp(termsHighlight, other.termsHighlight, t)!,
      ratingStar: Color.lerp(ratingStar, other.ratingStar, t)!,
      ratingCount: Color.lerp(ratingCount, other.ratingCount, t)!,
      cartGradientStart: Color.lerp(
        cartGradientStart,
        other.cartGradientStart,
        t,
      )!,
      cartGradientEnd: Color.lerp(cartGradientEnd, other.cartGradientEnd, t)!,
      buyGradientStart: Color.lerp(
        buyGradientStart,
        other.buyGradientStart,
        t,
      )!,
      buyGradientEnd: Color.lerp(buyGradientEnd, other.buyGradientEnd, t)!,
      indicatorActive: Color.lerp(indicatorActive, other.indicatorActive, t)!,
      indicatorInactive: Color.lerp(
        indicatorInactive,
        other.indicatorInactive,
        t,
      )!,
      navActive: Color.lerp(navActive, other.navActive, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      heroOverlayScrim: Color.lerp(
        heroOverlayScrim,
        other.heroOverlayScrim,
        t,
      )!,
      onHeroTitle: Color.lerp(onHeroTitle, other.onHeroTitle, t)!,
      onHeroSubtitle: Color.lerp(onHeroSubtitle, other.onHeroSubtitle, t)!,
      iconCharcoal: Color.lerp(iconCharcoal, other.iconCharcoal, t)!,
      categoryLabel: Color.lerp(categoryLabel, other.categoryLabel, t)!,
      promoIndicatorActive: Color.lerp(
        promoIndicatorActive,
        other.promoIndicatorActive,
        t,
      )!,
      promoIndicatorInactive: Color.lerp(
        promoIndicatorInactive,
        other.promoIndicatorInactive,
        t,
      )!,
      promoNeutralSurface: Color.lerp(
        promoNeutralSurface,
        other.promoNeutralSurface,
        t,
      )!,
      promoGoldStart: Color.lerp(promoGoldStart, other.promoGoldStart, t)!,
      promoGoldEnd: Color.lerp(promoGoldEnd, other.promoGoldEnd, t)!,
      carouselNavSurface: Color.lerp(
        carouselNavSurface,
        other.carouselNavSurface,
        t,
      )!,
      dropdownChevron: Color.lerp(dropdownChevron, other.dropdownChevron, t)!,
    );
  }
}

extension AppThemeExtensionContext on BuildContext {
  AppThemeExtension get appColors =>
      Theme.of(this).extension<AppThemeExtension>()!;
}
