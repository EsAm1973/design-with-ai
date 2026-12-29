# Graph Report - design-with-ai  (2026-12-29)

## Corpus Check
- 97 files · ~130,508 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 915 nodes · 1303 edges · 62 communities (54 shown, 8 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4b62de7e`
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
- Runner-Bridging-Header.h
- iOS Launch Screen Assets README
- app_router.dart
- Routing with go_router
- main.dart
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
- auth_social_section.dart
- login_cubit.dart
- login_view.dart
- auth_validators.dart
- login_view_body.dart
- package:flutter_test/flutter_test.dart
- sign_up_cubit.dart
- auth_user_model.dart
- AuthRepo
- package:material_ui/material_ui.dart
- onboarding_slide_item.dart
- forgot_password_view.dart
- splash_view.dart
- sign_up_state.dart
- forgot_password_state.dart
- forgot_password_view_test.dart
- State
- app_themes.dart
- package:flutter_bloc/flutter_bloc.dart
- auth_failure.dart
- int get
- login_request_model.dart
- sign_up_request_model.dart
- AppThemeExtensionContext
- AppThemeExtension

## God Nodes (most connected - your core abstractions)
1. `AuthRepo` - 14 edges
2. `SignUpCubit` - 12 edges
3. `LoginCubit` - 11 edges
4. `Figma to Flutter Skill` - 10 edges
5. `ForgotPasswordCubit` - 9 edges
6. `Routing with go_router` - 8 edges
7. `AuthUserModel` - 7 edges
8. `Project UI Rules (AGENTS.md)` - 7 edges
9. `Project foundation` - 6 edges
10. `AppDelegate` - 5 edges

## Surprising Connections (you probably didn't know these)
- `Direction-Aware Flutter APIs` --semantically_similar_to--> `Arabic/English RTL/LTR Verification Rules`  [INFERRED] [semantically similar]
  AGENTS.md → .agents/skills/figma-to-flutter/SKILL.md
- `Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo)` --semantically_similar_to--> `iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `design_with_ai Project README` --conceptually_related_to--> `design_with_ai pubspec.yaml`  [INFERRED]
  README.md → pubspec.yaml
- `_ControlledForgotPasswordAuthRepo` --implements--> `AuthRepo`  [EXTRACTED]
  test/features/authentication/forgot_password_cubit_test.dart → lib/features/authentication/data/repos/auth_repo.dart
- `_DelayedControllableForgotPasswordRepo` --implements--> `AuthRepo`  [EXTRACTED]
  test/features/authentication/forgot_password_view_test.dart → lib/features/authentication/data/repos/auth_repo.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Figma-to-Flutter Widget Reuse Discovery Chain** — agents_skills_figma_to_flutter_skill_reuse_plan, docs_ui_registry_registry, agents_rules_graphify_knowledge_graph, agents_project_ui_rules [EXTRACTED 1.00]
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]

## Communities (62 total, 8 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.08
Nodes (33): Direction-Aware Flutter APIs, Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), Graphify Knowledge Graph (graphify-out/), Graphify Project Rule, ScreenUtilInit 375x812 Figma Base Frame, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern (+25 more)

### Community 1 - "sign_up_form.dart"
Cohesion: 0.11
Nodes (21): FormFieldState, SignUpCubit, SignUpState, _autovalidateMode, build, _confirmPasswordController, _confirmPasswordFieldKey, _confirmPasswordFocusNode (+13 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (99): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+91 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.05
Nodes (38): AppThemeExtension get, accentPink, appColors, bannerPink, buyGradientEnd, buyGradientStart, cardBorder, cartGradientEnd (+30 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.04
Nodes (43): AppRoutes, forgotPassword, login, main, onboarding, signUp, splash, AppTextStyles (+35 more)

### Community 5 - ".application"
Cohesion: 0.12
Nodes (13): Any, Bool, Flutter, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, FlutterSceneDelegate, AppDelegate (+5 more)

### Community 6 - "onboarding_view_body.dart"
Cohesion: 0.09
Nodes (22): _animateToPage, build, createState, _currentIndex, dispose, _handleGetStarted, _handleNext, _handlePrevious (+14 more)

### Community 7 - "Project foundation"
Cohesion: 0.29
Nodes (6): Phase 1: Collect (no edits), Phase 2: Native identity, Phase 3: Fonts, Phase 4: Theme, in `lib/core/theme/`, Phase 5: Verify and finish, Project foundation

### Community 8 - "app_router_test.dart"
Cohesion: 0.13
Nodes (17): package:design_with_ai/core/routing/page_transitions.dart, package:design_with_ai/core/routing/placeholder_details_view.dart, package:design_with_ai/core/theme/app_colors.dart, package:design_with_ai/core/theme/app_text_styles.dart, package:design_with_ai/core/theme/app_theme_extension.dart, package:design_with_ai/core/widgets/app_page_indicator.dart, package:design_with_ai/features/onboarding/data/repos/onboarding_repo_fake.dart, package:design_with_ai/features/onboarding/presentation/views/onboarding_view.dart (+9 more)

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 16 - "app_router.dart"
Cohesion: 0.07
Nodes (26): app_routes.dart, ../../features/authentication/data/repos/auth_repo.dart, ../../features/authentication/data/repos/auth_repo_fake.dart, ../../features/authentication/presentation/views/forgot_password_view.dart, ../../features/authentication/presentation/views/login_view.dart, ../../features/authentication/presentation/views/sign_up_view.dart, ../../features/onboarding/data/repos/onboarding_repo.dart, ../../features/onboarding/data/repos/onboarding_repo_fake.dart (+18 more)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

### Community 18 - "main.dart"
Cohesion: 0.12
Nodes (17): core/routing/app_router.dart, core/theme/app_themes.dart, GoRouter?, build, createState, dispose, initState, locale (+9 more)

### Community 19 - "onboarding_bottom_bar.dart"
Cohesion: 0.13
Nodes (14): AlignmentGeometry, ../../../../core/widgets/app_page_indicator.dart, EdgeInsetsGeometry, alignment, build, color, currentIndex, label (+6 more)

### Community 20 - "package:flutter_screenutil/flutter_screenutil.dart"
Cohesion: 0.13
Nodes (18): ../../../../core/theme/app_text_styles.dart, ../../../../core/theme/app_theme_extension.dart, generated/l10n.dart, build, ForgotPasswordNotice, build, ForgotPasswordSuccessBanner, message (+10 more)

### Community 21 - "VoidCallback?"
Cohesion: 0.29
Nodes (6): actionText, AuthFooterLink, build, onActionPressed, promptText, VoidCallback?

### Community 22 - "auth_password_field.dart"
Cohesion: 0.11
Nodes (18): FocusNode, autofillHints, build, controller, enabled, fieldKey, focusNode, hidePasswordTooltip (+10 more)

### Community 23 - "onboarding_item_model.dart"
Cohesion: 0.22
Nodes (8): cacheHeight, cacheWidth, imageHeight, imagePath, imageWidth, OnboardingItemModel, OnboardingSlideType, type

### Community 24 - "onboarding_repo_fake.dart"
Cohesion: 0.25
Nodes (7): getOnboardingItems, OnboardingRepoFake, getOnboardingItems, OnboardingRepo, ../models/onboarding_item_model.dart, onboarding_repo.dart, _EmptyOnboardingRepo

### Community 25 - "StatelessWidget"
Cohesion: 0.33
Nodes (6): AppTextField, AuthIdentifierField, AuthPasswordField, OnboardingBottomBar, _OnboardingNavActionButton, StatelessWidget

### Community 26 - "login_state.dart"
Cohesion: 0.18
Nodes (10): ../../../data/models/auth_user_model.dart, copyWith, errorCode, hashCode, isLoading, LoginStatus, obscurePassword, operator (+2 more)

### Community 27 - "login_form.dart"
Cohesion: 0.10
Nodes (21): ../../../../core/widgets/auth_error_banner.dart, ../../../../core/widgets/auth_password_field.dart, FormState, LoginCubit, LoginState, LoginView, _autovalidateMode, build (+13 more)

### Community 28 - "app_text_field.dart"
Cohesion: 0.09
Nodes (21): autocorrect, autofillHints, build, controller, enabled, enableSuggestions, fieldKey, focusNode (+13 more)

### Community 29 - "app_page_indicator.dart"
Cohesion: 0.07
Nodes (29): auth_repo.dart, Duration, activeColor, activeHeight, activeWidth, AppPageIndicator, build, count (+21 more)

### Community 30 - "login_cubit_test.dart"
Cohesion: 0.07
Nodes (33): package:design_with_ai/core/errors/auth_failure.dart, package:design_with_ai/features/authentication/data/models/auth_user_model.dart, package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart, package:design_with_ai/features/authentication/data/models/login_request_model.dart, package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart, package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart, package:design_with_ai/features/authentication/presentation/manager/forgot_password_cubit/forgot_password_cubit.dart, package:design_with_ai/features/authentication/presentation/manager/forgot_password_cubit/forgot_password_state.dart (+25 more)

### Community 31 - "onboarding_golden_test.dart"
Cohesion: 0.12
Nodes (19): dart:io, package:design_with_ai/core/routing/app_router.dart, package:design_with_ai/core/routing/app_routes.dart, package:design_with_ai/features/authentication/presentation/views/forgot_password_view.dart, package:design_with_ai/features/authentication/presentation/views/login_view.dart, package:design_with_ai/features/authentication/presentation/views/sign_up_view.dart, package:flutter/services.dart, loadFamily (+11 more)

### Community 32 - "login_view_test.dart"
Cohesion: 0.13
Nodes (17): package:design_with_ai/core/widgets/app_primary_button.dart, package:design_with_ai/core/widgets/app_text_field.dart, package:design_with_ai/core/widgets/auth_error_banner.dart, package:design_with_ai/core/widgets/social_auth_button.dart, package:design_with_ai/features/authentication/data/repos/auth_repo.dart, callCount, completer, login (+9 more)

### Community 33 - "social_auth_button.dart"
Cohesion: 0.20
Nodes (9): dart:math, double?, build, icon, onPressed, semanticLabel, size, SocialAuthButton (+1 more)

### Community 34 - "app_primary_button.dart"
Cohesion: 0.18
Nodes (10): AppPrimaryButton, borderRadius, build, height, isEnabled, isLoading, label, onPressed (+2 more)

### Community 35 - "forgot_password_form.dart"
Cohesion: 0.10
Nodes (23): AutovalidateMode, ../../../../core/utils/validators/auth_validators.dart, ../../../../core/widgets/app_primary_button.dart, ../../../../core/widgets/auth_identifier_field.dart, Cubit, forgot_password_notice.dart, forgot_password_success_banner.dart, ForgotPasswordCubit (+15 more)

### Community 36 - "auth_identifier_field.dart"
Cohesion: 0.11
Nodes (17): app_text_field.dart, FormFieldValidator, GlobalKey, Iterable, autofillHints, build, controller, enabled (+9 more)

### Community 37 - "auth_social_section.dart"
Cohesion: 0.22
Nodes (8): AuthSocialSection, build, _noop, onApplePressed, onFacebookPressed, onGooglePressed, package:flutter_svg/flutter_svg.dart, social_auth_button.dart

### Community 38 - "login_cubit.dart"
Cohesion: 0.25
Nodes (7): ../../../../core/errors/auth_failure.dart, ../../../data/models/login_request_model.dart, _authRepo, clearError, login, togglePasswordVisibility, login_state.dart

### Community 39 - "login_view.dart"
Cohesion: 0.18
Nodes (10): ../../data/repos/auth_repo.dart, ../../data/repos/auth_repo_fake.dart, authRepo, build, authRepo, build, SignUpView, ../manager/sign_up_cubit/sign_up_cubit.dart (+2 more)

### Community 40 - "auth_validators.dart"
Cohesion: 0.20
Nodes (9): AuthValidators, _emailRegex, _minPasswordLengthRegex, _nonEmptyRegex, validateConfirmPassword, validateEmail, validatePassword, validateUsernameOrEmail (+1 more)

### Community 41 - "login_view_body.dart"
Cohesion: 0.14
Nodes (15): ../../../../core/widgets/app_auth_header.dart, ../../../../core/widgets/auth_footer_link.dart, ../../../../core/widgets/auth_social_section.dart, forgot_password_form.dart, build, ForgotPasswordViewBody, _maxContentWidth, _maxContentWidth (+7 more)

### Community 42 - "package:flutter_test/flutter_test.dart"
Cohesion: 0.33
Nodes (5): package:design_with_ai/core/utils/validators/auth_validators.dart, package:design_with_ai/generated/l10n.dart, package:flutter_test/flutter_test.dart, package:flutter/widgets.dart, main

### Community 43 - "sign_up_cubit.dart"
Cohesion: 0.25
Nodes (7): ../../../data/models/sign_up_request_model.dart, _authRepo, clearError, signUp, toggleConfirmPasswordVisibility, togglePasswordVisibility, sign_up_state.dart

### Community 44 - "auth_user_model.dart"
Cohesion: 0.29
Nodes (6): AuthUserModel, email, hashCode, id, operator, username

### Community 45 - "AuthRepo"
Cohesion: 0.25
Nodes (8): AuthRepo, AuthRepoFake, _ControlledForgotPasswordAuthRepo, _DelayedControllableForgotPasswordRepo, _ControlledAuthRepo, _DelayedControllableAuthRepo, _ControlledSignUpAuthRepo, _DelayedControllableSignUpRepo

### Community 46 - "package:material_ui/material_ui.dart"
Cohesion: 0.22
Nodes (8): AppAuthHeader, build, title, AuthErrorBanner, build, message, package:material_ui/material_ui.dart, ../theme/app_text_styles.dart

### Community 47 - "onboarding_slide_item.dart"
Cohesion: 0.14
Nodes (12): ../../data/models/onboarding_item_model.dart, build, items, OnboardingView, onGetStarted, onSkip, build, item (+4 more)

### Community 48 - "forgot_password_view.dart"
Cohesion: 0.15
Nodes (12): ../../../../core/routing/app_routes.dart, authRepo, build, _handleBack, build, build, ../manager/forgot_password_cubit/forgot_password_cubit.dart, AppRoutes.forgotPassword (+4 more)

### Community 49 - "splash_view.dart"
Cohesion: 0.15
Nodes (12): dart:async, build, createState, dispose, _handleSplashFinished, initState, _navigationTimer, onFinished (+4 more)

### Community 50 - "sign_up_state.dart"
Cohesion: 0.18
Nodes (10): copyWith, errorCode, hashCode, isLoading, obscureConfirmPassword, obscurePassword, operator, SignUpStatus (+2 more)

### Community 51 - "forgot_password_state.dart"
Cohesion: 0.20
Nodes (9): bool get, copyWith, errorCode, ForgotPasswordStatus, hashCode, isLoading, isSuccess, operator (+1 more)

### Community 52 - "forgot_password_view_test.dart"
Cohesion: 0.20
Nodes (9): Completer, package:design_with_ai/core/widgets/app_auth_header.dart, package:design_with_ai/features/authentication/presentation/widgets/forgot_password_success_banner.dart, callCount, completer, login, main, requestPasswordReset (+1 more)

### Community 53 - "State"
Cohesion: 0.27
Nodes (10): LoginForm, _LoginFormState, SignUpForm, _SignUpFormState, OnboardingViewBody, _OnboardingViewBodyState, SplashView, _SplashViewState (+2 more)

### Community 54 - "app_themes.dart"
Cohesion: 0.22
Nodes (8): app_colors.dart, app_text_styles.dart, app_theme_extension.dart, Color, AppThemes, _buildTheme, darkTheme, lightTheme

### Community 55 - "package:flutter_bloc/flutter_bloc.dart"
Cohesion: 0.29
Nodes (6): ../../../data/models/forgot_password_request_model.dart, forgot_password_state.dart, _authRepo, clearFeedback, submit, package:flutter_bloc/flutter_bloc.dart

### Community 56 - "auth_failure.dart"
Cohesion: 0.29
Nodes (6): Exception, AuthErrorCode, AuthFailure, code, hashCode, operator

### Community 57 - "int get"
Cohesion: 0.33
Nodes (5): int get, email, ForgotPasswordRequestModel, hashCode, operator

### Community 58 - "login_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, LoginRequestModel, operator, password

### Community 59 - "sign_up_request_model.dart"
Cohesion: 0.33
Nodes (5): hashCode, identifier, operator, password, SignUpRequestModel

## Knowledge Gaps
- **531 isolated node(s):** `Testing`, `code`, `operator`, `hashCode`, `AppRouter` (+526 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 636 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AuthUserModel` connect `auth_user_model.dart` to `login_view_test.dart`, `login_state.dart`, `sign_up_state.dart`, `login_cubit_test.dart`?**
  _High betweenness centrality (0.034) - this node is a cross-community bridge._
- **Why does `AuthRepo` connect `AuthRepo` to `login_cubit.dart`, `login_view.dart`, `sign_up_cubit.dart`, `forgot_password_view.dart`, `package:flutter_bloc/flutter_bloc.dart`, `app_page_indicator.dart`?**
  _High betweenness centrality (0.027) - this node is a cross-community bridge._
- **Why does `OnboardingItemModel` connect `onboarding_item_model.dart` to `onboarding_slide_item.dart`?**
  _High betweenness centrality (0.016) - this node is a cross-community bridge._
- **What connects `Testing`, `code`, `operator` to the rest of the system?**
  _531 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Figma to Flutter Skill` be split into smaller, more focused modules?**
  _Cohesion score 0.07575757575757576 - nodes in this community are weakly interconnected._
- **Should `sign_up_form.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.10822510822510822 - nodes in this community are weakly interconnected._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02 - nodes in this community are weakly interconnected._