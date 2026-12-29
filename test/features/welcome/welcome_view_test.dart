import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/widgets/app_primary_button.dart';
import 'package:design_with_ai/features/home/presentation/views/home_view.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/welcome/presentation/views/welcome_view.dart';
import 'package:design_with_ai/features/welcome/presentation/widgets/welcome_background_image.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets(
    'WelcomeView displays localized copy, light status bar overlay, and navigates to main on Get Started',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(initialLocation: AppRoutes.welcome);
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(
          router: router,
          locale: const Locale('en'),
          themeMode: ThemeMode.light,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeView), findsOneWidget);
      expect(find.byType(WelcomeBackgroundImage), findsOneWidget);
      expect(find.text('You want Authentic, here you go!'), findsOneWidget);
      expect(find.text('Find it here, buy it now!'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      final annotatedRegion = tester
          .widget<AnnotatedRegion<SystemUiOverlayStyle>>(
            find.descendant(
              of: find.byType(WelcomeView),
              matching: find.byType(AnnotatedRegion<SystemUiOverlayStyle>),
            ),
          );
      expect(annotatedRegion.value, SystemUiOverlayStyle.light);

      // Tap Get Started -> navigates to MainShellView / HomeView
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.byType(MainShellView), findsOneWidget);
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
    },
  );

  testWidgets(
    'WelcomeView renders without overflow across sizes, locales, themes, and text scales',
    (WidgetTester tester) async {
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      tester.view.devicePixelRatio = 1.0;

      const sizes = [
        Size(360, 640),
        Size(390, 844),
        Size(430, 932),
        Size(800, 1280),
      ];

      for (final size in sizes) {
        tester.view.physicalSize = size;
        for (final locale in const [Locale('en'), Locale('ar')]) {
          for (final scale in const [1.0, 1.3]) {
            tester.platformDispatcher.textScaleFactorTestValue = scale;
            final router = AppRouter.createRouter(
              initialLocation: AppRoutes.welcome,
            );

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(WelcomeView), findsOneWidget);
            expect(tester.takeException(), isNull);

            if (locale.languageCode == 'ar') {
              expect(find.text('تبحث عن الأصالة؟ مكانك هنا!'), findsOneWidget);
              expect(find.text('اعثر عليه هنا، واشترِه الآن!'), findsOneWidget);
              expect(find.text('ابدأ الآن'), findsOneWidget);
            }

            final buttonBox =
                tester.renderObject(find.byType(AppPrimaryButton)) as RenderBox;
            expect(buttonBox.size.height, greaterThanOrEqualTo(48));

            router.dispose();
          }
        }
      }
    },
  );
}
