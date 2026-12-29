# Graph Report - design-with-ai  (2026-12-29)

## Corpus Check
- Corpus is ~8,730 words - fits in a single context window. You may not need a graph.

## Summary
- 128 nodes · 140 edges · 16 communities (10 shown, 6 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 14 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Project Rules, MVVM & Skills
- Flutter App Entry & Counter
- Intl Message Loader Registry
- Localization Delegate & S API
- AR/EN Generated Message Lookups
- iOS Scene Delegate & Tests
- Pubspec, ScreenUtil & Previews
- iOS AppDelegate & Engine Bridge
- Responsive Layout & Fix Skills
- App Icons & Launch Images
- Android MainActivity Entrypoint
- iOS Bridging Header
- iOS LaunchImage Assets README

## God Nodes (most connected - your core abstractions)
1. `Figma to Flutter Skill` - 10 edges
2. `_` - 9 edges
3. `_` - 9 edges
4. `Project UI Rules (AGENTS.md)` - 7 edges
5. `AppDelegate` - 5 edges
6. `S` - 5 edges
7. `design_with_ai pubspec.yaml` - 5 edges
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
- `Project UI Rules (AGENTS.md)` --references--> `UI Registry (docs/ui_registry.md)`  [EXTRACTED]
  AGENTS.md → docs/ui_registry.md
- `Flutter Intl Localization (ar/en, S.of(context))` --references--> `flutter_intl (enabled: true)`  [INFERRED]
  AGENTS.md → pubspec.yaml

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Figma-to-Flutter Widget Reuse Discovery Chain** — agents_skills_figma_to_flutter_skill_reuse_plan, docs_ui_registry_registry, agents_rules_graphify_knowledge_graph, agents_project_ui_rules [EXTRACTED 1.00]
- **Arabic/English Bilingual RTL/LTR Support Stack** — agents_flutter_intl_localization, pubspec_flutter_intl_enabled, agents_direction_aware_apis, agents_skills_figma_to_flutter_skill_rtl_arabic_rules, agents_skills_figma_to_flutter_references_forms_arabic_digits [INFERRED 0.85]
- **Responsive Layout & UI Verification Pipeline** — agents_skills_figma_to_flutter_skill_viewport_matrix, agents_skills_flutter_build_responsive_layout_skill_adaptive_layout, agents_skills_flutter_fix_layout_issues_skill_constraint_diagnostics, agents_skills_flutter_add_widget_preview_skill_annotation, agents_skills_flutter_add_widget_test_skill_widget_tester [INFERRED 0.75]

## Communities (16 total, 6 thin omitted)

### Community 0 - "Project Rules, MVVM & Skills"
Cohesion: 0.13
Nodes (20): Direction-Aware Flutter APIs, Flutter Intl Localization (ar/en, S.of(context)), Project UI Rules (AGENTS.md), Graphify Knowledge Graph (graphify-out/), Graphify Project Rule, Cubit ViewModel Layer, Abstract Repository & Fake Repo Pattern, Feature-First MVVM Architecture (+12 more)

### Community 1 - "Flutter App Entry & Counter"
Cohesion: 0.12
Nodes (16): build, _counter, createState, _incrementCounter, main, MyApp, MyHomePage, _MyHomePageState (+8 more)

### Community 2 - "Intl Message Loader Registry"
Cohesion: 0.12
Nodes (15): dart:async, actualLocale, availableLocale, _deferredLibraries, _findExact, _findGeneratedMessagesFor, initializeMessages, lib (+7 more)

### Community 3 - "Localization Delegate & S API"
Cohesion: 0.15
Nodes (14): intl/messages_all.dart, AppLocalizationDelegate, _current, delegate, isSupported, load, maybeOf, of (+6 more)

### Community 4 - "AR/EN Generated Message Lookups"
Cohesion: 0.18
Nodes (14): _, localeName, MessageLookup, messages, _notInlinedMessages, _, localeName, MessageLookup (+6 more)

### Community 5 - "iOS Scene Delegate & Tests"
Cohesion: 0.24
Nodes (6): Flutter, FlutterSceneDelegate, SceneDelegate, RunnerTests, Testing, UIKit

### Community 6 - "Pubspec, ScreenUtil & Previews"
Cohesion: 0.22
Nodes (9): ScreenUtilInit 375x812 Figma Base Frame, Verification Viewport Matrix (360x640, 390x844, 430x932, 800x1280), @Preview & MultiPreview Annotations, Flutter Widget Preview Skill, Static Analysis Configuration (package:flutter_lints), flutter_screenutil (^5.9.3), material_ui (^1.1.0), design_with_ai pubspec.yaml (+1 more)

### Community 7 - "iOS AppDelegate & Engine Bridge"
Cohesion: 0.22
Nodes (7): Any, Bool, FlutterAppDelegate, FlutterImplicitEngineBridge, FlutterImplicitEngineDelegate, AppDelegate, UIApplication

### Community 8 - "Responsive Layout & Fix Skills"
Cohesion: 0.50
Nodes (4): Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf), Flutter Build Responsive Layout Skill, Flutter Constraint Violation Diagnostics, Flutter Fix Layout Issues Skill

### Community 9 - "App Icons & Launch Images"
Cohesion: 0.67
Nodes (4): Android App Launcher Icons (mipmap-mdpi to xxxhdpi, Default Flutter Logo), Default Flutter Template Branding & Launch Assets, iOS AppIcon Asset Set (15 sizes, 20x20 to 1024x1024, Default Flutter Logo), iOS LaunchImage Asset Set (1x/2x/3x, Default Blank Placeholder)

## Knowledge Gaps
- **41 isolated node(s):** `Testing`, `_deferredLibraries`, `availableLocale`, `lib`, `true` (+36 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 70 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Figma to Flutter Skill` connect `Project Rules, MVVM & Skills` to `Responsive Layout & Fix Skills`, `Pubspec, ScreenUtil & Previews`?**
  _High betweenness centrality (0.037) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Figma to Flutter Skill` (e.g. with `WidgetTester, Finder & Matcher` and `Adaptive Layout (LayoutBuilder / MediaQuery.sizeOf)`) actually correct?**
  _`Figma to Flutter Skill` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Testing`, `_deferredLibraries`, `availableLocale` to the rest of the system?**
  _41 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Project Rules, MVVM & Skills` be split into smaller, more focused modules?**
  _Cohesion score 0.13157894736842105 - nodes in this community are weakly interconnected._
- **Should `Flutter App Entry & Counter` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._
- **Should `Intl Message Loader Registry` be split into smaller, more focused modules?**
  _Cohesion score 0.125 - nodes in this community are weakly interconnected._