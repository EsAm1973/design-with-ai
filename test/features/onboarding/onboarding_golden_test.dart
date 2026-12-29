import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/features/onboarding/data/repos/onboarding_repo_fake.dart';
import 'package:design_with_ai/features/onboarding/presentation/views/onboarding_view.dart';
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
}

void main() {
  setUpAll(_loadFonts);

  testWidgets('Onboarding golden renders at 375x812 (en pages 1-3 and ar)', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(750, 1624);
    tester.view.devicePixelRatio = 2.0;
    tester.view.padding = const FakeViewPadding(top: 88);
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.onboarding,
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(
        router: router,
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.runAsync(() async {
      final context = tester.element(find.byType(OnboardingView));
      for (final item in const OnboardingRepoFake().getOnboardingItems()) {
        await precacheImage(
          ResizeImage(
            AssetImage(item.imagePath),
            width: item.cacheWidth,
            height: item.cacheHeight,
          ),
          context,
        );
      }
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(OnboardingView),
      matchesGoldenFile('goldens/onboarding_en_page1.png'),
    );

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(OnboardingView),
      matchesGoldenFile('goldens/onboarding_en_page2.png'),
    );

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(OnboardingView),
      matchesGoldenFile('goldens/onboarding_en_page3.png'),
    );

    // Arabic RTL render on page 1
    final arRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.onboarding,
    );
    addTearDown(arRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('ar-page1'),
        router: arRouter,
        locale: const Locale('ar'),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(OnboardingView),
      matchesGoldenFile('goldens/onboarding_ar_page1.png'),
    );
  });
}
