import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/widgets/app_top_bar.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/wishlist/data/repos/wishlist_repo_fake.dart';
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

Future<void> _precacheWishlistImages(BuildContext context) async {
  const providers = <ImageProvider>[
    ResizeImage(AssetImage(AppTopBar.logoMarkAsset), width: 117, height: 93),
    ResizeImage(
      AssetImage(WishlistRepoFake.avatarAsset),
      width: 80,
      height: 80,
    ),
    ResizeImage(
      AssetImage(WishlistRepoFake.productImageAsset),
      width: 340,
      height: 280,
    ),
    ResizeImage(
      AssetImage(WishlistRepoFake.productImageAsset),
      width: 340,
      height: 400,
    ),
  ];
  for (final provider in providers) {
    await precacheImage(provider, context);
  }
}

void main() {
  setUpAll(_loadFonts);

  testWidgets(
    'Wishlist viewport goldens at 375x812 base frame (en light, scrolled, ar light, en dark)',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(750, 1624);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);

      Future<void> pumpWishlist({
        required String key,
        required Locale locale,
        required ThemeMode themeMode,
      }) async {
        final router = AppRouter.createRouter(
          initialLocation: AppRoutes.wishlist,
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
          final context = tester.element(find.byType(MainShellView));
          await _precacheWishlistImages(context);
        });
        await tester.pumpAndSettle();
      }

      await pumpWishlist(
        key: 'wishlist-en-light',
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      );
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/wishlist_en_light.png'),
      );

      // Scrolled mid-grid check
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -560),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/wishlist_en_light_scrolled.png'),
      );

      // Arabic RTL light
      await pumpWishlist(
        key: 'wishlist-ar-light',
        locale: const Locale('ar'),
        themeMode: ThemeMode.light,
      );
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/wishlist_ar_light.png'),
      );

      // English dark
      await pumpWishlist(
        key: 'wishlist-en-dark',
        locale: const Locale('en'),
        themeMode: ThemeMode.dark,
      );
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/wishlist_en_dark.png'),
      );
    },
  );

  testWidgets('Wishlist tablet golden at 800x1280 (en light)', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1280);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.wishlist);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('wishlist-tablet-en-light'),
        router: router,
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.runAsync(() async {
      final context = tester.element(find.byType(MainShellView));
      await _precacheWishlistImages(context);
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(MainShellView),
      matchesGoldenFile('goldens/wishlist_tablet_en_light.png'),
    );
  });
}
