# Project UI rules

Fill in once per project:
- Theme / tokens: `lib/core/theme/`
- Shared widgets: `lib/core/widgets/`
- UI registry: `docs/ui_registry.md`
- Localization: Flutter Intl (ARB in `lib/l10n/`, access with `S.of(context)`)
- Sizing approach: flutter_screenutil (.w .h .r .sp) + LayoutBuilder / Flexible / Expanded
- Figma base frame: 375x812 (ScreenUtilInit designSize)

## Always
- For any Figma-to-UI task, follow the `figma-to-flutter` skill.
- Follow the existing architecture, state management and router. Add no package without asking.
- Search for an existing widget before creating one: registry first, then Graphify, then grep.
- No raw colors, text styles, radii or repeated spacing in feature code. Use theme tokens. A missing token is added to the theme.
- Colors via Theme.of(context); text via AppTextStyles or textTheme.
- No hardcoded user-facing strings. Add both `ar` and `en`.
- Direction-aware APIs only: EdgeInsetsDirectional, AlignmentDirectional, PositionedDirectional, BorderRadiusDirectional, TextAlign.start/end.
- Feature-first MVVM: `features/<f>/{data/{models,repos}, presentation/{manager,views,widgets}}`, shared code in `core/`. Details: `.agents/skills/figma-to-flutter/references/architecture.md`.
- Shallowest readable widget tree; no wrapper without a purpose.
- Every input has validation; rules are asked for, not invented.
- Keep widgets small; extract widget classes, not `Widget _buildX()` methods.
- A shared widget takes data and callbacks only: no Bloc/Cubit, repository or route inside it.
- Never invent a design value. If Figma does not say it, ask or state the assumption.
- Done means: `dart format`, `flutter analyze` clean, and the checks in the skill pass. Report anything you could not verify.

## MCP tools
Use the relevant MCP server instead of guessing.
- figma-console: design values, components and assets. Read only: never create, edit, move or delete in Figma unless I ask.
- dart-mcp-server: analyze, pub, runtime errors, hot reload, widget inspector.
- context7: check current docs before using or configuring a package.
- tavily-search: only when context7 and the project do not answer.
- sequential-thinking: only for complex planning or debugging.
- If a needed server or tool is missing or fails, tell me.
- In the final report, list the MCP tools you used.