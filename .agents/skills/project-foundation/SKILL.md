---
name: project-foundation
description: Set up a Flutter project's foundation before building screens - app name, launcher icon and native splash for Android and iOS, fonts, AppColors, light and dark themes and AppTextStyles from the Figma file. Use for any new project or when the user asks for splash, icon, fonts, colors or theme setup.
---

# Project foundation

## Phase 1: Collect (no edits)
- Read Figma colors, text styles and variables. If the file has none, extract them from representative frames. Look for logo, app icon and splash frames, and dark frames.
- Read AGENTS.md and the current pubspec, AndroidManifest.xml and Info.plist.
- Ask for anything missing: app display name (ar/en), icon artwork (1024x1024), splash logo and background, Arabic font if the design font has no Arabic. Never invent a logo.

Show a plan with a table of colors and text styles (name, value, Figma source), then wait for approval.

## Phase 2: Native identity
- App name: `android:label` and iOS `CFBundleDisplayName`. Localize it only if the two names differ. Do not change the bundle id.
- Icon: `flutter_launcher_icons` for both platforms, Android adaptive foreground/background, `remove_alpha_ios: true`.
- Splash: `flutter_native_splash` for both platforms including the `android_12` section; dark variant if the design has one.
- Add both as dev dependencies (ask first), run their generators, report changed native files. If the app preserves the splash, make sure it is always removed.

## Phase 3: Fonts
- Bundle the files in `assets/fonts/` and declare each used weight in pubspec. No runtime font fetching.
- Use only fonts whose license allows bundling; keep the license file. If a download fails, ask the user for the files. Never substitute silently.

## Phase 4: Theme, in `lib/core/theme/`
- `app_colors.dart`: raw palette only (`abstract final class AppColors`), names taken from Figma.
- `app_theme_extension.dart`: brand colors that ColorScheme does not cover, with light and dark values.
- `app_text_styles.dart`: one getter per Figma text style, named by weight and size (`bold30`), size in `.sp`, `height` = line height / size. **No color inside text styles.** Letter spacing 0 for Arabic.
- `app_themes.dart`: `AppThemes.light` and `AppThemes.dark` built from one shared function taking a ColorScheme and the extension. Component themes use AppTextStyles and `.r`/`.w`/`.h`.
- Build the themes inside the `ScreenUtilInit` builder. Set `theme`, `darkTheme`, `themeMode`.
- Widgets read colors from `Theme.of(context)`, never from AppColors, so dark mode works.
- If Figma has no dark design, derive one, check contrast (4.5:1 for body text) and mark it as an assumption.

## Phase 5: Verify and finish
- `flutter analyze` clean; build Android and iOS; check icon, name and splash on a device or emulator, including Android 12+. Report what was not checked.
- Add to AGENTS.md: "Colors via Theme.of(context); text via AppTextStyles or textTheme."
- Run `graphify update .`
