import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/widgets/app_bottom_nav_bar.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/product_details/data/repos/product_details_repo_fake.dart';
import 'package:design_with_ai/features/product_details/presentation/views/product_details_view.dart';
import 'package:design_with_ai/main.dart';

void main() {
  testWidgets(
    'ProductDetailsView renders without overflow across sizes, locales, themes, and text scales',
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
              initialLocation: AppRoutes.productDetails,
            );
            addTearDown(router.dispose);

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('product-details-$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(ProductDetailsView), findsOneWidget);
            expect(find.byType(AppBottomNavBar), findsNothing);
            expect(tester.takeException(), isNull);

            final scrollable = find.byType(CustomScrollView).first;
            await tester.drag(scrollable, const Offset(0, -1000));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
        }
      }
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    },
  );

  testWidgets(
    'ProductDetailsView supports size selection, carousel arrows, description expand, View Similar scroll, and sort/filter',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.productDetails,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      // Default size and corrected strings
      expect(find.text('Size: 7 UK'), findsOneWidget);
      expect(find.text('Nike Sneakers'), findsWidgets);

      // Select size 9 UK
      await tester.tap(find.text('9 UK'));
      await tester.pumpAndSettle();
      expect(find.text('Size: 9 UK'), findsOneWidget);

      // Navigate gallery forward & backward
      await tester.tap(find.bySemanticsLabel('Next image'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Previous image'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Previous image'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Previous image'), findsNothing);

      // Toggle expandable description
      expect(find.textContaining('More', findRichText: true), findsOneWidget);
      await tester.tap(find.textContaining('More', findRichText: true));
      await tester.pumpAndSettle();
      expect(find.textContaining('Less', findRichText: true), findsOneWidget);

      // Scroll down to verify delivery banner & View Similar
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -350),
      );
      await tester.pumpAndSettle();
      expect(find.text('within 1 Hour'), findsOneWidget);

      // Tap View Similar to scroll smoothly to Similar To section
      await tester.tap(find.text('View Similar'));
      await tester.pumpAndSettle();

      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -250),
      );
      await tester.pumpAndSettle();
      expect(find.text('Similar To'), findsOneWidget);
      expect(find.text('282+ Items'), findsOneWidget);

      // Open shared Sort sheet
      await tester.tap(find.text('Sort'));
      await tester.pumpAndSettle();
      expect(find.text('Sort by'), findsOneWidget);
      await tester.tap(find.text('Price: Low to High'));
      await tester.pumpAndSettle();

      // Open shared Filter sheet and filter 5+ Stars -> empty similar state + reset
      await tester.tap(find.text('Filter'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('5+ Stars'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(
        find.text('No similar products match your current filters.'),
        findsOneWidget,
      );
      await tester.ensureVisible(find.text('Reset filters'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset filters'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Similar To'));
      await tester.pumpAndSettle();
      expect(find.text('282+ Items'), findsOneWidget);
    },
  );

  testWidgets('Go to cart, Buy Now, and top cart icon navigate to Cart tab', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    // Top cart button -> Cart tab
    final router1 = AppRouter.createRouter(
      initialLocation: AppRoutes.productDetails,
    );
    addTearDown(router1.dispose);
    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('cart-top'),
        router: router1,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Cart'));
    await tester.pumpAndSettle();
    expect(find.byType(MainShellView), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);

    // Go to cart CTA -> Cart tab
    final router2 = AppRouter.createRouter(
      initialLocation: AppRoutes.productDetails,
    );
    addTearDown(router2.dispose);
    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('cart-cta'),
        router: router2,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Go to cart'));
    await tester.pumpAndSettle();
    expect(find.byType(MainShellView), findsOneWidget);

    // Buy Now CTA -> Cart tab
    final router3 = AppRouter.createRouter(
      initialLocation: AppRoutes.productDetails,
    );
    addTearDown(router3.dispose);
    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('buy-now-cta'),
        router: router3,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buy Now'));
    await tester.pumpAndSettle();
    expect(find.byType(MainShellView), findsOneWidget);
  });

  testWidgets('ProductDetailsView shows error and empty states cleanly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final errorRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.productDetails,
      productDetailsRepo: const ProductDetailsRepoFake(simulateError: true),
    );
    addTearDown(errorRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('pd-error'),
        router: errorRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Could not load product details. Please try again.'),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);

    final emptyRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.productDetails,
      productDetailsRepo: const ProductDetailsRepoFake(returnEmpty: true),
    );
    addTearDown(emptyRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('pd-empty'),
        router: emptyRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Product not found.'), findsOneWidget);
  });
}
