import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/theme/app_colors.dart';
import 'package:design_with_ai/core/theme/app_text_styles.dart';
import 'package:design_with_ai/core/theme/app_theme_extension.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets('StylishApp builds in light/dark themes and en/ar locales', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      for (final locale in const [Locale('en'), Locale('ar')]) {
        await tester.pumpWidget(StylishApp(themeMode: mode, locale: locale));
        await tester.pumpAndSettle();

        final BuildContext context = tester.element(find.byType(Scaffold));
        final theme = Theme.of(context);
        final ext = context.appColors;

        expect(theme.colorScheme.primary, AppColors.brandPrimary);
        expect(theme.colorScheme.onPrimary, AppColors.white);
        expect(theme.textTheme.bodyMedium?.letterSpacing, 0);
        expect(
          theme.textTheme.bodyMedium?.fontFamily,
          AppTextStyles.fontFamily,
        );
        expect(
          theme.textTheme.bodyMedium?.fontFamilyFallback,
          AppTextStyles.fontFamilyFallback,
        );
        expect(
          ext.scaffoldBackground,
          mode == ThemeMode.light
              ? AppColors.scaffoldLight
              : AppColors.scaffoldDark,
        );
        expect(
          Directionality.of(context),
          locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        );
      }
    }
  });

  testWidgets('ScreenUtil does not scale up phone design at width >= 600', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1280);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const StylishApp());
    await tester.pumpAndSettle();

    expect(ScreenUtil().scaleWidth, 1.0);
    expect(ScreenUtil().scaleHeight, 1.0);
    expect(ScreenUtil().scaleText, 1.0);
    expect(16.sp, 16.0);
    expect(55.h, 55.0);
  });
}
