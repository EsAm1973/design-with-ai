import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/routing/placeholder_details_view.dart';
import 'package:design_with_ai/core/widgets/app_top_bar.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/wishlist/data/repos/wishlist_repo_fake.dart';
import 'package:design_with_ai/features/wishlist/presentation/views/wishlist_view.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets(
    'WishlistView renders without overflow across sizes, locales, themes, and text scales',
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
              initialLocation: AppRoutes.wishlist,
            );
            addTearDown(router.dispose);

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('wishlist-$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(MainShellView), findsOneWidget);
            expect(find.byType(WishlistView), findsOneWidget);
            expect(tester.takeException(), isNull);

            final scrollable = find.byType(CustomScrollView).first;
            await tester.drag(scrollable, const Offset(0, -1200));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
        }
      }
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    },
  );

  testWidgets(
    'WishlistView supports inline search, sort sheet, and filter sheet',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.wishlist,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text('52,082+ Items'), findsOneWidget);
      expect(find.text('Black Winter Hoodie'), findsOneWidget);

      // Search filters list and updates item count
      await tester.enterText(find.byType(TextField), 'Dress');
      await tester.pumpAndSettle();
      expect(find.text('4 Items'), findsOneWidget);
      expect(find.text('Black Dress'), findsOneWidget);
      expect(find.text('Black Winter Hoodie'), findsNothing);

      // Clear search restores header count
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('52,082+ Items'), findsOneWidget);

      // Open Sort BottomSheet and select Price: Low to High
      await tester.tap(find.text('Sort'));
      await tester.pumpAndSettle();
      expect(find.text('Sort by'), findsOneWidget);
      await tester.tap(find.text('Price: Low to High'));
      await tester.pumpAndSettle();
      expect(find.text('Hot Chocolate'), findsOneWidget);

      // Open Filter BottomSheet and filter 5+ Stars
      await tester.tap(find.text('Filter'));
      await tester.pumpAndSettle();
      expect(find.text('Minimum rating'), findsOneWidget);
      await tester.tap(find.text('5+ Stars'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(find.text('1 Items'), findsOneWidget);
      expect(find.text("Men's & Boys Shoes"), findsOneWidget);

      // Filter combination with no matches shows reset action
      await tester.enterText(find.byType(TextField), 'non-existent-item');
      await tester.pumpAndSettle();
      expect(
        find.text('No products match your current search or filters.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Reset filters'));
      await tester.pumpAndSettle();
      expect(find.text('52,082+ Items'), findsOneWidget);
    },
  );

  testWidgets('WishlistView product tap opens PlaceholderDetailsView', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.wishlist);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Black Winter Hoodie'));
    await tester.pumpAndSettle();

    expect(find.byType(PlaceholderDetailsView), findsOneWidget);
    expect(find.text('ID: wish-1'), findsOneWidget);
  });

  testWidgets('Home Trending Products View all navigates to WishlistView tab', (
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

    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -1100),
    );
    await tester.pumpAndSettle();

    final trendingHeader = find.text('Trending Products');
    expect(trendingHeader, findsOneWidget);
    final viewAllButtons = find.text('View all');
    await tester.tap(viewAllButtons.first);
    await tester.pumpAndSettle();

    expect(find.byType(WishlistView), findsOneWidget);
    expect(find.text('52,082+ Items'), findsOneWidget);
  });

  testWidgets('WishlistView shows error and empty states', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final errorRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.wishlist,
      wishlistRepo: const WishlistRepoFake(simulateError: true),
    );
    addTearDown(errorRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('wishlist-error'),
        router: errorRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Could not load trending products. Please try again.'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);

    final emptyRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.wishlist,
      wishlistRepo: const WishlistRepoFake(returnEmpty: true),
    );
    addTearDown(emptyRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('wishlist-empty'),
        router: emptyRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your wishlist is empty right now.'), findsOneWidget);
  });

  testWidgets('WishlistView keeps brand logo LTR inside Arabic RTL', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.wishlist);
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
