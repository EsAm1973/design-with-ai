import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/routing/page_transitions.dart';
import 'package:design_with_ai/core/routing/placeholder_details_view.dart';
import 'package:design_with_ai/core/theme/app_colors.dart';
import 'package:design_with_ai/core/theme/app_text_styles.dart';
import 'package:design_with_ai/features/authentication/presentation/views/login_view.dart';
import 'package:design_with_ai/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:design_with_ai/features/splash/presentation/views/splash_view.dart';
import 'package:design_with_ai/features/splash/presentation/widgets/splash_view_body.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets(
    'AppRouter starts at splash and navigates to onboarding after 2 seconds',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(StylishApp(router: router));
      await tester.pump();

      expect(find.byType(SplashView), findsOneWidget);
      expect(find.byType(SplashViewBody), findsOneWidget);
      expect(find.text('Stylish'), findsOneWidget);

      final textWidget = tester.widget<Text>(find.text('Stylish'));
      expect(textWidget.style?.fontFamily, AppTextStyles.logoFontFamily);
      expect(textWidget.style?.color, AppColors.brandPrimary);

      // Still on splash before 2 seconds elapse
      await tester.pump(const Duration(milliseconds: 1900));
      expect(find.byType(SplashView), findsOneWidget);
      expect(find.byType(OnboardingView), findsNothing);

      // Navigates to onboarding at 2 seconds
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.byType(OnboardingView), findsOneWidget);
      expect(find.byType(SplashView), findsNothing);
    },
  );

  testWidgets(
    'SplashView renders without overflow across sizes, locales, themes, and text scales',
    (WidgetTester tester) async {
      addTearDown(tester.view.reset);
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
            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('$size-$locale-$scale'),
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pump();

            expect(find.byType(SplashView), findsOneWidget);
            expect(tester.takeException(), isNull);

            // Brand logo stays LTR even in Arabic RTL
            final logoRow = tester.element(find.byType(Row));
            expect(Directionality.of(logoRow), TextDirection.ltr);
          }
        }
      }
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    },
  );

  testWidgets(
    'PlaceholderDetailsView shows localized strings, entityId, and handles back fallback',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = GoRouter(
        initialLocation: '/preview',
        routes: [
          GoRoute(
            path: AppRoutes.splash,
            pageBuilder: (context, state) =>
                buildFadeSlidePage(state: state, child: const SplashView()),
          ),
          GoRoute(
            path: '/preview',
            pageBuilder: (context, state) => buildSlidePage(
              state: state,
              child: const PlaceholderDetailsView(
                title: 'Details',
                entityId: 'ORD-42',
              ),
            ),
          ),
        ],
      );
      addTearDown(router.dispose);

      // Arabic locale
      await tester.pumpWidget(
        StylishApp(
          router: router,
          locale: const Locale('ar'),
          themeMode: ThemeMode.dark,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('قريباً'), findsOneWidget);
      expect(find.text('هذه الشاشة قيد التطوير حالياً.'), findsOneWidget);
      expect(find.text('المعرّف: ORD-42'), findsOneWidget);

      // Cannot pop -> falls back to AppRoutes.splash
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.byType(SplashView), findsOneWidget);
    },
  );

  testWidgets('PlaceholderDetailsView pops when navigation stack canPop', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = GoRouter(
      initialLocation: AppRoutes.splash,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          pageBuilder: (context, state) =>
              buildFadeSlidePage(state: state, child: const SplashView()),
        ),
        GoRoute(
          path: '/details',
          pageBuilder: (context, state) => buildSlidePage(
            state: state,
            child: const PlaceholderDetailsView(title: 'Details'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    router.push('/details');
    await tester.pumpAndSettle();
    expect(find.text('Coming Soon'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(SplashView), findsOneWidget);
  });

  testWidgets('Onboarding Skip and Get Started navigate to LoginView', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    // Skip -> Login
    final skipRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.onboarding,
    );
    addTearDown(skipRouter.dispose);

    await tester.pumpWidget(
      StylishApp(router: skipRouter, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);

    // Get Started -> Login
    final getStartedRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.onboarding,
    );
    addTearDown(getStartedRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('get-started-router'),
        router: getStartedRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);
  });
}
