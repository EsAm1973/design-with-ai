import 'dart:io';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/features/profile/data/repos/profile_repo_fake.dart';
import 'package:design_with_ai/features/profile/presentation/views/profile_view.dart';
import 'package:design_with_ai/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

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

Future<void> _precacheAvatar(BuildContext context) async {
  await precacheImage(
    const ResizeImage(
      AssetImage(ProfileRepoFake.defaultAvatarAsset),
      width: 288,
      height: 288,
    ),
    context,
  );
}

void main() {
  setUpAll(_loadFonts);

  testWidgets(
    'Profile viewport goldens at 375x812 base frame (en light, bottom, ar light, en dark)',
    (WidgetTester tester) async {
      addTearDown(tester.view.reset);
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(375, 812);

      // English light top
      final enRouter = AppRouter.createRouter(
        initialLocation: AppRoutes.profile,
        profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
      );
      addTearDown(enRouter.dispose);
      await tester.pumpWidget(
        StylishApp(
          key: const ValueKey('profile-en-light'),
          router: enRouter,
          locale: const Locale('en'),
          themeMode: ThemeMode.light,
        ),
      );
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => _precacheAvatar(tester.element(find.byType(ProfileView))),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ProfileView),
        matchesGoldenFile('goldens/profile_en_light.png'),
      );

      // English light bottom (scrolled to Bank details & Save)
      final scrollView = find.byType(SingleChildScrollView).first;
      await tester.drag(scrollView, const Offset(0, -1200));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ProfileView),
        matchesGoldenFile('goldens/profile_en_light_bottom.png'),
      );

      // Arabic RTL light
      final arRouter = AppRouter.createRouter(
        initialLocation: AppRoutes.profile,
        profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
      );
      addTearDown(arRouter.dispose);
      await tester.pumpWidget(
        StylishApp(
          key: const ValueKey('profile-ar-light'),
          router: arRouter,
          locale: const Locale('ar'),
          themeMode: ThemeMode.light,
        ),
      );
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => _precacheAvatar(tester.element(find.byType(ProfileView))),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ProfileView),
        matchesGoldenFile('goldens/profile_ar_light.png'),
      );

      // English dark
      final darkRouter = AppRouter.createRouter(
        initialLocation: AppRoutes.profile,
        profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
      );
      addTearDown(darkRouter.dispose);
      await tester.pumpWidget(
        StylishApp(
          key: const ValueKey('profile-en-dark'),
          router: darkRouter,
          locale: const Locale('en'),
          themeMode: ThemeMode.dark,
        ),
      );
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => _precacheAvatar(tester.element(find.byType(ProfileView))),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(ProfileView),
        matchesGoldenFile('goldens/profile_en_dark.png'),
      );
    },
  );

  testWidgets('Profile tablet golden at 800x1280 (en light)', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(800, 1280);

    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.profile,
      profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('profile-tablet'),
        router: router,
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(
      () => _precacheAvatar(tester.element(find.byType(ProfileView))),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(ProfileView),
      matchesGoldenFile('goldens/profile_tablet_en_light.png'),
    );
  });
}
