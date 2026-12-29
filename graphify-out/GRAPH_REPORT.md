# Graph Report - design-with-ai  (2026-12-29)

## Corpus Check
- 41 files · ~94,831 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 49 file(s) not represented in the graph (top: .xml 13, .ttf 12, (none) 5)

## Summary
- 321 nodes · 343 edges · 18 communities (12 shown, 6 thin omitted)
- Extraction: 96% EXTRACTED · 4% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `03d32f31`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Figma to Flutter Skill
- placeholder_details_view.dart
- app_colors.dart
- app_theme_extension.dart
- app_text_styles.dart
- .application
- main.dart
- Project foundation
- app_router_test.dart
- Default Flutter Template Branding & Launch Assets
- MainActivity.kt
- Runner-Bridging-Header.h
- iOS Launch Screen Assets README
- app_router.dart
- Routing with go_router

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

## Communities (18 total, 6 thin omitted)

### Community 0 - "Figma to Flutter Skill"
Cohesion: 0.08
Nodes (33): Direction-Aware Flutter APIs, Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), Graphify Knowledge Graph (graphify-out/), Graphify Project Rule, ScreenUtilInit 375x812 Figma Base Frame, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern (+25 more)

### Community 1 - "placeholder_details_view.dart"
Cohesion: 0.08
Nodes (26): app_colors.dart, app_text_styles.dart, app_theme_extension.dart, Color, ../../../../core/theme/app_text_styles.dart, generated/l10n.dart, build, entityId (+18 more)

### Community 2 - "app_colors.dart"
Cohesion: 0.02
Nodes (83): accentPinkDark, AppColors, bannerPinkDark, black, brandAccentPink, brandBannerPink, brandDiscountCoral, brandIndicatorActive (+75 more)

### Community 3 - "app_theme_extension.dart"
Cohesion: 0.05
Nodes (36): AppThemeExtension get, BuildContext, accentPink, appColors, AppThemeExtension, AppThemeExtensionContext, bannerPink, buyGradientEnd (+28 more)

### Community 4 - "app_text_styles.dart"
Cohesion: 0.05
Nodes (37): AppRoutes, splash, AppTextStyles, bold16, bold20, bold22, bold36, brandLogo18 (+29 more)

### Community 5 - ".application"
Cohesion: 0.12
Nodes (13): Any, Bool, Flutter, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, FlutterSceneDelegate, AppDelegate (+5 more)

### Community 6 - "main.dart"
Cohesion: 0.10
Nodes (20): core/routing/app_router.dart, core/theme/app_themes.dart, GoRouter?, build, createState, dispose, initState, locale (+12 more)

### Community 7 - "Project foundation"
Cohesion: 0.29
Nodes (6): Phase 1: Collect (no edits), Phase 2: Native identity, Phase 3: Fonts, Phase 4: Theme, in `lib/core/theme/`, Phase 5: Verify and finish, Project foundation

### Community 8 - "app_router_test.dart"
Cohesion: 0.14
Nodes (15): package:design_with_ai/core/routing/app_router.dart, package:design_with_ai/core/routing/app_routes.dart, package:design_with_ai/core/routing/page_transitions.dart, package:design_with_ai/core/routing/placeholder_details_view.dart, package:design_with_ai/core/theme/app_colors.dart, package:design_with_ai/core/theme/app_text_styles.dart, package:design_with_ai/core/theme/app_theme_extension.dart, package:design_with_ai/features/splash/presentation/views/splash_view.dart (+7 more)

### Community 9 - "Default Flutter Template Branding & Launch Assets"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

### Community 16 - "app_router.dart"
Cohesion: 0.17
Nodes (10): app_routes.dart, ../../features/splash/presentation/views/splash_view.dart, AppRouter, createRouter, duration, Offset, package:go_router/go_router.dart, page_transitions.dart (+2 more)

### Community 17 - "Routing with go_router"
Cohesion: 0.22
Nodes (8): app_router.dart, app_routes.dart, Files, in `lib/core/routing/`, Finish, page_transitions.dart, placeholder_details_view.dart, Routing with go_router, Rules

## Knowledge Gaps
- **193 isolated node(s):** `Testing`, `AppRouter`, `createRouter`, `AppRoutes`, `splash` (+188 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 245 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Are the 2 inferred relationships involving `Figma to Flutter Skill` (e.g. with `WidgetTester, Finder & Matcher` and `Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf)`) actually correct?**
  _`Figma to Flutter Skill` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Testing`, `AppRouter`, `createRouter` to the rest of the system?**
  _193 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Figma to Flutter Skill` be split into smaller, more focused modules?**
  _Cohesion score 0.07575757575757576 - nodes in this community are weakly interconnected._
- **Should `placeholder_details_view.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.07816091954022988 - nodes in this community are weakly interconnected._
- **Should `app_colors.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.023809523809523808 - nodes in this community are weakly interconnected._
- **Should `app_theme_extension.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05405405405405406 - nodes in this community are weakly interconnected._
- **Should `app_text_styles.dart` be split into smaller, more focused modules?**
  _Cohesion score 0.05128205128205128 - nodes in this community are weakly interconnected._