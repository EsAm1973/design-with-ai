---
name: figma-to-flutter
description: Implement or fix Flutter UI from a Figma frame, node or link using Figma Console MCP. Use for any screen, component or visual-match request, even if the user only pastes a Figma URL. Covers reuse of existing widgets, tokens, responsive/adaptive layout and Arabic/English (RTL/LTR).
---

# Figma to Flutter

Work in phases. Do not write UI code before Phase 2 is approved.

Read `references/architecture.md` and `references/performance.md` before planning. If the screen has any input, also read `references/forms.md`.

## Phase 1: Read the design
If a tool named below is not listed, enable it with `figma_enable_toolsets`. If it is still unavailable, say so and read node data with a read-only `figma_execute` script.
1. Get the node tree and specs with `figma_get_component_for_development`; use the `_deep` variant for complex nodes.
2. Get variables and styles (`figma_get_design_system_kit`, or `figma_get_variables` + `figma_get_styles`).
3. Capture a screenshot with `figma_capture_screenshot` and keep it as the visual reference.
4. Record per section: auto-layout direction, gap, padding, sizing (hug / fill / fixed), constraints, typography, colors, radii, shadows, assets.
Read only the requested frame. Never build from the screenshot alone. Do not modify the Figma file.

## Phase 2: Reuse plan (stop here)
For every element, search `docs/ui_registry.md`, then the Graphify graph, then `grep` in shared and feature widgets. Read the candidate's source before deciding.

| Figma element | Existing widget | Decision | Notes |
|---|---|---|---|

Decisions:
- REUSE: use as is.
- EXTEND: add an optional parameter whose default keeps current behavior. List current callers.
- NEW-SHARED: a Figma component, or used in 2+ places.
- NEW-LOCAL: specific to this screen.
Also list the files to create per layer, form fields with their rules, missing tokens, assets, strings, states and open questions. Wait for approval.

## Phase 3: Build
Order: tokens, assets, models, abstract repo and fake repo, Cubit, core widgets, view, view body and its widgets, validators.
- Map variables to ThemeData / ThemeExtension.
- Text: `height` = Figma line height / font size. Copy weight and letter spacing. Set letter spacing to 0 for Arabic. Confirm the font covers Arabic and Latin.
- Export icons and illustrations from Figma; do not substitute lookalike Material icons.
- Hug -> intrinsic size. Fill -> Expanded or stretch. Fixed -> only for icons, avatars and genuinely fixed controls.
- Use Stack only for real overlap.

## Phase 4: Responsive and adaptive
- Responsive: use flutter_screenutil for sizes and text, and flexible widgets for layout. No fixed screen widths; scroll when height is short. From 600 width up, do not let ScreenUtil enlarge the phone design; change the layout or constrain content width, and verify on a tablet.
- Adaptive: decide by available width (LayoutBuilder / `MediaQuery.sizeOf`), not device type. Under 600 compact, 600-839 medium, 840+ expanded.
- If Figma has no tablet frame, keep the design, constrain content width and add grid columns. State this as an assumption.
- Handle SafeArea, the keyboard, long lists (builders) and tap targets of at least 48.

## Phase 5: Arabic and English
- Mirror directional icons (back, chevrons, progress). Do not mirror logos, media controls or checkmarks.
- Phone numbers, codes and emails stay LTR inside RTL.
- Allow text to wrap or ellipsize; test long strings in both languages.

## Phase 6: Verify
- Add a widget preview or golden test for the screen with mock data and the real fonts loaded.
- Render: 360x640, 390x844, 430x932, 800x1280; `ar` and `en`; text scale 1.0 and 1.3.
- No overflow or exceptions in any combination.
- Compare the base-size render with the Figma screenshot section by section: spacing, size, typography, color, radius, shadow, alignment.
- Fix and re-compare, at most 3 rounds. Then list the remaining differences honestly.
- Unit test validators and Cubit states.
- Review the tree against `references/performance.md` and check MVVM dependency direction.
- Include loading, empty, error and disabled states where relevant; flag those Figma does not define.

## Finish
Add new or changed shared widgets to `docs/ui_registry.md`, run `graphify update .`, and report: reused, extended, created, assumptions, unverified.
