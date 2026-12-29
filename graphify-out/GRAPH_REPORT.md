# Graph Report - design_with_ai  (2026-12-29)

## Corpus Check
- 153 files · ~39,402 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 1606 nodes · 2339 edges · 112 communities (95 shown, 17 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `2c5bd0c9`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Figma to Flutter Skill
- sign_up_form.dart
- app_colors.dart
- app_theme_extension.dart
- app_text_styles.dart
- .application
- onboarding_view_body.dart
- Project foundation
- app_router_test.dart
- Default Flutter Template Branding & Launch Assets
- MainActivity.kt
- iOS Launch Screen Assets README
- app_router.dart
- Routing with go_router
- flutter_native_splash
- onboarding_bottom_bar.dart
- package:material_ui/material_ui.dart
- ../theme/app_text_styles.dart
- auth_password_field.dart
- onboarding_item_model.dart
- onboarding_repo_fake.dart
- HomeCubit
- login_state.dart
- login_form.dart
- app_text_field.dart
- app_page_indicator.dart
- sign_up_cubit_test.dart
- package:design_with_ai/core/routing/app_router.dart
- login_view_test.dart
- wishlist_view_body.dart
- StatelessWidget
- forgot_password_form.dart
- auth_identifier_field.dart
- ../../../../generated/l10n.dart
- sign_up_cubit.dart
- login_view.dart
- auth_validators.dart
- login_view_body.dart
- dependencies
- home_view_body.dart
- auth_user_model.dart
- AuthRepo
- wishlist_state.dart
- onboarding_slide_item.dart
- forgot_password_view.dart
- splash_view.dart
- sign_up_state.dart
- forgot_password_state.dart
- package:flutter_test/flutter_test.dart
- flutter_launcher_icons
- app_themes.dart
- app_routes.dart
- auth_failure.dart
- int get
- login_request_model.dart
- wishlist_filter_bottom_sheet.dart
- AppThemeExtensionContext
- AppThemeExtension
- home_repo_fake.dart
- app_bottom_nav_bar.dart
- VoidCallback?
- analysis_options.yaml
- wishlist_product_model.dart
- main.dart
- app_product_card.dart
- home_state.dart
- static const String
- app_search_bar.dart
- home_product_model.dart
- app_section_filter_header.dart
- home_hero_carousel.dart
- home_data_model.dart
- home_products_carousel.dart
- package:go_router/go_router.dart
- home_flat_heels_banner.dart
- app_promo_action_button.dart
- home_view.dart
- State
- home_cubit.dart
- app_rating_row.dart
- home_category_model.dart
- forgot_password_cubit_test.dart
- home_promo_section_header.dart
- wishlist_sort_bottom_sheet.dart
- app_action_chip_button.dart
- home_localization_ext.dart
- welcome_view_test.dart
- login_cubit_test.dart
- app_top_bar.dart
- forgot_password_view_test.dart
- wishlist_golden_test.dart
- placeholder_details_view.dart
- wishlist_view.dart
- app_status_views.dart
- wishlist_cubit.dart
- WishlistCubit
- package:design_with_ai/main.dart
- package:flutter_test/flutter_test.dart
- wishlist_localization_ext.dart
- auth_social_section.dart
- List
- package:flutter/services.dart
- WishlistPriceRange

## God Nodes (most connected - your core abstractions)
1. `AuthRepo` - 14 edges
2. `WishlistCubit` - 12 edges
3. `SignUpCubit` - 12 edges
4. `LoginCubit` - 11 edges
5. `HomeCubit` - 10 edges
6. `dependencies` - 10 edges
7. `Figma to Flutter Skill` - 10 edges
8. `flutter_native_splash` - 9 edges
9. `ForgotPasswordCubit` - 9 edges
10. `Routing with go_router` - 8 edges

## Surprising Connections (you probably didn't know these)
- `Direction-Aware Flutter APIs` --semantically_similar_to--> `Arabic/English RTL/LTR Verification Rules`  [INFERRED] [semantically similar]
  AGENTS.md → .agents/skills/figma-to-flutter/SKILL.md
- `Flutter Widget Preview Skill` --references--> `material_ui (^1.1.0)`  [INFERRED]
  .agents/skills/flutter-add-widget-preview/SKILL.md → pubspec.yaml
- `Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo)` --semantically_similar_to--> `iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `design_with_ai Project README` --conceptually_related_to--> `design_with_ai pubspec.yaml`  [INFERRED]
  README.md → pubspec.yaml
- `Flutter Intl Localization (ar/en, S.of(context))` --references--> `enabled`  [INFERRED]
  AGENTS.md → pubspec.yaml

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]

## Communities (112 total, 17 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.08
Nodes (29): Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), ScreenUtilInit 375x812 Figma Base Frame, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern, Feature-First MVVM Architecture, Arabic Digit Normalization (٠-٩ to Latin), Forms and Validation Reference (+21 more)

### Community 1 - "sign_up_form.dart"
Cohesion: 0.11
Nodes (20): SignUpCubit, SignUpState, _autovalidateMode, build, _confirmPasswordController, _confirmPasswordFieldKey, _confirmPasswordFocusNode, createState (+12 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (115): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+107 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.04
Nodes (47): accentPink, appColors, bannerPink, buyGradientEnd, buyGradientStart, cardBorder, carouselNavSurface, cartGradientEnd (+39 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.06
Nodes (33): AppTextStyles, bold16, bold20, bold22, bold36, brandLogo18, brandLogo40, extraBold24 (+25 more)

### Community 5 - ".application"
Cohesion: 0.12
Nodes (6): Flutter, AppDelegate, SceneDelegate, RunnerTests, Testing, UIKit

### Community 6 - "onboarding_view_body.dart"
Cohesion: 0.09
Nodes (17): _animateToPage, build, createState, _currentIndex, dispose, _handleGetStarted, _handleNext, _handlePrevious (+9 more)

### Community 7 - "Project foundation"
Cohesion: 0.29
Nodes (6): Phase 1: Collect (no edits), Phase 2: Native identity, Phase 3: Fonts, Phase 4: Theme, in `lib/core/theme/`, Phase 5: Verify and finish, Project foundation

### Community 8 - "app_router_test.dart"
Cohesion: 0.12
Nodes (5): main, loadFamily, _loadFonts, main, main

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

### Community 18 - "flutter_native_splash"
Cohesion: 0.14
Nodes (13): color, color_dark, image, image_dark, flutter_native_splash, android_12, android_gravity, color (+5 more)

### Community 19 - "onboarding_bottom_bar.dart"
Cohesion: 0.12
Nodes (13): alignment, build, color, currentIndex, label, OnboardingBottomBar, _OnboardingNavActionButton, onGetStarted (+5 more)

### Community 20 - "package:material_ui/material_ui.dart"
Cohesion: 0.08
Nodes (23): build, ForgotPasswordNotice, build, ForgotPasswordSuccessBanner, message, build, SignUpTermsNotice, badgeAssetPath (+15 more)

### Community 21 - "../theme/app_text_styles.dart"
Cohesion: 0.40
Nodes (3): AppAuthHeader, build, title

### Community 22 - "auth_password_field.dart"
Cohesion: 0.11
Nodes (16): AuthPasswordField, autofillHints, build, controller, enabled, fieldKey, focusNode, hidePasswordTooltip (+8 more)

### Community 23 - "onboarding_item_model.dart"
Cohesion: 0.22
Nodes (8): cacheHeight, cacheWidth, imageHeight, imagePath, imageWidth, OnboardingItemModel, OnboardingSlideType, type

### Community 24 - "onboarding_repo_fake.dart"
Cohesion: 0.25
Nodes (5): getOnboardingItems, OnboardingRepoFake, getOnboardingItems, OnboardingRepo, _EmptyOnboardingRepo

### Community 25 - "HomeCubit"
Cohesion: 0.25
Nodes (8): HomeCubit, HomeState, HomeView, build, _handleClearSearch, _HomeContentScrollView, HomeViewBody, _HomeViewBodyState

### Community 26 - "login_state.dart"
Cohesion: 0.18
Nodes (9): copyWith, errorCode, hashCode, isLoading, LoginStatus, obscurePassword, operator, status (+1 more)

### Community 27 - "login_form.dart"
Cohesion: 0.11
Nodes (18): LoginCubit, LoginState, LoginView, _autovalidateMode, build, createState, dispose, _formKey (+10 more)

### Community 28 - "app_text_field.dart"
Cohesion: 0.09
Nodes (19): autocorrect, autofillHints, build, controller, enabled, enableSuggestions, fieldKey, focusNode (+11 more)

### Community 29 - "app_page_indicator.dart"
Cohesion: 0.05
Nodes (31): activeColor, activeHeight, activeWidth, AppPageIndicator, build, count, currentIndex, duration (+23 more)

### Community 30 - "sign_up_cubit_test.dart"
Cohesion: 0.17
Nodes (7): callCount, lastRequest, login, main, pendingCompleter, requestPasswordReset, signUp

### Community 31 - "package:design_with_ai/core/routing/app_router.dart"
Cohesion: 0.15
Nodes (9): loadFamily, _loadFonts, main, loadFamily, _loadFonts, main, loadFamily, _loadFonts (+1 more)

### Community 32 - "login_view_test.dart"
Cohesion: 0.13
Nodes (13): AppTextField, callCount, completer, login, main, requestPasswordReset, signUp, callCount (+5 more)

### Community 33 - "wishlist_view_body.dart"
Cohesion: 0.08
Nodes (18): createState, crossAxisCount, data, dispose, initState, isCompact, _maxContentWidth, onClearSearch (+10 more)

### Community 34 - "StatelessWidget"
Cohesion: 0.09
Nodes (22): baseIndex, bottomIndex, build, crossAxisCount, gapHorizontal, gapVertical, imageHeight, isCompact (+14 more)

### Community 35 - "forgot_password_form.dart"
Cohesion: 0.10
Nodes (15): ForgotPasswordCubit, ForgotPasswordState, ForgotPasswordView, _autovalidateMode, build, createState, dispose, _emailController (+7 more)

### Community 36 - "auth_identifier_field.dart"
Cohesion: 0.11
Nodes (13): AuthIdentifierField, autofillHints, build, controller, enabled, fieldKey, focusNode, hintText (+5 more)

### Community 37 - "../../../../generated/l10n.dart"
Cohesion: 0.12
Nodes (12): AuthErrorBanner, build, message, build, chevronRightAsset, HomeCarouselNextButton, onPressed, build (+4 more)

### Community 38 - "sign_up_cubit.dart"
Cohesion: 0.09
Nodes (12): _authRepo, clearFeedback, submit, _authRepo, clearError, login, togglePasswordVisibility, _authRepo (+4 more)

### Community 39 - "login_view.dart"
Cohesion: 0.17
Nodes (5): authRepo, build, authRepo, build, SignUpView

### Community 40 - "auth_validators.dart"
Cohesion: 0.20
Nodes (8): AuthValidators, _emailRegex, _minPasswordLengthRegex, _nonEmptyRegex, validateConfirmPassword, validateEmail, validatePassword, validateUsernameOrEmail

### Community 41 - "login_view_body.dart"
Cohesion: 0.10
Nodes (8): build, ForgotPasswordViewBody, _maxContentWidth, build, LoginViewBody, _maxContentWidth, _maxContentWidth, SignUpViewBody

### Community 42 - "dependencies"
Cohesion: 0.06
Nodes (32): dependencies, cupertino_icons, flutter, flutter_bloc, flutter_localizations, flutter_screenutil, flutter_svg, go_router (+24 more)

### Community 43 - "home_view_body.dart"
Cohesion: 0.07
Nodes (19): _calendarIconAsset, _clockIconAsset, createState, data, dispose, HomeDetailsCallback, initState, _maxContentWidth (+11 more)

### Community 44 - "auth_user_model.dart"
Cohesion: 0.29
Nodes (6): AuthUserModel, email, hashCode, id, operator, username

### Community 45 - "AuthRepo"
Cohesion: 0.25
Nodes (8): AuthRepo, AuthRepoFake, _ControlledForgotPasswordAuthRepo, _DelayedControllableForgotPasswordRepo, _ControlledAuthRepo, _DelayedControllableAuthRepo, _ControlledSignUpAuthRepo, _DelayedControllableSignUpRepo

### Community 46 - "wishlist_state.dart"
Cohesion: 0.11
Nodes (17): copyWith, data, hasActiveCriteria, hasActiveFilter, hasActiveSearch, hasActiveSort, hashCode, hasResults (+9 more)

### Community 47 - "onboarding_slide_item.dart"
Cohesion: 0.15
Nodes (9): build, items, OnboardingView, onGetStarted, onSkip, build, item, OnboardingSlideItem (+1 more)

### Community 48 - "forgot_password_view.dart"
Cohesion: 0.20
Nodes (4): authRepo, build, _handleBack, build

### Community 49 - "splash_view.dart"
Cohesion: 0.15
Nodes (8): build, createState, dispose, _handleSplashFinished, initState, _navigationTimer, onFinished, splashDuration

### Community 50 - "sign_up_state.dart"
Cohesion: 0.18
Nodes (10): copyWith, errorCode, hashCode, isLoading, obscureConfirmPassword, obscurePassword, operator, SignUpStatus (+2 more)

### Community 51 - "forgot_password_state.dart"
Cohesion: 0.20
Nodes (8): copyWith, errorCode, ForgotPasswordStatus, hashCode, isLoading, isSuccess, operator, status

### Community 52 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.17
Nodes (6): main, loadFamily, _loadFonts, main, _precacheHomeImages, providers

### Community 53 - "flutter_launcher_icons"
Cohesion: 0.22
Nodes (8): flutter_launcher_icons, adaptive_icon_background, adaptive_icon_foreground, android, background_color_ios, image_path, ios, remove_alpha_ios

### Community 54 - "app_themes.dart"
Cohesion: 0.22
Nodes (4): AppThemes, _buildTheme, darkTheme, lightTheme

### Community 55 - "app_routes.dart"
Cohesion: 0.14
Nodes (13): AppRoutes, cart, details, forgotPassword, login, main, onboarding, search (+5 more)

### Community 56 - "auth_failure.dart"
Cohesion: 0.29
Nodes (5): AuthErrorCode, AuthFailure, code, hashCode, operator

### Community 57 - "int get"
Cohesion: 0.17
Nodes (9): email, ForgotPasswordRequestModel, hashCode, operator, hashCode, identifier, operator, password (+1 more)

### Community 58 - "login_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, LoginRequestModel, operator, password

### Community 59 - "wishlist_filter_bottom_sheet.dart"
Cohesion: 0.11
Nodes (17): borderColor, build, createState, _FilterSelectableChip, _handleApply, _handleReset, initialMinRating, initialPriceRange (+9 more)

### Community 62 - "home_repo_fake.dart"
Cohesion: 0.09
Nodes (17): avatarAsset, categorySampleAsset, dealProductAsset, delay, fetchHomeData, flatHeelsGlitterAsset, flatHeelsShoesAsset, heroBannerAsset (+9 more)

### Community 63 - "app_bottom_nav_bar.dart"
Cohesion: 0.11
Nodes (18): AppBottomNavBar, build, cartIconAsset, cartLabel, currentIndex, homeIconAsset, homeLabel, iconAsset (+10 more)

### Community 64 - "VoidCallback?"
Cohesion: 0.15
Nodes (8): actionText, AuthFooterLink, build, onActionPressed, promptText, build, onGetStarted, WelcomeViewBody

### Community 65 - "analysis_options.yaml"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 66 - "wishlist_product_model.dart"
Cohesion: 0.14
Nodes (13): formattedPrice, formattedReviewCount, id, imagePath, key, matchesQuery, price, rating (+5 more)

### Community 67 - "main.dart"
Cohesion: 0.12
Nodes (10): build, createState, dispose, initState, locale, main, _ownsRouter, router (+2 more)

### Community 68 - "app_product_card.dart"
Cohesion: 0.11
Nodes (17): AppProductCard, build, cacheHeight, cacheWidth, description, discountText, formattedReviewCount, imageHeight (+9 more)

### Community 69 - "home_state.dart"
Cohesion: 0.12
Nodes (13): copyWith, currentBannerIndex, data, filteredDealProducts, filteredTrendingProducts, hasActiveSearch, hashCode, hasSearchResults (+5 more)

### Community 70 - "static const String"
Cohesion: 0.40
Nodes (3): assetPath, build, WelcomeBackgroundImage

### Community 71 - "app_search_bar.dart"
Cohesion: 0.12
Nodes (14): AppSearchBar, build, clearTooltip, controller, focusNode, hintText, micIconAsset, onChanged (+6 more)

### Community 72 - "home_product_model.dart"
Cohesion: 0.12
Nodes (15): cacheHeight, cacheWidth, currentPrice, discountPercent, HomeProductKey, HomeProductModel, id, imagePath (+7 more)

### Community 73 - "app_section_filter_header.dart"
Cohesion: 0.15
Nodes (11): AppSectionFilterHeader, build, filterIconAsset, filterLabel, isFilterActive, isSortActive, onFilterPressed, onSortPressed (+3 more)

### Community 74 - "home_hero_carousel.dart"
Cohesion: 0.10
Nodes (16): cacheHeight, cacheWidth, HomePromoBannerModel, id, imagePath, banner, banners, build (+8 more)

### Community 75 - "home_data_model.dart"
Cohesion: 0.12
Nodes (12): avatarAssetPath, categories, dealProducts, flatHeelsGlitterAssetPath, flatHeelsShoesAssetPath, HomeDataModel, isEmpty, promoBanners (+4 more)

### Community 76 - "home_products_carousel.dart"
Cohesion: 0.13
Nodes (12): AppProductCardVariant, build, createState, dispose, HomeProductsCarousel, _HomeProductsCarouselState, initState, onProductTap (+4 more)

### Community 77 - "package:go_router/go_router.dart"
Cohesion: 0.15
Nodes (5): duration, build, MainShellView, navigationShell, _onTabSelected

### Community 78 - "home_flat_heels_banner.dart"
Cohesion: 0.17
Nodes (9): build, glitterAssetPath, HomeFlatHeelsBanner, onVisitNowPressed, shoesAssetPath, build, HomeNewArrivalsCard, imagePath (+1 more)

### Community 79 - "app_promo_action_button.dart"
Cohesion: 0.06
Nodes (25): AppPrimaryButton, borderRadius, build, height, isEnabled, isLoading, label, onPressed (+17 more)

### Community 80 - "home_view.dart"
Cohesion: 0.17
Nodes (7): build, homeRepo, onCategoryPressed, onFilterPressed, onSortPressed, onVoiceSearchPressed, _openPlaceholderDetails

### Community 81 - "State"
Cohesion: 0.23
Nodes (10): HomeHeroCarousel, _HomeHeroCarouselState, OnboardingViewBody, _OnboardingViewBodyState, SplashView, _SplashViewState, WishlistFilterBottomSheet, _WishlistFilterBottomSheetState (+2 more)

### Community 82 - "home_cubit.dart"
Cohesion: 0.22
Nodes (6): clearSearch, _filterProducts, _homeRepo, loadHome, setBannerIndex, updateSearchQuery

### Community 83 - "app_rating_row.dart"
Cohesion: 0.20
Nodes (9): AppRatingRow, build, formattedReviewCount, rating, reviewCount, semanticLabel, starCount, starEmptyAsset (+1 more)

### Community 85 - "home_category_model.dart"
Cohesion: 0.25
Nodes (7): cacheSize, HomeCategoryModel, HomeCategoryType, id, imagePath, type, HomeCategoryLocalization

### Community 86 - "forgot_password_cubit_test.dart"
Cohesion: 0.17
Nodes (7): callCount, lastRequest, login, main, pendingCompleter, requestPasswordReset, signUp

### Community 87 - "home_promo_section_header.dart"
Cohesion: 0.25
Nodes (7): backgroundColor, build, HomePromoSectionHeader, iconAsset, onViewAllPressed, subtitle, title

### Community 88 - "wishlist_sort_bottom_sheet.dart"
Cohesion: 0.12
Nodes (12): build, categories, HomeCategoriesSection, onCategoryPressed, build, isSelected, label, onSelected (+4 more)

### Community 89 - "app_action_chip_button.dart"
Cohesion: 0.25
Nodes (6): AppActionChipButton, build, iconAsset, isActive, label, onPressed

### Community 90 - "home_localization_ext.dart"
Cohesion: 0.33
Nodes (3): localizedDescription, localizedLabel, localizedTitle

### Community 91 - "welcome_view_test.dart"
Cohesion: 0.20
Nodes (4): loadFamily, _loadFonts, main, main

### Community 92 - "login_cubit_test.dart"
Cohesion: 0.18
Nodes (7): callCount, lastRequest, login, main, pendingCompleter, requestPasswordReset, signUp

### Community 93 - "app_top_bar.dart"
Cohesion: 0.18
Nodes (10): AppTopBar, avatarAssetPath, brandName, build, logoMarkAsset, menuIconAsset, menuSemanticLabel, onAvatarPressed (+2 more)

### Community 94 - "forgot_password_view_test.dart"
Cohesion: 0.18
Nodes (6): callCount, completer, login, main, requestPasswordReset, signUp

### Community 95 - "wishlist_golden_test.dart"
Cohesion: 0.18
Nodes (6): main, loadFamily, _loadFonts, main, _precacheWishlistImages, providers

### Community 96 - "placeholder_details_view.dart"
Cohesion: 0.20
Nodes (6): build, entityId, _handleBack, PlaceholderDetailsView, showBackButton, title

### Community 97 - "wishlist_view.dart"
Cohesion: 0.20
Nodes (5): build, onVoiceSearchPressed, _openPlaceholderDetails, wishlistRepo, WishlistView

### Community 98 - "app_status_views.dart"
Cohesion: 0.20
Nodes (8): actionLabel, AppFeedbackView, AppLoadingView, build, icon, label, message, onActionPressed

### Community 99 - "wishlist_cubit.dart"
Cohesion: 0.20
Nodes (8): applyFilters, clearSearch, _computeVisibleProducts, loadWishlist, resetAllFilters, setSortOption, updateSearchQuery, _wishlistRepo

### Community 100 - "WishlistCubit"
Cohesion: 0.22
Nodes (9): WishlistCubit, WishlistState, build, _handleClearSearch, _handleResetAllFilters, _openSortSheet, _WishlistContentScrollView, WishlistViewBody (+1 more)

### Community 103 - "wishlist_localization_ext.dart"
Cohesion: 0.25
Nodes (5): WishlistSortOption, localizedDescription, localizedLabel, localizedTitle, WishlistSortLocalization

### Community 104 - "auth_social_section.dart"
Cohesion: 0.25
Nodes (6): AuthSocialSection, build, _noop, onApplePressed, onFacebookPressed, onGooglePressed

### Community 105 - "List"
Cohesion: 0.25
Nodes (5): avatarAssetPath, isEmpty, products, totalItemsLabel, WishlistDataModel

### Community 106 - "package:flutter/services.dart"
Cohesion: 0.29
Nodes (3): build, onGetStarted, WelcomeView

## Knowledge Gaps
- **927 isolated node(s):** `AppRouter`, `createRouter`, `label`, `iconAsset`, `onPressed` (+922 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1144 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AuthRepo` connect `AuthRepo` to `forgot_password_view.dart`, `app_page_indicator.dart`, `sign_up_cubit.dart`, `login_view.dart`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **What connects `AppRouter`, `createRouter`, `label` to the rest of the system?**
  _927 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Figma to Flutter Skill` be split into smaller, more focused modules?**
  _Cohesion score 0.07956989247311828 - nodes in this community are weakly interconnected._
- **Why does `AuthUserModel` connect `auth_user_model.dart` to `login_view_test.dart`, `sign_up_state.dart`, `login_state.dart`, `login_cubit_test.dart`, `sign_up_cubit_test.dart`?**
  _High betweenness centrality (0.008) - this node is a cross-community bridge._
- **Should `sign_up_form.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.11067193675889328 - nodes in this community are weakly interconnected._
- **Why does `HomeDataModel` connect `home_data_model.dart` to `home_view_body.dart`, `home_state.dart`?**
  _High betweenness centrality (0.007) - this node is a cross-community bridge._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.017094017094017096 - nodes in this community are weakly interconnected._