import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/features/product_details/data/repos/product_details_repo_fake.dart';
import 'package:design_with_ai/features/product_details/presentation/views/product_details_view.dart';
import 'package:design_with_ai/main.dart';

Future<void> _loadFonts() async {
  Future<void> loadFamily(String family, List<String> paths) async {
    final loader = FontLoader(family);
    for (final path in paths) {
      final bytes = await File(path).readAsBytes();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await loadFamily('Montserrat', [
    'assets/fonts/montserrat/Montserrat-Light.ttf',
    'assets/fonts/montserrat/Montserrat-Regular.ttf',
    'assets/fonts/montserrat/Montserrat-Medium.ttf',
    'assets/fonts/montserrat/Montserrat-SemiBold.ttf',
    'assets/fonts/montserrat/Montserrat-Bold.ttf',
    'assets/fonts/montserrat/Montserrat-ExtraBold.ttf',
  ]);
  await loadFamily('IBMPlexSansArabic', [
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Light.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Regular.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Medium.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-SemiBold.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Bold.ttf',
  ]);
  await loadFamily('LibreCaslonText', [
    'assets/fonts/libre_caslon_text/LibreCaslonText-Bold.ttf',
  ]);
}

Future<void> _precacheProductImages(BuildContext context) async {
  const providers = <ImageProvider>[
    ResizeImage(
      AssetImage(ProductDetailsRepoFake.sneakerImage1),
      width: 700,
      height: 440,
    ),
    ResizeImage(
      AssetImage(ProductDetailsRepoFake.similarImage1),
      width: 340,
      height: 280,
    ),
    ResizeImage(
      AssetImage(ProductDetailsRepoFake.similarImage2),
      width: 340,
      height: 280,
    ),
  ];
  for (final provider in providers) {
    await precacheImage(provider, context);
  }
}

void main() {
  setUpAll(_loadFonts);

  testWidgets(
    'ProductDetails viewport goldens at 375x812 base frame (en light, bottom, ar light, en dark)',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(750, 1624);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);

      Future<void> pumpProductDetails({
        required String key,
        required Locale locale,
        required ThemeMode themeMode,
      }) async {
        final router = AppRouter.createRouter(
          initialLocation: AppRoutes.productDetails,
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          StylishApp(
            key: ValueKey(key),
            router: router,
            locale: locale,
            themeMode: themeMode,
          ),
        );
        await tester.runAsync(() async {
          final context = tester.element(find.byType(ProductDetailsView));
          await _precacheProductImages(context);
        });
        await tester.pumpAndSettle();
      }

      await pumpProductDetails(
        key: 'pd-en-light',
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      );
      await expectLater(
        find.byType(ProductDetailsView),
        matchesGoldenFile('goldens/product_details_en_light.png'),
      );

      // Scrolled bottom section (CTAs, Delivery banner, Secondary Actions, Similar To)
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -520),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ProductDetailsView),
        matchesGoldenFile('goldens/product_details_en_light_bottom.png'),
      );

      await pumpProductDetails(
        key: 'pd-ar-light',
        locale: const Locale('ar'),
        themeMode: ThemeMode.light,
      );
      await expectLater(
        find.byType(ProductDetailsView),
        matchesGoldenFile('goldens/product_details_ar_light.png'),
      );

      await pumpProductDetails(
        key: 'pd-en-dark',
        locale: const Locale('en'),
        themeMode: ThemeMode.dark,
      );
      await expectLater(
        find.byType(ProductDetailsView),
        matchesGoldenFile('goldens/product_details_en_dark.png'),
      );
    },
  );

  testWidgets('ProductDetails tablet golden at 800x1280 (en light)', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1280);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.productDetails,
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('pd-tablet-en-light'),
        router: router,
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.runAsync(() async {
      final context = tester.element(find.byType(ProductDetailsView));
      await _precacheProductImages(context);
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(ProductDetailsView),
      matchesGoldenFile('goldens/product_details_tablet_en_light.png'),
    );
  });
}
