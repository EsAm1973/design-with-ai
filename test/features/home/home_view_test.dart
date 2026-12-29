import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/routing/placeholder_details_view.dart';
import 'package:design_with_ai/core/widgets/app_top_bar.dart';
import 'package:design_with_ai/features/home/data/repos/home_repo_fake.dart';
import 'package:design_with_ai/features/home/presentation/views/home_view.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/wishlist/presentation/views/wishlist_view.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets(
    'HomeView renders without overflow across sizes, locales, themes, and text scales',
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
            final router = AppRouter.createRouter(
              initialLocation: AppRoutes.main,
            );
            addTearDown(router.dispose);

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('home-$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(MainShellView), findsOneWidget);
            expect(find.byType(HomeView), findsOneWidget);
            expect(tester.takeException(), isNull);

            // Scroll down to verify lower sections also render cleanly
            final scrollable = find.byType(CustomScrollView).first;
            await tester.drag(scrollable, const Offset(0, -1400));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
        }
      }
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    },
  );

  testWidgets('HomeView filters products inline and clears search', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.main);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    // Filter to Kurta
    await tester.enterText(searchField, 'Kurta');
    await tester.pumpAndSettle();

    expect(find.text('Women Printed Kurta'), findsOneWidget);
    expect(find.text('HRX by Hrithik Roshan'), findsNothing);

    // Non-matching query shows empty search state
    await tester.enterText(searchField, 'unmatched-query');
    await tester.pumpAndSettle();

    expect(find.text('No products match "unmatched-query"'), findsOneWidget);
    expect(find.text('Clear search'), findsOneWidget);

    await tester.tap(find.text('Clear search'));
    await tester.pumpAndSettle();

    expect(find.text('All Featured'), findsOneWidget);
    expect(find.text('Women Printed Kurta'), findsOneWidget);
  });

  testWidgets(
    'HomeView navigation targets open PlaceholderDetailsView and bottom bar switches tabs',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(initialLocation: AppRoutes.main);
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      // Tap product card -> PlaceholderDetailsView with entityId
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -350),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Women Printed Kurta'));
      await tester.pumpAndSettle();

      expect(find.byType(PlaceholderDetailsView), findsOneWidget);
      expect(find.text('ID: deal-1'), findsOneWidget);

      // Back returns to Home
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.byType(HomeView), findsOneWidget);

      // Switch bottom navigation tabs
      await tester.tap(find.text('Wishlist'));
      await tester.pumpAndSettle();
      expect(find.byType(WishlistView), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back), findsNothing);

      await tester.tap(find.bySemanticsLabel('Cart'));
      await tester.pumpAndSettle();
      expect(find.text('Cart'), findsOneWidget);

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.byType(HomeView), findsOneWidget);
    },
  );

  testWidgets('HomeView shows error state and retries cleanly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.main,
      homeRepo: const HomeRepoFake(simulateError: true),
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Could not load home products. Please try again.'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('HomeView keeps brand logo LTR inside Arabic RTL', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.main);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();

    final logoText = tester.element(
      find.descendant(
        of: find.byType(AppTopBar),
        matching: find.text('Stylish'),
      ),
    );
    expect(Directionality.of(logoText), TextDirection.ltr);
  });
}
