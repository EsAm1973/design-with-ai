# Graph Report - design-with-ai  (2026-12-29)

## Corpus Check
- 52 files · ~111,549 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 453 nodes · 525 edges · 27 communities (21 shown, 6 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7df437ec`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Figma to Flutter Skill
- app_page_indicator.dart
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
- splash_view.dart
- onboarding_bottom_bar.dart
- onboarding_slide_item.dart
- onboarding_view.dart
- package:material_ui/material_ui.dart
- onboarding_item_model.dart
- onboarding_repo_fake.dart
- StatelessWidget
- onboarding_top_bar.dart

## God Nodes (most connected - your core abstractions)
1. `Figma to Flutter Skill` - 10 edges
2. `Routing with go_router` - 8 edges
3. `Project UI Rules (AGENTS.md)` - 7 edges
4. `Project foundation` - 6 edges
5. `AppDelegate` - 5 edges
6. `design_with_ai pubspec.yaml` - 5 edges
7. `AppThemeExtension` - 4 edges
8. `Graphify Knowledge Graph (graphify-out/)` - 4 edges
9. `Feature-First MVVM Architecture` - 4 edges
10. `Flutter` - 3 edges

## Surprising Connections (you probably didn't know these)
- `Direction-Aware Flutter APIs` --semantically_similar_to--> `Arabic/English RTL/LTR Verification Rules`  [INFERRED] [semantically similar]
  AGENTS.md → .agents/skills/figma-to-flutter/SKILL.md
- `Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo)` --semantically_similar_to--> `iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo)`  [INFERRED] [semantically similar]
  android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png → ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
- `design_with_ai Project README` --conceptually_related_to--> `design_with_ai pubspec.yaml`  [INFERRED]
  README.md → pubspec.yaml
- `Flutter Intl Localization (ar/en, S.of(context))` --references--> `flutter_intl (enabled: true)`  [INFERRED]
  AGENTS.md → pubspec.yaml
- `Forms and Validation Reference` --conceptually_related_to--> `Flutter Intl Localization (ar/en, S.of(context))`  [INFERRED]
  .agents/skills/figma-to-flutter/references/forms.md → AGENTS.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Figma-to-Flutter Widget Reuse Discovery Chain** — agents_skills_figma_to_flutter_skill_reuse_plan, docs_ui_registry_registry, agents_rules_graphify_knowledge_graph, agents_project_ui_rules [EXTRACTED 1.00]
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]

## Communities (27 total, 6 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.08
Nodes (33): Direction-Aware Flutter APIs, Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), Graphify Knowledge Graph (graphify-out/), Graphify Project Rule, ScreenUtilInit 375x812 Figma Base Frame, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern (+25 more)

### Community 1 - "app_page_indicator.dart"
Cohesion: 0.09
Nodes (21): app_colors.dart, app_text_styles.dart, app_theme_extension.dart, Color, double?, Duration, AppThemes, _buildTheme (+13 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (87): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+79 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.05
Nodes (38): AppThemeExtension get, BuildContext, accentPink, appColors, AppThemeExtension, AppThemeExtensionContext, bannerPink, buyGradientEnd (+30 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.05
Nodes (39): AppRoutes, onboarding, splash, AppTextStyles, bold16, bold20, bold22, bold36 (+31 more)

### Community 5 - ".application"
Cohesion: 0.12
Nodes (13): Any, Bool, Flutter, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, FlutterSceneDelegate, AppDelegate (+5 more)

### Community 6 - "onboarding_view_body.dart"
Cohesion: 0.05
Nodes (44): core/routing/app_router.dart, core/theme/app_themes.dart, GoRouter?, _animateToPage, build, createState, _currentIndex, dispose (+36 more)

### Community 7 - "Project foundation"
Cohesion: 0.29
Nodes (6): Phase 1: Collect (no edits), Phase 2: Native identity, Phase 3: Fonts, Phase 4: Theme, in `lib/core/theme/`, Phase 5: Verify and finish, Project foundation

### Community 8 - "app_router_test.dart"
Cohesion: 0.10
Nodes (25): dart:io, package:design_with_ai/core/routing/app_router.dart, package:design_with_ai/core/routing/app_routes.dart, package:design_with_ai/core/routing/page_transitions.dart, package:design_with_ai/core/routing/placeholder_details_view.dart, package:design_with_ai/core/theme/app_colors.dart, package:design_with_ai/core/theme/app_text_styles.dart, package:design_with_ai/core/theme/app_theme_extension.dart (+17 more)

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 16 - "app_router.dart"
Cohesion: 0.13
Nodes (13): app_routes.dart, ../../features/onboarding/data/repos/onboarding_repo.dart, ../../features/onboarding/data/repos/onboarding_repo_fake.dart, ../../features/onboarding/presentation/views/onboarding_view.dart, ../../features/splash/presentation/views/splash_view.dart, AppRouter, createRouter, duration (+5 more)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

### Community 18 - "splash_view.dart"
Cohesion: 0.13
Nodes (15): ../../../../core/routing/app_routes.dart, dart:async, build, createState, dispose, _handleSplashFinished, initState, _navigationTimer (+7 more)

### Community 19 - "onboarding_bottom_bar.dart"
Cohesion: 0.13
Nodes (14): AlignmentGeometry, ../../../../core/widgets/app_page_indicator.dart, EdgeInsetsGeometry, alignment, build, color, currentIndex, label (+6 more)

### Community 20 - "onboarding_slide_item.dart"
Cohesion: 0.22
Nodes (9): ../../../../core/theme/app_text_styles.dart, generated/l10n.dart, build, item, OnboardingSlideItem, _resolveTitle, build, SplashViewBody (+1 more)

### Community 21 - "onboarding_view.dart"
Cohesion: 0.22
Nodes (8): ../../data/models/onboarding_item_model.dart, build, items, onGetStarted, onSkip, List, VoidCallback?, ../widgets/onboarding_view_body.dart

### Community 22 - "package:material_ui/material_ui.dart"
Cohesion: 0.22
Nodes (8): build, entityId, _handleBack, title, package:material_ui/material_ui.dart, AppRoutes.splash, String?, ../theme/app_text_styles.dart

### Community 23 - "onboarding_item_model.dart"
Cohesion: 0.22
Nodes (8): cacheHeight, cacheWidth, imageHeight, imagePath, imageWidth, OnboardingItemModel, OnboardingSlideType, type

### Community 24 - "onboarding_repo_fake.dart"
Cohesion: 0.25
Nodes (7): getOnboardingItems, OnboardingRepoFake, getOnboardingItems, OnboardingRepo, ../models/onboarding_item_model.dart, onboarding_repo.dart, _EmptyOnboardingRepo

### Community 25 - "StatelessWidget"
Cohesion: 0.29
Nodes (7): PlaceholderDetailsView, AppPageIndicator, OnboardingView, OnboardingBottomBar, _OnboardingNavActionButton, OnboardingTopBar, StatelessWidget

### Community 26 - "onboarding_top_bar.dart"
Cohesion: 0.33
Nodes (5): ../../../../core/theme/app_theme_extension.dart, build, currentIndex, onSkip, totalCount

## Knowledge Gaps
- **269 isolated node(s):** `Testing`, `AppRouter`, `createRouter`, `AppRoutes`, `splash` (+264 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 337 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `OnboardingItemModel` connect `onboarding_item_model.dart` to `onboarding_slide_item.dart`?**
  _High betweenness centrality (0.028) - this node is a cross-community bridge._
- **Why does `_EmptyOnboardingRepo` connect `onboarding_repo_fake.dart` to `app_router_test.dart`?**
  _High betweenness centrality (0.028) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Figma to Flutter Skill` (e.g. with `WidgetTester, Finder & Matcher` and `Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf)`) actually correct?**
  _`Figma to Flutter Skill` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Testing`, `AppRouter`, `createRouter` to the rest of the system?**
  _269 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Figma to Flutter Skill` be split into smaller, more focused modules?**
  _Cohesion score 0.07575757575757576 - nodes in this community are weakly interconnected._
- **Should `app_page_indicator.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.08695652173913043 - nodes in this community are weakly interconnected._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.022727272727272728 - nodes in this community are weakly interconnected._