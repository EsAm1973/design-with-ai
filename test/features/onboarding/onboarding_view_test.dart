import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/theme/app_colors.dart';
import 'package:design_with_ai/core/widgets/app_page_indicator.dart';
import 'package:design_with_ai/features/onboarding/data/repos/onboarding_repo_fake.dart';
import 'package:design_with_ai/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets(
    'OnboardingView navigates through all 3 pages and matches tokens',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      var skipCalls = 0;
      var getStartedCalls = 0;

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.onboarding,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(
          locale: const Locale('en'),
          themeMode: ThemeMode.light,
          router: router,
        ),
      );
      await tester.pumpAndSettle();

      // Page 1
      expect(find.byType(OnboardingView), findsOneWidget);
      expect(find.byType(AppPageIndicator), findsOneWidget);
      expect(find.text('Choose Products'), findsOneWidget);
      expect(
        find.text(
          'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
        ),
        findsOneWidget,
      );
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(find.text('Prev'), findsNothing);
      expect(find.text('Get Started'), findsNothing);

      // Verify tap targets >= 48x48
      final skipSize = tester.getSize(
        find.ancestor(of: find.text('Skip'), matching: find.byType(TextButton)),
      );
      expect(skipSize.width, greaterThanOrEqualTo(48));
      expect(skipSize.height, greaterThanOrEqualTo(48));

      final nextSize = tester.getSize(
        find.ancestor(of: find.text('Next'), matching: find.byType(TextButton)),
      );
      expect(nextSize.width, greaterThanOrEqualTo(48));
      expect(nextSize.height, greaterThanOrEqualTo(48));

      // Verify Page 1 counter colors (1 in black, /3 in #A0A0A1)
      final richText = tester.widget<Text>(
        find.byWidgetPredicate(
          (w) => w is Text && w.textSpan?.toPlainText() == '1/3',
        ),
      );
      final spans = (richText.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).style?.color, AppColors.onSurfaceLight);
      expect(
        (spans[1] as TextSpan).style?.color,
        AppColors.onboardingCounterMutedLight,
      );

      // Go to Page 2
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.text('Make Payment'), findsOneWidget);
      expect(find.text('Prev'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) => w is Text && w.textSpan?.toPlainText() == '2/3',
        ),
        findsOneWidget,
      );

      // Verify Prev button color (#C4C4C4)
      final prevButton = tester.widget<TextButton>(
        find.ancestor(of: find.text('Prev'), matching: find.byType(TextButton)),
      );
      expect(
        prevButton.style?.foregroundColor?.resolve({}),
        AppColors.onboardingPrevLight,
      );

      // Go to Page 3
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.text('Get Your Order'), findsOneWidget);
      expect(find.text('Prev'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
      expect(
        find.byWidgetPredicate(
          (w) => w is Text && w.textSpan?.toPlainText() == '3/3',
        ),
        findsOneWidget,
      );

      // Go back to Page 2
      await tester.tap(find.text('Prev'));
      await tester.pumpAndSettle();
      expect(find.text('Make Payment'), findsOneWidget);

      // Callbacks check via full StylishApp wrapper
      final callbackRouter = GoRouter(
        initialLocation: AppRoutes.onboarding,
        routes: [
          GoRoute(
            path: AppRoutes.onboarding,
            builder: (context, state) => OnboardingView(
              items: const OnboardingRepoFake().getOnboardingItems(),
              onSkip: () => skipCalls++,
              onGetStarted: () => getStartedCalls++,
            ),
          ),
        ],
      );
      addTearDown(callbackRouter.dispose);

      await tester.pumpWidget(
        StylishApp(
          key: const ValueKey('callback-router'),
          locale: const Locale('en'),
          router: callbackRouter,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skip'));
      await tester.pump();
      expect(skipCalls, 1);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Get Started'));
      await tester.pump();
      expect(getStartedCalls, 1);
    },
  );

  testWidgets(
    'OnboardingView renders without overflow across sizes, locales, themes, and text scales',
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
              initialLocation: AppRoutes.onboarding,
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

            expect(find.byType(OnboardingView), findsOneWidget);
            expect(tester.takeException(), isNull);

            // Step counter stays LTR even in Arabic RTL
            final counterFinder = find.byWidgetPredicate(
              (w) => w is Text && w.textSpan?.toPlainText() == '1/3',
            );
            expect(counterFinder, findsOneWidget);
            expect(
              Directionality.of(tester.element(counterFinder)),
              TextDirection.ltr,
            );

            // Advance through Page 2 and Page 3 to verify zero overflow on all pages
            final nextText = locale.languageCode == 'ar' ? 'التالي' : 'Next';
            await tester.tap(find.text(nextText));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);

            await tester.tap(find.text(nextText));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);

            router.dispose();
          }
        }
      }
    },
  );

  testWidgets('OnboardingView handles empty items gracefully', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.onboarding,
      onboardingRepo: const _EmptyOnboardingRepo(),
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(StylishApp(router: router));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingView), findsOneWidget);
    expect(find.byType(AppPageIndicator), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

class _EmptyOnboardingRepo extends OnboardingRepoFake {
  const _EmptyOnboardingRepo();

  @override
  getOnboardingItems() => const [];
}
