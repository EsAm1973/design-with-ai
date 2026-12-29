# Graph Report - design-with-ai  (2026-12-29)

## Corpus Check
- 86 files · ~126,250 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 811 nodes · 1103 edges · 47 communities (41 shown, 6 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a114972b`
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
- login_view_body.dart
- Routing with go_router
- main.dart
- onboarding_bottom_bar.dart
- package:material_ui/material_ui.dart
- VoidCallback?
- auth_password_field.dart
- onboarding_item_model.dart
- onboarding_repo_fake.dart
- StatelessWidget
- sign_up_state.dart
- login_form.dart
- app_text_field.dart
- app_page_indicator.dart
- login_cubit_test.dart
- onboarding_golden_test.dart
- login_view_test.dart
- social_auth_button.dart
- app_primary_button.dart
- package:flutter_screenutil/flutter_screenutil.dart
- auth_identifier_field.dart
- auth_social_section.dart
- login_cubit.dart
- login_view.dart
- auth_validators.dart
- placeholder_details_view.dart
- package:flutter_test/flutter_test.dart
- sign_up_cubit.dart
- auth_user_model.dart
- AuthRepo
- ../theme/app_text_styles.dart

## God Nodes (most connected - your core abstractions)
1. `SignUpCubit` - 12 edges
2. `LoginCubit` - 11 edges
3. `AuthRepo` - 10 edges
4. `Figma to Flutter Skill` - 10 edges
5. `Routing with go_router` - 8 edges
6. `AuthUserModel` - 7 edges
7. `Project UI Rules (AGENTS.md)` - 7 edges
8. `Project foundation` - 6 edges
9. `AppDelegate` - 5 edges
10. `design_with_ai pubspec.yaml` - 5 edges

## Surprising Connections (you probably didn't know these)
- `Direction-Aware Flutter APIs` --semantically_similar_to--> `Arabic/English RTL/LTR Verification Rules`  [INFERRED] [semantically similar]
  AGENTS.md → .agents/skills/figma-to-flutter/SKILL.md
- `Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo)` --semantically_similar_to--> `iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `design_with_ai Project README` --conceptually_related_to--> `design_with_ai pubspec.yaml`  [INFERRED]
  README.md → pubspec.yaml
- `_ControlledAuthRepo` --implements--> `AuthRepo`  [EXTRACTED]
  test/features/authentication/login_cubit_test.dart → lib/features/authentication/data/repos/auth_repo.dart
- `_DelayedControllableAuthRepo` --implements--> `AuthRepo`  [EXTRACTED]
  test/features/authentication/login_view_test.dart → lib/features/authentication/data/repos/auth_repo.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Figma-to-Flutter Widget Reuse Discovery Chain** — agents_skills_figma_to_flutter_skill_reuse_plan, docs_ui_registry_registry, agents_rules_graphify_knowledge_graph, agents_project_ui_rules [EXTRACTED 1.00]
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]

## Communities (47 total, 6 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.08
Nodes (33): Direction-Aware Flutter APIs, Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), Graphify Knowledge Graph (graphify-out/), Graphify Project Rule, ScreenUtilInit 375x812 Figma Base Frame, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern (+25 more)

### Community 1 - "sign_up_form.dart"
Cohesion: 0.10
Nodes (24): FormFieldState, FormState, SignUpCubit, SignUpState, _autovalidateMode, build, _confirmPasswordController, _confirmPasswordFieldKey (+16 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (93): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+85 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.04
Nodes (47): app_colors.dart, app_text_styles.dart, app_theme_extension.dart, AppThemeExtension get, BuildContext, Color, accentPink, appColors (+39 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.06
Nodes (35): AppTextStyles, bold16, bold20, bold22, bold36, brandLogo18, brandLogo40, extraBold24 (+27 more)

### Community 5 - ".application"
Cohesion: 0.12
Nodes (13): Any, Bool, Flutter, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, FlutterSceneDelegate, AppDelegate (+5 more)

### Community 6 - "onboarding_view_body.dart"
Cohesion: 0.06
Nodes (30): ../../data/models/onboarding_item_model.dart, build, items, OnboardingView, onGetStarted, onSkip, _animateToPage, build (+22 more)

### Community 7 - "Project foundation"
Cohesion: 0.29
Nodes (6): Phase 1: Collect (no edits), Phase 2: Native identity, Phase 3: Fonts, Phase 4: Theme, in `lib/core/theme/`, Phase 5: Verify and finish, Project foundation

### Community 8 - "app_router_test.dart"
Cohesion: 0.12
Nodes (18): package:design_with_ai/core/routing/page_transitions.dart, package:design_with_ai/core/routing/placeholder_details_view.dart, package:design_with_ai/core/theme/app_colors.dart, package:design_with_ai/core/theme/app_text_styles.dart, package:design_with_ai/core/theme/app_theme_extension.dart, package:design_with_ai/core/widgets/app_page_indicator.dart, package:design_with_ai/features/authentication/presentation/views/login_view.dart, package:design_with_ai/features/onboarding/data/repos/onboarding_repo_fake.dart (+10 more)

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 16 - "login_view_body.dart"
Cohesion: 0.06
Nodes (34): ../../../../core/routing/app_routes.dart, ../../../../core/widgets/app_auth_header.dart, ../../../../core/widgets/auth_footer_link.dart, ../../../../core/widgets/auth_social_section.dart, ../../features/authentication/data/repos/auth_repo.dart, ../../features/authentication/data/repos/auth_repo_fake.dart, ../../features/authentication/presentation/views/login_view.dart, ../../features/authentication/presentation/views/sign_up_view.dart (+26 more)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

### Community 18 - "main.dart"
Cohesion: 0.06
Nodes (35): core/routing/app_router.dart, core/theme/app_themes.dart, dart:async, GoRouter?, OnboardingViewBody, _OnboardingViewBodyState, build, createState (+27 more)

### Community 19 - "onboarding_bottom_bar.dart"
Cohesion: 0.13
Nodes (14): AlignmentGeometry, ../../../../core/widgets/app_page_indicator.dart, EdgeInsetsGeometry, alignment, build, color, currentIndex, label (+6 more)

### Community 20 - "package:material_ui/material_ui.dart"
Cohesion: 0.13
Nodes (17): ../../../../core/theme/app_text_styles.dart, ../../../../core/theme/app_theme_extension.dart, generated/l10n.dart, build, SignUpTermsNotice, build, item, OnboardingSlideItem (+9 more)

### Community 21 - "VoidCallback?"
Cohesion: 0.29
Nodes (6): actionText, AuthFooterLink, build, onActionPressed, promptText, VoidCallback?

### Community 22 - "auth_password_field.dart"
Cohesion: 0.11
Nodes (18): app_text_field.dart, FocusNode, Iterable, autofillHints, build, controller, enabled, fieldKey (+10 more)

### Community 23 - "onboarding_item_model.dart"
Cohesion: 0.22
Nodes (8): cacheHeight, cacheWidth, imageHeight, imagePath, imageWidth, OnboardingItemModel, OnboardingSlideType, type

### Community 24 - "onboarding_repo_fake.dart"
Cohesion: 0.25
Nodes (7): getOnboardingItems, OnboardingRepoFake, getOnboardingItems, OnboardingRepo, ../models/onboarding_item_model.dart, onboarding_repo.dart, _EmptyOnboardingRepo

### Community 25 - "StatelessWidget"
Cohesion: 0.29
Nodes (7): AppPrimaryButton, AppTextField, AuthIdentifierField, AuthPasswordField, OnboardingBottomBar, _OnboardingNavActionButton, StatelessWidget

### Community 26 - "sign_up_state.dart"
Cohesion: 0.05
Nodes (38): bool get, ../../../data/models/auth_user_model.dart, Exception, int get, AuthErrorCode, AuthFailure, code, hashCode (+30 more)

### Community 27 - "login_form.dart"
Cohesion: 0.09
Nodes (26): AutovalidateMode, ../../../../core/utils/validators/auth_validators.dart, ../../../../core/widgets/app_primary_button.dart, ../../../../core/widgets/auth_error_banner.dart, ../../../../core/widgets/auth_identifier_field.dart, ../../../../core/widgets/auth_password_field.dart, Cubit, LoginCubit (+18 more)

### Community 28 - "app_text_field.dart"
Cohesion: 0.09
Nodes (21): autocorrect, autofillHints, build, controller, enabled, enableSuggestions, fieldKey, focusNode (+13 more)

### Community 29 - "app_page_indicator.dart"
Cohesion: 0.06
Nodes (34): auth_repo.dart, Duration, AppRoutes, forgotPassword, login, main, onboarding, signUp (+26 more)

### Community 30 - "login_cubit_test.dart"
Cohesion: 0.10
Nodes (21): Completer, package:design_with_ai/core/errors/auth_failure.dart, package:design_with_ai/features/authentication/data/models/auth_user_model.dart, package:design_with_ai/features/authentication/data/models/login_request_model.dart, package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart, package:design_with_ai/features/authentication/presentation/manager/login_cubit/login_cubit.dart, package:design_with_ai/features/authentication/presentation/manager/login_cubit/login_state.dart, package:design_with_ai/features/authentication/presentation/manager/sign_up_cubit/sign_up_cubit.dart (+13 more)

### Community 31 - "onboarding_golden_test.dart"
Cohesion: 0.16
Nodes (14): dart:io, package:design_with_ai/core/routing/app_router.dart, package:design_with_ai/core/routing/app_routes.dart, package:design_with_ai/features/authentication/presentation/views/sign_up_view.dart, package:flutter/services.dart, loadFamily, _loadFonts, main (+6 more)

### Community 32 - "login_view_test.dart"
Cohesion: 0.14
Nodes (16): package:design_with_ai/core/widgets/app_primary_button.dart, package:design_with_ai/core/widgets/app_text_field.dart, package:design_with_ai/core/widgets/auth_error_banner.dart, package:design_with_ai/core/widgets/social_auth_button.dart, package:design_with_ai/features/authentication/data/repos/auth_repo.dart, package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart, callCount, completer (+8 more)

### Community 33 - "social_auth_button.dart"
Cohesion: 0.20
Nodes (9): dart:math, double?, build, icon, onPressed, semanticLabel, size, SocialAuthButton (+1 more)

### Community 34 - "app_primary_button.dart"
Cohesion: 0.20
Nodes (9): borderRadius, build, height, isEnabled, isLoading, label, onPressed, textStyle (+1 more)

### Community 35 - "package:flutter_screenutil/flutter_screenutil.dart"
Cohesion: 0.40
Nodes (4): AuthErrorBanner, build, message, package:flutter_screenutil/flutter_screenutil.dart

### Community 36 - "auth_identifier_field.dart"
Cohesion: 0.12
Nodes (16): FormFieldValidator, GlobalKey, build, controller, enabled, fieldKey, focusNode, hintText (+8 more)

### Community 37 - "auth_social_section.dart"
Cohesion: 0.22
Nodes (8): AuthSocialSection, build, _noop, onApplePressed, onFacebookPressed, onGooglePressed, package:flutter_svg/flutter_svg.dart, social_auth_button.dart

### Community 38 - "login_cubit.dart"
Cohesion: 0.25
Nodes (7): ../../../../core/errors/auth_failure.dart, ../../../data/models/login_request_model.dart, _authRepo, clearError, login, togglePasswordVisibility, login_state.dart

### Community 39 - "login_view.dart"
Cohesion: 0.16
Nodes (12): ../../data/repos/auth_repo.dart, ../../data/repos/auth_repo_fake.dart, authRepo, build, authRepo, build, SignUpView, ../manager/login_cubit/login_cubit.dart (+4 more)

### Community 40 - "auth_validators.dart"
Cohesion: 0.22
Nodes (8): AuthValidators, _emailRegex, _minPasswordLengthRegex, _nonEmptyRegex, validateConfirmPassword, validatePassword, validateUsernameOrEmail, static final RegExp

### Community 41 - "placeholder_details_view.dart"
Cohesion: 0.22
Nodes (8): app_routes.dart, build, entityId, _handleBack, PlaceholderDetailsView, title, AppRoutes.splash, String?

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
Cohesion: 0.33
Nodes (6): AuthRepo, AuthRepoFake, _ControlledAuthRepo, _DelayedControllableAuthRepo, _ControlledSignUpAuthRepo, _DelayedControllableSignUpRepo

### Community 46 - "../theme/app_text_styles.dart"
Cohesion: 0.40
Nodes (4): AppAuthHeader, build, title, ../theme/app_text_styles.dart

## Knowledge Gaps
- **468 isolated node(s):** `Testing`, `code`, `operator`, `hashCode`, `AppRouter` (+463 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 562 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AuthUserModel` connect `auth_user_model.dart` to `login_view_test.dart`, `sign_up_state.dart`, `login_cubit_test.dart`?**
  _High betweenness centrality (0.043) - this node is a cross-community bridge._
- **Why does `AuthRepo` connect `AuthRepo` to `sign_up_cubit.dart`, `app_page_indicator.dart`, `login_cubit.dart`, `login_view.dart`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Why does `OnboardingItemModel` connect `onboarding_item_model.dart` to `package:material_ui/material_ui.dart`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **What connects `Testing`, `code`, `operator` to the rest of the system?**
  _468 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Figma to Flutter Skill` be split into smaller, more focused modules?**
  _Cohesion score 0.07575757575757576 - nodes in this community are weakly interconnected._
- **Should `sign_up_form.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.02127659574468085 - nodes in this community are weakly interconnected._