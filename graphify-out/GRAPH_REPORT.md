# Graph Report - design-with-ai  (2026-12-30)

## Corpus Check
- 194 files · ~489,516 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 2169 nodes · 3227 edges · 139 communities (128 shown, 11 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `2c49e4f0`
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
- package:design_with_ai/main.dart
- Default Flutter Template Branding & Launch Assets
- MainActivity.kt
- Runner-Bridging-Header.h
- iOS Launch Screen Assets README
- app_router.dart
- Routing with go_router
- flutter_native_splash
- onboarding_bottom_bar.dart
- package:material_ui/material_ui.dart
- profile_form.dart
- auth_password_field.dart
- onboarding_item_model.dart
- onboarding_repo_fake.dart
- HomeCubit
- login_state.dart
- login_form.dart
- app_text_field.dart
- app_page_indicator.dart
- login_view_test.dart
- package:flutter/services.dart
- app_labeled_text_field.dart
- wishlist_view_body.dart
- StatelessWidget
- forgot_password_form.dart
- auth_identifier_field.dart
- package:flutter_svg/flutter_svg.dart
- package:flutter_bloc/flutter_bloc.dart
- profile_cubit_test.dart
- profile_validators.dart
- login_view_body.dart
- dependencies
- home_view_body.dart
- auth_user_model.dart
- AuthRepo
- wishlist_state.dart
- List
- forgot_password_view.dart
- splash_view.dart
- sign_up_state.dart
- forgot_password_state.dart
- package:design_with_ai/core/routing/app_routes.dart
- flutter_launcher_icons
- app_themes.dart
- app_routes.dart
- auth_failure.dart
- int get
- login_request_model.dart
- product_details_repo_fake.dart
- AppThemeExtensionContext
- AppThemeExtension
- home_repo_fake.dart
- app_bottom_nav_bar.dart
- ../theme/app_text_styles.dart
- analysis_options.yaml
- wishlist_product_model.dart
- main.dart
- app_product_card.dart
- home_state.dart
- product_details_view_body.dart
- static const String
- home_product_model.dart
- app_section_filter_header.dart
- home_hero_carousel.dart
- home_data_model.dart
- home_products_carousel.dart
- profile_address_section.dart
- VoidCallback?
- app_promo_action_button.dart
- home_view.dart
- State
- home_cubit.dart
- app_rating_row.dart
- product_info_section.dart
- home_category_model.dart
- product_details_model.dart
- app_filter_bottom_sheet.dart
- profile_bank_section.dart
- user_profile_model.dart
- home_localization_ext.dart
- product_details_state.dart
- product_image_carousel.dart
- app_top_bar.dart
- product_similar_section.dart
- package:flutter_test/flutter_test.dart
- placeholder_details_view.dart
- wishlist_view.dart
- app_status_views.dart
- wishlist_cubit.dart
- product_details_cubit.dart
- similar_product_model.dart
- product_gradient_action_button.dart
- product_sort_filter.dart
- profile_state.dart
- bool get
- product_details_golden_test.dart
- product_details_view.dart
- profile_repo_fake.dart
- social_auth_button.dart
- profile_state_dropdown_field.dart
- forgot_password_golden_test.dart
- product_size_selector.dart
- design_with_ai pubspec.yaml
- product_policy_badges_row.dart
- pubspec.yaml
- product_details_localization_ext.dart
- flutter
- profile_view_body.dart
- sign_up_request_model.dart
- home_promo_banner_model.dart
- ProfileRepo
- dev_dependencies
- WishlistCubit
- Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf)
- Feature-First MVVM Architecture
- rules/graphify.md
- workflows/graphify.md
- d_flutter_projects_2_design_with_ai_ios_runner_generatedpluginregistrant_h
- sign_up_cubit.dart
- profile_cubit.dart
- profile_view.dart
- profile_avatar_section.dart
- ProfileCubit
- welcome_bottom_overlay.dart
- ../../data/models/wishlist_product_model.dart
- build
- HomeRepo
- profile_section_header.dart

## God Nodes (most connected - your core abstractions)
1. `AuthRepo` - 14 edges
2. `ProfileCubit` - 13 edges
3. `SignUpCubit` - 12 edges
4. `WishlistCubit` - 12 edges
5. `LoginCubit` - 11 edges
6. `HomeCubit` - 10 edges
7. `ProductDetailsCubit` - 10 edges
8. `dependencies` - 10 edges
9. `Figma to Flutter Skill` - 10 edges
10. `ForgotPasswordCubit` - 9 edges

## Surprising Connections (you probably didn't know these)
- `Direction-Aware Flutter APIs` --semantically_similar_to--> `Arabic/English RTL/LTR Verification Rules`  [INFERRED] [semantically similar]
  AGENTS.md → .agents/skills/figma-to-flutter/SKILL.md
- `Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo)` --semantically_similar_to--> `iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `Flutter Intl Localization (ar/en, S.of(context))` --references--> `enabled`  [INFERRED]
  AGENTS.md → pubspec.yaml
- `design_with_ai Project README` --conceptually_related_to--> `design_with_ai pubspec.yaml`  [INFERRED]
  README.md → pubspec.yaml
- `_ControlledForgotPasswordAuthRepo` --implements--> `AuthRepo`  [EXTRACTED]
  test/features/authentication/forgot_password_cubit_test.dart → lib/features/authentication/data/repos/auth_repo.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]

## Communities (139 total, 11 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.19
Nodes (13): Direction-Aware Flutter APIs, Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), Arabic Digit Normalization (٠-٩ to Latin), Forms and Validation Reference, Widget Tree and Performance Reference, Figma Console MCP, Widget Reuse Plan (REUSE/EXTEND/NEW-SHARED/NEW-LOCAL) (+5 more)

### Community 1 - "sign_up_form.dart"
Cohesion: 0.11
Nodes (22): FormFieldState, SignUpCubit, SignUpState, _autovalidateMode, build, _confirmPasswordController, _confirmPasswordFieldKey, _confirmPasswordFocusNode (+14 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (118): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+110 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.04
Nodes (50): AppThemeExtension get, accentPink, appColors, bannerPink, buyGradientEnd, buyGradientStart, cardBorder, carouselNavSurface (+42 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.05
Nodes (37): AppTextStyles, bold16, bold20, bold22, bold36, brandLogo18, brandLogo40, extraBold24 (+29 more)

### Community 5 - ".application"
Cohesion: 0.12
Nodes (13): Any, Bool, Flutter, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, FlutterSceneDelegate, AppDelegate (+5 more)

### Community 6 - "onboarding_view_body.dart"
Cohesion: 0.09
Nodes (21): _animateToPage, build, createState, _currentIndex, dispose, _handleGetStarted, _handleNext, _handlePrevious (+13 more)

### Community 7 - "Project foundation"
Cohesion: 0.29
Nodes (6): Phase 1: Collect (no edits), Phase 2: Native identity, Phase 3: Fonts, Phase 4: Theme, in `lib/core/theme/`, Phase 5: Verify and finish, Project foundation

### Community 8 - "package:design_with_ai/main.dart"
Cohesion: 0.09
Nodes (25): package:design_with_ai/core/routing/app_router.dart, package:design_with_ai/core/routing/page_transitions.dart, package:design_with_ai/core/routing/placeholder_details_view.dart, package:design_with_ai/core/theme/app_colors.dart, package:design_with_ai/core/theme/app_text_styles.dart, package:design_with_ai/core/theme/app_theme_extension.dart, package:design_with_ai/core/widgets/app_page_indicator.dart, package:design_with_ai/features/authentication/presentation/views/login_view.dart (+17 more)

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 16 - "app_router.dart"
Cohesion: 0.07
Nodes (27): ../../features/authentication/data/repos/auth_repo.dart, ../../features/authentication/data/repos/auth_repo_fake.dart, ../../features/authentication/presentation/views/forgot_password_view.dart, ../../features/authentication/presentation/views/login_view.dart, ../../features/authentication/presentation/views/sign_up_view.dart, ../../features/home/data/repos/home_repo.dart, ../../features/home/data/repos/home_repo_fake.dart, ../../features/home/presentation/views/home_view.dart (+19 more)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

### Community 18 - "flutter_native_splash"
Cohesion: 0.14
Nodes (13): color, color_dark, image, image_dark, flutter_native_splash, android_12, android_gravity, color (+5 more)

### Community 19 - "onboarding_bottom_bar.dart"
Cohesion: 0.13
Nodes (14): AlignmentGeometry, alignment, build, color, currentIndex, label, OnboardingBottomBar, _OnboardingNavActionButton (+6 more)

### Community 20 - "package:material_ui/material_ui.dart"
Cohesion: 0.05
Nodes (47): ../../../../core/theme/app_text_styles.dart, ../../../../core/theme/app_theme_extension.dart, ../../data/models/onboarding_item_model.dart, generated/l10n.dart, home_localization_ext.dart, duration, AuthErrorBanner, build (+39 more)

### Community 21 - "profile_form.dart"
Cohesion: 0.06
Nodes (33): _accountHolderController, _accountHolderFocusNode, _addressController, _addressFocusNode, _autovalidateMode, _bankAccountController, _bankAccountFocusNode, build (+25 more)

### Community 22 - "auth_password_field.dart"
Cohesion: 0.11
Nodes (18): FormFieldValidator, Iterable, AuthPasswordField, autofillHints, build, controller, enabled, fieldKey (+10 more)

### Community 23 - "onboarding_item_model.dart"
Cohesion: 0.22
Nodes (8): cacheHeight, cacheWidth, imageHeight, imagePath, imageWidth, OnboardingItemModel, OnboardingSlideType, type

### Community 24 - "onboarding_repo_fake.dart"
Cohesion: 0.25
Nodes (7): getOnboardingItems, OnboardingRepoFake, getOnboardingItems, OnboardingRepo, ../models/onboarding_item_model.dart, onboarding_repo.dart, _EmptyOnboardingRepo

### Community 25 - "HomeCubit"
Cohesion: 0.25
Nodes (8): HomeCubit, HomeState, HomeView, build, _handleClearSearch, _HomeContentScrollView, HomeViewBody, _HomeViewBodyState

### Community 26 - "login_state.dart"
Cohesion: 0.18
Nodes (10): ../../../data/models/auth_user_model.dart, copyWith, errorCode, hashCode, isLoading, LoginStatus, obscurePassword, operator (+2 more)

### Community 27 - "login_form.dart"
Cohesion: 0.11
Nodes (21): ../../../../core/utils/validators/auth_validators.dart, ../../../../core/widgets/auth_identifier_field.dart, ../../../../core/widgets/auth_password_field.dart, LoginCubit, LoginState, _autovalidateMode, build, createState (+13 more)

### Community 28 - "app_text_field.dart"
Cohesion: 0.07
Nodes (28): autocorrect, autofillHints, borderColor, borderRadius, build, contentPadding, controller, enabled (+20 more)

### Community 29 - "app_page_indicator.dart"
Cohesion: 0.05
Nodes (40): auth_repo.dart, Duration, activeColor, activeHeight, activeWidth, AppPageIndicator, build, count (+32 more)

### Community 30 - "login_view_test.dart"
Cohesion: 0.05
Nodes (59): Completer, AppTextField, package:design_with_ai/core/errors/auth_failure.dart, package:design_with_ai/core/widgets/app_auth_header.dart, package:design_with_ai/core/widgets/app_text_field.dart, package:design_with_ai/core/widgets/auth_error_banner.dart, package:design_with_ai/core/widgets/social_auth_button.dart, package:design_with_ai/features/authentication/data/models/auth_user_model.dart (+51 more)

### Community 31 - "package:flutter/services.dart"
Cohesion: 0.12
Nodes (15): AnnotatedRegion, build, onGetStarted, WelcomeView, package:design_with_ai/core/widgets/app_primary_button.dart, package:design_with_ai/features/home/presentation/views/home_view.dart, package:design_with_ai/features/welcome/presentation/views/welcome_view.dart, package:design_with_ai/features/welcome/presentation/widgets/welcome_background_image.dart (+7 more)

### Community 32 - "app_labeled_text_field.dart"
Cohesion: 0.07
Nodes (27): autocorrect, autofillHints, build, controller, enabled, enableSuggestions, errorText, fieldKey (+19 more)

### Community 33 - "wishlist_view_body.dart"
Cohesion: 0.08
Nodes (25): ../../../../core/widgets/app_search_bar.dart, ../../../../core/widgets/app_top_bar.dart, createState, crossAxisCount, data, dispose, initState, isCompact (+17 more)

### Community 34 - "StatelessWidget"
Cohesion: 0.06
Nodes (35): AppLabeledTextField, AuthIdentifierField, build, compareIconAsset, iconAsset, label, onTap, onViewSimilarPressed (+27 more)

### Community 35 - "forgot_password_form.dart"
Cohesion: 0.11
Nodes (21): AutovalidateMode, ../../../../core/widgets/auth_error_banner.dart, Cubit, forgot_password_notice.dart, forgot_password_success_banner.dart, FormState, ForgotPasswordCubit, ForgotPasswordView (+13 more)

### Community 36 - "auth_identifier_field.dart"
Cohesion: 0.12
Nodes (16): app_text_field.dart, GlobalKey, autofillHints, build, controller, enabled, fieldKey, focusNode (+8 more)

### Community 37 - "package:flutter_svg/flutter_svg.dart"
Cohesion: 0.09
Nodes (19): AuthSocialSection, build, _noop, onApplePressed, onFacebookPressed, onGooglePressed, backIconAsset, build (+11 more)

### Community 38 - "package:flutter_bloc/flutter_bloc.dart"
Cohesion: 0.14
Nodes (13): ../../../../core/errors/auth_failure.dart, ../../../data/models/forgot_password_request_model.dart, ../../../data/models/login_request_model.dart, forgot_password_state.dart, _authRepo, clearFeedback, submit, _authRepo (+5 more)

### Community 39 - "profile_cubit_test.dart"
Cohesion: 0.08
Nodes (25): UserProfileModel, package:design_with_ai/features/profile/data/models/user_profile_model.dart, package:design_with_ai/features/profile/data/repos/profile_repo.dart, package:design_with_ai/features/profile/data/repos/profile_repo_fake.dart, package:design_with_ai/features/profile/presentation/manager/profile_cubit/profile_cubit.dart, package:design_with_ai/features/profile/presentation/manager/profile_cubit/profile_state.dart, package:design_with_ai/features/profile/presentation/views/profile_view.dart, fetchProfile (+17 more)

### Community 40 - "profile_validators.dart"
Cohesion: 0.09
Nodes (20): auth_validators.dart, AuthValidators, _emailRegex, _minPasswordLengthRegex, _nonEmptyRegex, validateConfirmPassword, validateEmail, validatePassword (+12 more)

### Community 41 - "login_view_body.dart"
Cohesion: 0.09
Nodes (23): ../../../../core/widgets/app_auth_header.dart, ../../../../core/widgets/app_bottom_nav_bar.dart, ../../../../core/widgets/auth_footer_link.dart, ../../../../core/widgets/auth_social_section.dart, forgot_password_form.dart, build, ForgotPasswordViewBody, _maxContentWidth (+15 more)

### Community 42 - "dependencies"
Cohesion: 0.17
Nodes (12): dependencies, cupertino_icons, flutter, flutter_bloc, flutter_localizations, flutter_screenutil, flutter_svg, go_router (+4 more)

### Community 43 - "home_view_body.dart"
Cohesion: 0.06
Nodes (30): home_categories_section.dart, home_flat_heels_banner.dart, home_hero_carousel.dart, home_new_arrivals_card.dart, home_products_carousel.dart, home_promo_section_header.dart, home_special_offers_card.dart, home_sponsored_card.dart (+22 more)

### Community 44 - "auth_user_model.dart"
Cohesion: 0.29
Nodes (6): AuthUserModel, email, hashCode, id, operator, username

### Community 45 - "AuthRepo"
Cohesion: 0.10
Nodes (19): ../../data/repos/auth_repo.dart, ../../data/repos/auth_repo_fake.dart, AuthRepo, AuthRepoFake, authRepo, build, LoginView, authRepo (+11 more)

### Community 46 - "wishlist_state.dart"
Cohesion: 0.10
Nodes (19): ../../data/models/wishlist_data_model.dart, copyWith, data, hasActiveCriteria, hasActiveFilter, hasActiveSearch, hasActiveSort, hashCode (+11 more)

### Community 47 - "List"
Cohesion: 0.25
Nodes (7): build, items, OnboardingView, onGetStarted, onSkip, List, ../widgets/onboarding_view_body.dart

### Community 48 - "forgot_password_view.dart"
Cohesion: 0.17
Nodes (11): ../../../../core/routing/app_routes.dart, authRepo, build, _handleBack, build, _handleBack, _handleBack, ../manager/forgot_password_cubit/forgot_password_cubit.dart (+3 more)

### Community 49 - "splash_view.dart"
Cohesion: 0.15
Nodes (12): dart:async, build, createState, dispose, _handleSplashFinished, initState, _navigationTimer, onFinished (+4 more)

### Community 50 - "sign_up_state.dart"
Cohesion: 0.18
Nodes (10): copyWith, errorCode, hashCode, isLoading, obscureConfirmPassword, obscurePassword, operator, SignUpStatus (+2 more)

### Community 51 - "forgot_password_state.dart"
Cohesion: 0.20
Nodes (9): copyWith, errorCode, ForgotPasswordState, ForgotPasswordStatus, hashCode, isLoading, isSuccess, operator (+1 more)

### Community 52 - "package:design_with_ai/core/routing/app_routes.dart"
Cohesion: 0.12
Nodes (19): package:design_with_ai/core/routing/app_routes.dart, package:design_with_ai/core/widgets/app_bottom_nav_bar.dart, package:design_with_ai/core/widgets/app_top_bar.dart, package:design_with_ai/features/home/data/repos/home_repo_fake.dart, package:design_with_ai/features/home/presentation/manager/home_cubit/home_cubit.dart, package:design_with_ai/features/home/presentation/manager/home_cubit/home_state.dart, package:design_with_ai/features/home/presentation/views/main_shell_view.dart, package:design_with_ai/features/home/presentation/widgets/home_special_offers_card.dart (+11 more)

### Community 53 - "flutter_launcher_icons"
Cohesion: 0.22
Nodes (8): flutter_launcher_icons, adaptive_icon_background, adaptive_icon_foreground, android, background_color_ios, image_path, ios, remove_alpha_ios

### Community 54 - "app_themes.dart"
Cohesion: 0.22
Nodes (8): app_colors.dart, app_text_styles.dart, app_theme_extension.dart, Color, AppThemes, _buildTheme, darkTheme, lightTheme

### Community 55 - "app_routes.dart"
Cohesion: 0.12
Nodes (15): AppRoutes, cart, details, forgotPassword, login, main, onboarding, productDetails (+7 more)

### Community 56 - "auth_failure.dart"
Cohesion: 0.29
Nodes (6): Exception, AuthErrorCode, AuthFailure, code, hashCode, operator

### Community 57 - "int get"
Cohesion: 0.33
Nodes (5): int get, email, ForgotPasswordRequestModel, hashCode, operator

### Community 58 - "login_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, LoginRequestModel, operator, password

### Community 59 - "product_details_repo_fake.dart"
Cohesion: 0.10
Nodes (20): defaultGalleryImages, delay, fetchProductDetails, ProductDetailsRepoFake, returnEmpty, similarImage1, similarImage2, similarImage3 (+12 more)

### Community 62 - "home_repo_fake.dart"
Cohesion: 0.11
Nodes (18): home_repo.dart, avatarAsset, categorySampleAsset, dealProductAsset, delay, fetchHomeData, flatHeelsGlitterAsset, flatHeelsShoesAsset (+10 more)

### Community 63 - "app_bottom_nav_bar.dart"
Cohesion: 0.11
Nodes (18): AppBottomNavBar, build, cartIconAsset, cartLabel, currentIndex, homeIconAsset, homeLabel, iconAsset (+10 more)

### Community 64 - "../theme/app_text_styles.dart"
Cohesion: 0.07
Nodes (24): AppActionChipButton, build, iconAsset, isActive, label, onPressed, AppAuthHeader, build (+16 more)

### Community 65 - "analysis_options.yaml"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 66 - "wishlist_product_model.dart"
Cohesion: 0.17
Nodes (11): formattedPrice, formattedReviewCount, id, imagePath, key, matchesQuery, price, rating (+3 more)

### Community 67 - "main.dart"
Cohesion: 0.12
Nodes (17): core/routing/app_router.dart, core/theme/app_themes.dart, GoRouter?, build, createState, dispose, initState, locale (+9 more)

### Community 68 - "app_product_card.dart"
Cohesion: 0.11
Nodes (18): app_rating_row.dart, AppProductCard, build, cacheHeight, cacheWidth, description, discountText, formattedReviewCount (+10 more)

### Community 69 - "home_state.dart"
Cohesion: 0.12
Nodes (16): ../../data/models/home_data_model.dart, copyWith, currentBannerIndex, data, filteredDealProducts, filteredTrendingProducts, hasActiveSearch, hashCode (+8 more)

### Community 70 - "product_details_view_body.dart"
Cohesion: 0.07
Nodes (35): ../../../../core/widgets/app_filter_bottom_sheet.dart, ../../../../core/widgets/app_sort_bottom_sheet.dart, ProductDetailsCubit, ProductDetailsState, ProductDetailsView, build, createState, isCompact (+27 more)

### Community 71 - "static const String"
Cohesion: 0.07
Nodes (25): AppCarouselNavButton, build, chevronRightAsset, isPrevious, onPressed, semanticLabel, AppSearchBar, build (+17 more)

### Community 72 - "home_product_model.dart"
Cohesion: 0.13
Nodes (14): int?, cacheHeight, cacheWidth, currentPrice, discountPercent, HomeProductModel, id, imagePath (+6 more)

### Community 73 - "app_section_filter_header.dart"
Cohesion: 0.15
Nodes (12): app_action_chip_button.dart, AppSectionFilterHeader, build, filterIconAsset, filterLabel, isFilterActive, isSortActive, onFilterPressed (+4 more)

### Community 74 - "home_hero_carousel.dart"
Cohesion: 0.13
Nodes (15): ../../data/models/home_promo_banner_model.dart, banner, banners, build, createState, currentIndex, dispose, _HeroPromoBannerSlide (+7 more)

### Community 75 - "home_data_model.dart"
Cohesion: 0.12
Nodes (15): home_category_model.dart, home_product_model.dart, home_promo_banner_model.dart, avatarAssetPath, categories, dealProducts, flatHeelsGlitterAssetPath, flatHeelsShoesAssetPath (+7 more)

### Community 76 - "home_products_carousel.dart"
Cohesion: 0.14
Nodes (13): ../../../../core/widgets/app_carousel_nav_button.dart, ../../../../core/widgets/app_product_card.dart, AppProductCardVariant, build, createState, dispose, initState, onProductTap (+5 more)

### Community 77 - "profile_address_section.dart"
Cohesion: 0.11
Nodes (18): addressController, addressFocusNode, bankAccountFocusNode, build, cityController, cityFocusNode, countryController, countryFocusNode (+10 more)

### Community 78 - "VoidCallback?"
Cohesion: 0.08
Nodes (23): ../../../../core/widgets/app_promo_action_button.dart, build, glitterAssetPath, HomeFlatHeelsBanner, onVisitNowPressed, shoesAssetPath, build, HomeNewArrivalsCard (+15 more)

### Community 79 - "app_promo_action_button.dart"
Cohesion: 0.09
Nodes (21): EdgeInsetsGeometry, AppPrimaryButton, borderRadius, build, height, isEnabled, isLoading, label (+13 more)

### Community 80 - "home_view.dart"
Cohesion: 0.18
Nodes (10): ../../data/repos/home_repo_fake.dart, homeRepo, onCategoryPressed, onFilterPressed, onSortPressed, onVoiceSearchPressed, _openPlaceholderDetails, _openProductDetails (+2 more)

### Community 81 - "State"
Cohesion: 0.27
Nodes (10): AppFilterBottomSheet, _AppFilterBottomSheetState, HomeProductsCarousel, _HomeProductsCarouselState, OnboardingViewBody, _OnboardingViewBodyState, SplashView, _SplashViewState (+2 more)

### Community 82 - "home_cubit.dart"
Cohesion: 0.22
Nodes (8): ../../data/repos/home_repo.dart, home_state.dart, clearSearch, _filterProducts, _homeRepo, loadHome, setBannerIndex, updateSearchQuery

### Community 83 - "app_rating_row.dart"
Cohesion: 0.14
Nodes (13): AppRatingRow, build, formattedReviewCount, rating, reviewCount, semanticLabel, spacing, starCount (+5 more)

### Community 84 - "product_info_section.dart"
Cohesion: 0.09
Nodes (22): ../../../../core/widgets/app_rating_row.dart, build, _collapsedCharLimit, description, discountPercent, _ExpandableDescriptionText, formattedCurrentPrice, formattedOldPrice (+14 more)

### Community 85 - "home_category_model.dart"
Cohesion: 0.25
Nodes (7): cacheSize, HomeCategoryModel, HomeCategoryType, id, imagePath, type, HomeCategoryLocalization

### Community 86 - "product_details_model.dart"
Cohesion: 0.10
Nodes (19): availableSizes, currentPrice, defaultSize, discountPercent, formattedCurrentPrice, formattedOldPrice, formattedReviewCount, hashCode (+11 more)

### Community 87 - "app_filter_bottom_sheet.dart"
Cohesion: 0.11
Nodes (18): app_primary_button.dart, borderColor, build, createState, _FilterSelectableChip, _handleApply, _handleReset, initialMinRating (+10 more)

### Community 88 - "profile_bank_section.dart"
Cohesion: 0.08
Nodes (28): ../../../../core/utils/validators/profile_validators.dart, ../../../../core/widgets/app_labeled_text_field.dart, FocusNode, accountHolderController, accountHolderFocusNode, bankAccountController, bankAccountFocusNode, build (+20 more)

### Community 89 - "user_profile_model.dart"
Cohesion: 0.14
Nodes (13): accountHolderName, address, avatarAssetPath, bankAccountNumber, city, copyWith, country, email (+5 more)

### Community 90 - "home_localization_ext.dart"
Cohesion: 0.25
Nodes (7): ../../data/models/home_category_model.dart, ../../data/models/home_product_model.dart, HomeProductKey, HomeProductLocalization, localizedDescription, localizedLabel, localizedTitle

### Community 91 - "product_details_state.dart"
Cohesion: 0.11
Nodes (18): ProductDetailsModel, copyWith, currentImageIndex, hasActiveFilter, hasActiveSort, hashCode, hasSimilarResults, isDescriptionExpanded (+10 more)

### Community 92 - "product_image_carousel.dart"
Cohesion: 0.15
Nodes (13): ../../../../core/widgets/app_page_indicator.dart, _animateTo, build, createState, currentIndex, didUpdateWidget, dispose, images (+5 more)

### Community 93 - "app_top_bar.dart"
Cohesion: 0.18
Nodes (10): AppTopBar, avatarAssetPath, brandName, build, logoMarkAsset, menuIconAsset, menuSemanticLabel, onAvatarPressed (+2 more)

### Community 94 - "product_similar_section.dart"
Cohesion: 0.14
Nodes (13): ../../../../core/widgets/app_section_filter_header.dart, build, isCompact, isFilterActive, isSortActive, onFilterPressed, onProductTap, onResetFilters (+5 more)

### Community 95 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.11
Nodes (16): package:design_with_ai/core/utils/validators/auth_validators.dart, package:design_with_ai/core/utils/validators/profile_validators.dart, package:design_with_ai/features/wishlist/data/repos/wishlist_repo_fake.dart, package:design_with_ai/features/wishlist/presentation/manager/wishlist_cubit/wishlist_cubit.dart, package:design_with_ai/features/wishlist/presentation/manager/wishlist_cubit/wishlist_state.dart, package:design_with_ai/generated/l10n.dart, package:flutter_test/flutter_test.dart, package:flutter/widgets.dart (+8 more)

### Community 96 - "placeholder_details_view.dart"
Cohesion: 0.20
Nodes (9): app_routes.dart, build, entityId, _handleBack, PlaceholderDetailsView, showBackButton, title, AppRoutes.splash (+1 more)

### Community 97 - "wishlist_view.dart"
Cohesion: 0.15
Nodes (12): ../../data/repos/wishlist_repo_fake.dart, build, build, onVoiceSearchPressed, _openPlaceholderDetails, _openProductDetails, wishlistRepo, WishlistView (+4 more)

### Community 98 - "app_status_views.dart"
Cohesion: 0.20
Nodes (9): IconData, actionLabel, AppFeedbackView, AppLoadingView, build, icon, label, message (+1 more)

### Community 99 - "wishlist_cubit.dart"
Cohesion: 0.18
Nodes (10): ../../data/repos/wishlist_repo.dart, applyFilters, clearSearch, _computeVisibleProducts, loadWishlist, resetAllFilters, setSortOption, updateSearchQuery (+2 more)

### Community 100 - "product_details_cubit.dart"
Cohesion: 0.14
Nodes (13): ../../../../../core/utils/product_sort_filter.dart, applyFilters, _computeVisibleSimilarProducts, loadProduct, nextImage, previousImage, _repo, resetFilters (+5 more)

### Community 101 - "similar_product_model.dart"
Cohesion: 0.14
Nodes (13): formattedPrice, formattedReviewCount, hashCode, id, imagePath, key, operator, price (+5 more)

### Community 102 - "product_gradient_action_button.dart"
Cohesion: 0.15
Nodes (12): build, buyNowIconAsset, cartIconAsset, gradientEnd, gradientStart, iconAsset, label, onBuyNowPressed (+4 more)

### Community 103 - "product_sort_filter.dart"
Cohesion: 0.32
Nodes (7): localizedLabel, ProductPriceRange, ProductPriceRangeLocalization, ProductSortOption, ProductSortOptionLocalization, WishlistPriceRange, WishlistSortOption

### Community 104 - "profile_state.dart"
Cohesion: 0.15
Nodes (12): copyWith, fieldErrors, hashCode, isSaving, _listEquals, _mapEquals, operator, profile (+4 more)

### Community 105 - "bool get"
Cohesion: 0.25
Nodes (7): bool get, avatarAssetPath, isEmpty, products, totalItemsLabel, WishlistDataModel, wishlist_product_model.dart

### Community 106 - "product_details_golden_test.dart"
Cohesion: 0.17
Nodes (10): package:design_with_ai/core/utils/product_sort_filter.dart, package:design_with_ai/features/product_details/data/repos/product_details_repo_fake.dart, package:design_with_ai/features/product_details/presentation/manager/product_details_cubit/product_details_cubit.dart, package:design_with_ai/features/product_details/presentation/manager/product_details_cubit/product_details_state.dart, main, loadFamily, _loadFonts, main (+2 more)

### Community 107 - "product_details_view.dart"
Cohesion: 0.18
Nodes (10): ../../data/repos/product_details_repo.dart, ../../data/repos/product_details_repo_fake.dart, build, _openCart, _openSimilarProduct, productDetailsRepo, productId, ../manager/product_details_cubit/product_details_cubit.dart (+2 more)

### Community 108 - "profile_repo_fake.dart"
Cohesion: 0.17
Nodes (11): defaultAvatarAsset, fetchProfile, getStateOptions, loadDelay, sampleProfile, saveDelay, saveProfile, _stateOptions (+3 more)

### Community 109 - "social_auth_button.dart"
Cohesion: 0.20
Nodes (9): dart:math, double?, build, icon, onPressed, semanticLabel, size, SocialAuthButton (+1 more)

### Community 110 - "profile_state_dropdown_field.dart"
Cohesion: 0.17
Nodes (11): build, chevronIconAsset, enabled, errorText, hintText, label, onChanged, options (+3 more)

### Community 111 - "forgot_password_golden_test.dart"
Cohesion: 0.18
Nodes (9): dart:io, package:design_with_ai/features/authentication/presentation/views/forgot_password_view.dart, package:design_with_ai/features/authentication/presentation/views/sign_up_view.dart, loadFamily, _loadFonts, main, loadFamily, _loadFonts (+1 more)

### Community 112 - "product_size_selector.dart"
Cohesion: 0.20
Nodes (9): build, isSelected, label, onSizeSelected, onTap, _ProductSizeChip, ProductSizeSelector, selectedSize (+1 more)

### Community 113 - "design_with_ai pubspec.yaml"
Cohesion: 0.22
Nodes (9): ScreenUtilInit 375x812 Figma Base Frame, Verification Viewport Matrix (360x640, 390x844, 430x932, 800x1280), @Preview & MultiPreview Annotations, Flutter Widget Preview Skill, Static Analysis Configuration (package:flutter_lints), flutter_screenutil (^5.9.3), material_ui (^1.1.0), design_with_ai pubspec.yaml (+1 more)

### Community 114 - "product_policy_badges_row.dart"
Cohesion: 0.22
Nodes (8): build, iconAsset, label, _PolicyBadge, ProductPolicyBadgesRow, returnPolicyIconAsset, storePinIconAsset, vipLockIconAsset

### Community 115 - "pubspec.yaml"
Cohesion: 0.22
Nodes (8): description, environment, sdk, flutter_intl, enabled, name, publish_to, version

### Community 116 - "product_details_localization_ext.dart"
Cohesion: 0.25
Nodes (7): ../../data/models/product_details_model.dart, ../../data/models/similar_product_model.dart, ProductDetailsKey, localizedDescription, localizedSubtitle, localizedTitle, ProductDetailsLocalization

### Community 117 - "flutter"
Cohesion: 0.25
Nodes (8): flutter, assets, fonts, uses-material-design, asset, family, fonts, weight

### Community 118 - "profile_view_body.dart"
Cohesion: 0.20
Nodes (9): ../../../../core/widgets/app_status_views.dart, _maxContentWidth, onBackPressed, onChangePasswordPressed, onEditPhotoPressed, ../manager/profile_cubit/profile_state.dart, profile_app_bar.dart, profile_avatar_section.dart (+1 more)

### Community 119 - "sign_up_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, operator, password, SignUpRequestModel

### Community 120 - "home_promo_banner_model.dart"
Cohesion: 0.33
Nodes (5): cacheHeight, cacheWidth, HomePromoBannerModel, id, imagePath

### Community 121 - "ProfileRepo"
Cohesion: 0.22
Nodes (8): ProfileRepoFake, fetchProfile, getStateOptions, ProfileRepo, saveProfile, ../models/user_profile_model.dart, _StubProfileRepo, _ErrorProfileRepo

### Community 122 - "dev_dependencies"
Cohesion: 0.33
Nodes (6): dev_dependencies, flutter_launcher_icons, flutter_lints, flutter_native_splash, flutter_test, sdk

### Community 123 - "WishlistCubit"
Cohesion: 0.22
Nodes (9): WishlistCubit, WishlistState, build, _handleClearSearch, _handleResetAllFilters, _openSortSheet, _WishlistContentScrollView, WishlistViewBody (+1 more)

### Community 124 - "Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf)"
Cohesion: 0.50
Nodes (4): Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf), Flutter Build Responsive Layout Skill, Flutter Constraint Violation Diagnostics, Flutter Fix Layout Issues Skill

### Community 125 - "Feature-First MVVM Architecture"
Cohesion: 1.00
Nodes (3): Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern, Feature-First MVVM Architecture

### Community 129 - "sign_up_cubit.dart"
Cohesion: 0.25
Nodes (7): ../../../data/models/sign_up_request_model.dart, _authRepo, clearError, signUp, toggleConfirmPasswordVisibility, togglePasswordVisibility, sign_up_state.dart

### Community 130 - "profile_cubit.dart"
Cohesion: 0.25
Nodes (7): ../../data/models/user_profile_model.dart, ../../data/repos/profile_repo.dart, clearFeedback, loadProfile, _repo, saveProfile, profile_state.dart

### Community 131 - "profile_view.dart"
Cohesion: 0.25
Nodes (7): ../../data/repos/profile_repo_fake.dart, build, _handleEditPhoto, profileRepo, ProfileView, ../manager/profile_cubit/profile_cubit.dart, ../widgets/profile_view_body.dart

### Community 132 - "profile_avatar_section.dart"
Cohesion: 0.25
Nodes (7): avatarAssetPath, build, editIconAsset, enabled, onEditPressed, ProfileAvatarSection, _tapTargetSize

### Community 133 - "ProfileCubit"
Cohesion: 0.29
Nodes (7): ProfileCubit, ProfileState, _handleInputChanged, _handleStateChanged, _handleSubmit, build, ProfileViewBody

### Community 134 - "welcome_bottom_overlay.dart"
Cohesion: 0.33
Nodes (5): ../../../../core/widgets/app_primary_button.dart, build, _maxContentWidth, onGetStarted, WelcomeBottomOverlay

### Community 135 - "../../data/models/wishlist_product_model.dart"
Cohesion: 0.33
Nodes (5): ../../data/models/wishlist_product_model.dart, WishlistProductKey, localizedDescription, localizedTitle, WishlistProductLocalization

### Community 136 - "build"
Cohesion: 0.40
Nodes (5): build, _handleChangePassword, AppRoutes.forgotPassword, AppRoutes.signUp, AppRoutes.welcome

### Community 137 - "HomeRepo"
Cohesion: 0.40
Nodes (4): HomeRepoFake, fetchHomeData, HomeRepo, ../models/home_data_model.dart

### Community 138 - "profile_section_header.dart"
Cohesion: 0.40
Nodes (4): build, isPrimary, ProfileSectionHeader, title

## Knowledge Gaps
- **1372 isolated node(s):** `Testing`, `code`, `operator`, `hashCode`, `AppRouter` (+1367 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1572 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `OnboardingItemModel` connect `onboarding_item_model.dart` to `package:material_ui/material_ui.dart`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **Why does `HomeCategoryLocalization` connect `home_category_model.dart` to `home_localization_ext.dart`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **What connects `Testing`, `code`, `operator` to the rest of the system?**
  _1372 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `sign_up_form.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.11067193675889328 - nodes in this community are weakly interconnected._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.01680672268907563 - nodes in this community are weakly interconnected._
- **Should `app_theme_extension.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.0392156862745098 - nodes in this community are weakly interconnected._
- **Should `app_text_styles.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05263157894736842 - nodes in this community are weakly interconnected._