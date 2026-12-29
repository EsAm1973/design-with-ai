# Graph Report - design_with_ai  (2026-12-29)

## Corpus Check
- 138 files · ~34,613 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 1400 nodes · 2031 edges · 93 communities (84 shown, 9 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0c57e293`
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
- package:flutter_screenutil/flutter_screenutil.dart
- VoidCallback?
- auth_password_field.dart
- onboarding_item_model.dart
- onboarding_repo_fake.dart
- StatelessWidget
- login_state.dart
- login_form.dart
- app_text_field.dart
- app_page_indicator.dart
- login_cubit_test.dart
- onboarding_golden_test.dart
- login_view_test.dart
- social_auth_button.dart
- app_primary_button.dart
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
- ../theme/app_text_styles.dart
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
- sign_up_request_model.dart
- AppThemeExtensionContext
- AppThemeExtension
- home_repo_fake.dart
- app_bottom_nav_bar.dart
- VoidCallback?
- analysis_options.yaml
- welcome_bottom_overlay.dart
- main.dart
- app_product_card.dart
- home_state.dart
- static const String
- app_search_bar.dart
- home_product_model.dart
- build
- home_hero_carousel.dart
- home_data_model.dart
- home_products_carousel.dart
- app_page_indicator.dart
- home_flat_heels_banner.dart
- app_promo_action_button.dart
- home_view.dart
- State
- home_cubit.dart
- app_rating_row.dart
- home_featured_header.dart
- home_category_model.dart
- home_app_bar.dart
- home_promo_section_header.dart
- home_categories_section.dart
- app_action_chip_button.dart
- home_localization_ext.dart
- home_promo_banner_model.dart
- HomeRepo

## God Nodes (most connected - your core abstractions)
1. `AuthRepo` - 14 edges
2. `SignUpCubit` - 12 edges
3. `LoginCubit` - 11 edges
4. `HomeCubit` - 10 edges
5. `dependencies` - 10 edges
6. `Figma to Flutter Skill` - 10 edges
7. `flutter_native_splash` - 9 edges
8. `ForgotPasswordCubit` - 9 edges
9. `Routing with go_router` - 8 edges
10. `flutter_launcher_icons` - 8 edges

## Surprising Connections (you probably didn't know these)
- `Direction-Aware Flutter APIs` --semantically_similar_to--> `Arabic/English RTL/LTR Verification Rules`  [INFERRED] [semantically similar]
  AGENTS.md → .agents/skills/figma-to-flutter/SKILL.md
- `Flutter Widget Preview Skill` --references--> `material_ui (^1.1.0)`  [INFERRED]
  .agents/skills/flutter-add-widget-preview/SKILL.md → pubspec.yaml
- `Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo)` --semantically_similar_to--> `iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `design_with_ai Project README` --conceptually_related_to--> `design_with_ai pubspec.yaml`  [INFERRED]
  README.md → pubspec.yaml
- `_DelayedControllableSignUpRepo` --implements--> `AuthRepo`  [EXTRACTED]
  test/features/authentication/sign_up_view_test.dart → lib/features/authentication/data/repos/auth_repo.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]

## Communities (93 total, 9 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.08
Nodes (29): Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), ScreenUtilInit 375x812 Figma Base Frame, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern, Feature-First MVVM Architecture, Arabic Digit Normalization (٠-٩ to Latin), Forms and Validation Reference (+21 more)

### Community 1 - "sign_up_form.dart"
Cohesion: 0.11
Nodes (21): SignUpCubit, SignUpState, _autovalidateMode, build, _confirmPasswordController, _confirmPasswordFieldKey, _confirmPasswordFocusNode, createState (+13 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (115): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+107 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.04
Nodes (47): accentPink, appColors, bannerPink, buyGradientEnd, buyGradientStart, cardBorder, carouselNavSurface, cartGradientEnd (+39 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.05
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
Cohesion: 0.13
Nodes (3): main, main, main

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 16 - "app_router.dart"
Cohesion: 0.05
Nodes (13): AppRouter, createRouter, duration, build, entityId, _handleBack, PlaceholderDetailsView, showBackButton (+5 more)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

### Community 18 - "flutter_native_splash"
Cohesion: 0.14
Nodes (13): color, color_dark, image, image_dark, flutter_native_splash, android_12, android_gravity, color (+5 more)

### Community 19 - "onboarding_bottom_bar.dart"
Cohesion: 0.14
Nodes (11): alignment, build, color, currentIndex, label, onGetStarted, onNext, onPressed (+3 more)

### Community 20 - "package:flutter_screenutil/flutter_screenutil.dart"
Cohesion: 0.12
Nodes (13): build, ForgotPasswordNotice, build, ForgotPasswordSuccessBanner, message, build, SignUpTermsNotice, build (+5 more)

### Community 21 - "VoidCallback?"
Cohesion: 0.18
Nodes (8): AppAuthHeader, build, title, actionText, AuthFooterLink, build, onActionPressed, promptText

### Community 22 - "auth_password_field.dart"
Cohesion: 0.11
Nodes (16): AuthPasswordField, autofillHints, build, controller, enabled, fieldKey, focusNode, hidePasswordTooltip (+8 more)

### Community 23 - "onboarding_item_model.dart"
Cohesion: 0.22
Nodes (8): cacheHeight, cacheWidth, imageHeight, imagePath, imageWidth, OnboardingItemModel, OnboardingSlideType, type

### Community 24 - "onboarding_repo_fake.dart"
Cohesion: 0.25
Nodes (5): getOnboardingItems, OnboardingRepoFake, getOnboardingItems, OnboardingRepo, _EmptyOnboardingRepo

### Community 25 - "StatelessWidget"
Cohesion: 0.12
Nodes (15): HomeCubit, HomeView, HomeCarouselNextButton, actionLabel, build, HomeFeedbackView, HomeLoadingView, icon (+7 more)

### Community 26 - "login_state.dart"
Cohesion: 0.17
Nodes (10): copyWith, errorCode, hashCode, isLoading, LoginState, LoginStatus, obscurePassword, operator (+2 more)

### Community 27 - "login_form.dart"
Cohesion: 0.10
Nodes (19): LoginCubit, authRepo, build, LoginView, _autovalidateMode, build, createState, dispose (+11 more)

### Community 28 - "app_text_field.dart"
Cohesion: 0.09
Nodes (19): autocorrect, autofillHints, build, controller, enabled, enableSuggestions, fieldKey, focusNode (+11 more)

### Community 29 - "app_page_indicator.dart"
Cohesion: 0.13
Nodes (11): _buildUser, existingTestIdentifier, failingTestIdentifier, login, requestPasswordReset, shouldFail, signUp, simulatedDelay (+3 more)

### Community 30 - "login_cubit_test.dart"
Cohesion: 0.07
Nodes (21): callCount, lastRequest, login, main, pendingCompleter, requestPasswordReset, signUp, callCount (+13 more)

### Community 31 - "onboarding_golden_test.dart"
Cohesion: 0.07
Nodes (19): build, onGetStarted, WelcomeView, loadFamily, _loadFonts, main, loadFamily, _loadFonts (+11 more)

### Community 32 - "login_view_test.dart"
Cohesion: 0.09
Nodes (19): AppTextField, callCount, completer, login, main, requestPasswordReset, signUp, callCount (+11 more)

### Community 33 - "social_auth_button.dart"
Cohesion: 0.20
Nodes (6): build, icon, onPressed, semanticLabel, size, SocialAuthButton

### Community 34 - "app_primary_button.dart"
Cohesion: 0.18
Nodes (9): AppPrimaryButton, borderRadius, build, height, isEnabled, isLoading, label, onPressed (+1 more)

### Community 35 - "forgot_password_form.dart"
Cohesion: 0.10
Nodes (15): ForgotPasswordCubit, ForgotPasswordState, ForgotPasswordView, _autovalidateMode, build, createState, dispose, _emailController (+7 more)

### Community 36 - "auth_identifier_field.dart"
Cohesion: 0.11
Nodes (13): AuthIdentifierField, autofillHints, build, controller, enabled, fieldKey, focusNode, hintText (+5 more)

### Community 37 - "../../../../generated/l10n.dart"
Cohesion: 0.11
Nodes (14): AuthSocialSection, build, _noop, onApplePressed, onFacebookPressed, onGooglePressed, build, chevronRightAsset (+6 more)

### Community 38 - "sign_up_cubit.dart"
Cohesion: 0.09
Nodes (12): _authRepo, clearFeedback, submit, _authRepo, clearError, login, togglePasswordVisibility, _authRepo (+4 more)

### Community 39 - "login_view.dart"
Cohesion: 0.29
Nodes (3): authRepo, build, SignUpView

### Community 40 - "auth_validators.dart"
Cohesion: 0.20
Nodes (8): AuthValidators, _emailRegex, _minPasswordLengthRegex, _nonEmptyRegex, validateConfirmPassword, validateEmail, validatePassword, validateUsernameOrEmail

### Community 41 - "login_view_body.dart"
Cohesion: 0.13
Nodes (6): build, ForgotPasswordViewBody, _maxContentWidth, LoginViewBody, _maxContentWidth, _maxContentWidth

### Community 42 - "dependencies"
Cohesion: 0.06
Nodes (32): dependencies, cupertino_icons, flutter, flutter_bloc, flutter_localizations, flutter_screenutil, flutter_svg, go_router (+24 more)

### Community 43 - "home_view_body.dart"
Cohesion: 0.06
Nodes (18): _calendarIconAsset, _clockIconAsset, createState, data, dispose, HomeDetailsCallback, initState, _maxContentWidth (+10 more)

### Community 44 - "auth_user_model.dart"
Cohesion: 0.29
Nodes (6): AuthUserModel, email, hashCode, id, operator, username

### Community 45 - "AuthRepo"
Cohesion: 0.25
Nodes (8): AuthRepo, AuthRepoFake, _ControlledForgotPasswordAuthRepo, _DelayedControllableForgotPasswordRepo, _ControlledAuthRepo, _DelayedControllableAuthRepo, _ControlledSignUpAuthRepo, _DelayedControllableSignUpRepo

### Community 46 - "../theme/app_text_styles.dart"
Cohesion: 0.40
Nodes (3): AuthErrorBanner, build, message

### Community 47 - "onboarding_slide_item.dart"
Cohesion: 0.25
Nodes (5): build, items, OnboardingView, onGetStarted, onSkip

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
Cohesion: 0.10
Nodes (8): main, main, loadFamily, _loadFonts, main, _precacheHomeImages, providers, main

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
Cohesion: 0.33
Nodes (4): email, ForgotPasswordRequestModel, hashCode, operator

### Community 58 - "login_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, LoginRequestModel, operator, password

### Community 59 - "sign_up_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, operator, password, SignUpRequestModel

### Community 62 - "home_repo_fake.dart"
Cohesion: 0.11
Nodes (14): avatarAsset, categorySampleAsset, dealProductAsset, delay, fetchHomeData, flatHeelsGlitterAsset, flatHeelsShoesAsset, heroBannerAsset (+6 more)

### Community 63 - "app_bottom_nav_bar.dart"
Cohesion: 0.11
Nodes (18): AppBottomNavBar, build, cartIconAsset, cartLabel, currentIndex, homeIconAsset, homeLabel, iconAsset (+10 more)

### Community 64 - "VoidCallback?"
Cohesion: 0.15
Nodes (8): build, currentIndex, OnboardingTopBar, onSkip, totalCount, build, onGetStarted, WelcomeViewBody

### Community 65 - "analysis_options.yaml"
Cohesion: 0.33
Nodes (5): analyzer, exclude, include, linter, rules

### Community 66 - "welcome_bottom_overlay.dart"
Cohesion: 0.33
Nodes (4): build, _maxContentWidth, onGetStarted, WelcomeBottomOverlay

### Community 67 - "main.dart"
Cohesion: 0.12
Nodes (12): build, createState, dispose, initState, locale, main, _ownsRouter, router (+4 more)

### Community 68 - "app_product_card.dart"
Cohesion: 0.12
Nodes (15): AppProductCard, build, cacheHeight, cacheWidth, description, discountText, imagePath, oldPriceText (+7 more)

### Community 69 - "home_state.dart"
Cohesion: 0.12
Nodes (14): copyWith, currentBannerIndex, data, filteredDealProducts, filteredTrendingProducts, hasActiveSearch, hashCode, hasSearchResults (+6 more)

### Community 70 - "static const String"
Cohesion: 0.18
Nodes (8): badgeAssetPath, build, HomeSpecialOffersCard, imagePath, onTap, assetPath, build, WelcomeBackgroundImage

### Community 71 - "app_search_bar.dart"
Cohesion: 0.12
Nodes (14): AppSearchBar, build, clearTooltip, controller, focusNode, hintText, micIconAsset, onChanged (+6 more)

### Community 72 - "home_product_model.dart"
Cohesion: 0.12
Nodes (15): cacheHeight, cacheWidth, currentPrice, discountPercent, HomeProductKey, HomeProductModel, id, imagePath (+7 more)

### Community 74 - "home_hero_carousel.dart"
Cohesion: 0.13
Nodes (13): banner, banners, build, createState, currentIndex, dispose, _HeroPromoBannerSlide, HomeHeroCarousel (+5 more)

### Community 75 - "home_data_model.dart"
Cohesion: 0.12
Nodes (12): avatarAssetPath, categories, dealProducts, flatHeelsGlitterAssetPath, flatHeelsShoesAssetPath, HomeDataModel, isEmpty, promoBanners (+4 more)

### Community 76 - "home_products_carousel.dart"
Cohesion: 0.14
Nodes (10): AppProductCardVariant, build, createState, dispose, initState, onProductTap, products, _scrollController (+2 more)

### Community 77 - "app_page_indicator.dart"
Cohesion: 0.15
Nodes (11): activeColor, activeHeight, activeWidth, AppPageIndicator, build, count, currentIndex, duration (+3 more)

### Community 78 - "home_flat_heels_banner.dart"
Cohesion: 0.17
Nodes (9): build, glitterAssetPath, HomeFlatHeelsBanner, onVisitNowPressed, shoesAssetPath, build, HomeNewArrivalsCard, imagePath (+1 more)

### Community 79 - "app_promo_action_button.dart"
Cohesion: 0.17
Nodes (10): AppPromoActionButton, AppPromoActionVariant, arrowForwardAsset, borderRadius, build, label, onPressed, padding (+2 more)

### Community 80 - "home_view.dart"
Cohesion: 0.18
Nodes (7): build, homeRepo, onCategoryPressed, onFilterPressed, onSortPressed, onVoiceSearchPressed, _openPlaceholderDetails

### Community 81 - "State"
Cohesion: 0.27
Nodes (8): HomeProductsCarousel, _HomeProductsCarouselState, HomeViewBody, _HomeViewBodyState, OnboardingViewBody, _OnboardingViewBodyState, SplashView, _SplashViewState

### Community 82 - "home_cubit.dart"
Cohesion: 0.22
Nodes (6): clearSearch, _filterProducts, _homeRepo, loadHome, setBannerIndex, updateSearchQuery

### Community 83 - "app_rating_row.dart"
Cohesion: 0.22
Nodes (8): AppRatingRow, build, rating, reviewCount, semanticLabel, starCount, starEmptyAsset, starFilledAsset

### Community 84 - "home_featured_header.dart"
Cohesion: 0.25
Nodes (6): build, filterIconAsset, HomeFeaturedHeader, onFilterPressed, onSortPressed, sortIconAsset

### Community 85 - "home_category_model.dart"
Cohesion: 0.25
Nodes (7): cacheSize, HomeCategoryModel, HomeCategoryType, id, imagePath, type, HomeCategoryLocalization

### Community 86 - "home_app_bar.dart"
Cohesion: 0.25
Nodes (7): avatarAssetPath, build, HomeAppBar, logoMarkAsset, menuIconAsset, onAvatarPressed, onMenuPressed

### Community 87 - "home_promo_section_header.dart"
Cohesion: 0.25
Nodes (7): backgroundColor, build, HomePromoSectionHeader, iconAsset, onViewAllPressed, subtitle, title

### Community 88 - "home_categories_section.dart"
Cohesion: 0.29
Nodes (4): build, categories, HomeCategoriesSection, onCategoryPressed

### Community 89 - "app_action_chip_button.dart"
Cohesion: 0.29
Nodes (5): AppActionChipButton, build, iconAsset, label, onPressed

### Community 90 - "home_localization_ext.dart"
Cohesion: 0.33
Nodes (3): localizedDescription, localizedLabel, localizedTitle

### Community 91 - "home_promo_banner_model.dart"
Cohesion: 0.33
Nodes (5): cacheHeight, cacheWidth, HomePromoBannerModel, id, imagePath

### Community 92 - "HomeRepo"
Cohesion: 0.40
Nodes (3): HomeRepoFake, fetchHomeData, HomeRepo

## Knowledge Gaps
- **796 isolated node(s):** `AppRouter`, `createRouter`, `AppRoutes`, `splash`, `onboarding` (+791 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 998 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AuthRepo` connect `AuthRepo` to `sign_up_cubit.dart`, `login_view.dart`, `forgot_password_view.dart`, `login_form.dart`, `app_page_indicator.dart`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **What connects `AppRouter`, `createRouter`, `AppRoutes` to the rest of the system?**
  _796 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Figma to Flutter Skill` be split into smaller, more focused modules?**
  _Cohesion score 0.07956989247311828 - nodes in this community are weakly interconnected._
- **Why does `OnboardingItemModel` connect `onboarding_item_model.dart` to `package:flutter_screenutil/flutter_screenutil.dart`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `sign_up_form.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.10507246376811594 - nodes in this community are weakly interconnected._
- **Why does `AuthUserModel` connect `auth_user_model.dart` to `login_view_test.dart`, `login_state.dart`, `sign_up_state.dart`, `login_cubit_test.dart`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.017094017094017096 - nodes in this community are weakly interconnected._