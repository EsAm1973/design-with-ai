import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/features/home/data/repos/home_repo_fake.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/home/presentation/widgets/home_app_bar.dart';
import 'package:design_with_ai/features/home/presentation/widgets/home_special_offers_card.dart';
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

Future<void> _precacheHomeImages(BuildContext context) async {
  const providers = <ImageProvider>[
    ResizeImage(AssetImage(HomeAppBar.logoMarkAsset), width: 117, height: 93),
    ResizeImage(AssetImage(HomeRepoFake.avatarAsset), width: 80, height: 80),
    ResizeImage(
      AssetImage(HomeRepoFake.categorySampleAsset),
      width: 168,
      height: 168,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.heroBannerAsset),
      width: 686,
      height: 378,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.dealProductAsset),
      width: 340,
      height: 248,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.specialOffersAsset),
      width: 150,
      height: 120,
    ),
    ResizeImage(
      AssetImage(HomeSpecialOffersCard.badgeAssetPath),
      width: 60,
      height: 60,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.flatHeelsGlitterAsset),
      width: 156,
      height: 312,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.flatHeelsShoesAsset),
      width: 288,
      height: 216,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.trendingProductAsset),
      width: 284,
      height: 200,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.summerSaleAsset),
      width: 686,
      height: 400,
    ),
    ResizeImage(
      AssetImage(HomeRepoFake.sponsoredAsset),
      width: 686,
      height: 584,
    ),
  ];
  for (final provider in providers) {
    await precacheImage(provider, context);
  }
}

void main() {
  setUpAll(_loadFonts);

  testWidgets(
    'Home viewport goldens at 390x844 (en top/mid/bottom, ar light, en dark)',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(780, 1688);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);

      Future<void> pumpHome({
        required String key,
        required Locale locale,
        required ThemeMode themeMode,
      }) async {
        final router = AppRouter.createRouter(initialLocation: AppRoutes.main);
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
          await _precacheHomeImages(context);
        });
        await tester.pumpAndSettle();
      }

      await pumpHome(
        key: 'home-en-light',
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      );
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/home_en_light.png'),
      );

      // Mid sections: Deal cards, Special Offers, Flat & Heels, Trending header
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -680),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/home_en_light_mid.png'),
      );

      // Bottom sections: Trending cards, New Arrivals, Sponsored
      await tester.drag(
        find.byType(CustomScrollView).first,
        const Offset(0, -820),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/home_en_light_bottom.png'),
      );

      // Arabic RTL light
      await pumpHome(
        key: 'home-ar-light',
        locale: const Locale('ar'),
        themeMode: ThemeMode.light,
      );
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/home_ar_light.png'),
      );

      // English dark
      await pumpHome(
        key: 'home-en-dark',
        locale: const Locale('en'),
        themeMode: ThemeMode.dark,
      );
      await expectLater(
        find.byType(MainShellView),
        matchesGoldenFile('goldens/home_en_dark.png'),
      );
    },
  );

  testWidgets('Home tablet golden at 800x1280 (en light)', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1280);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.main);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('home-tablet-en-light'),
        router: router,
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.runAsync(() async {
      final context = tester.element(find.byType(MainShellView));
      await _precacheHomeImages(context);
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(MainShellView),
      matchesGoldenFile('goldens/home_tablet_en_light.png'),
    );
  });
}
