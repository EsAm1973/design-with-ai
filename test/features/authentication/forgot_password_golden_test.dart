import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/features/authentication/presentation/views/forgot_password_view.dart';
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

  testWidgets(
    'ForgotPasswordView golden renders at 375x812 (en light, ar light, en dark)',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(750, 1624);
      tester.view.devicePixelRatio = 2.0;
      tester.view.padding = const FakeViewPadding(top: 88);
      addTearDown(tester.view.reset);

      Future<void> pumpAndVerify({
        required String key,
        required Locale locale,
        required ThemeMode themeMode,
        required String goldenPath,
      }) async {
        final router = AppRouter.createRouter(
          initialLocation: AppRoutes.forgotPassword,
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
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(ForgotPasswordView),
          matchesGoldenFile(goldenPath),
        );
      }

      await pumpAndVerify(
        key: 'forgot-en-light',
        locale: const Locale('en'),
        themeMode: ThemeMode.light,
        goldenPath: 'goldens/forgot_password_en_light.png',
      );
      await pumpAndVerify(
        key: 'forgot-ar-light',
        locale: const Locale('ar'),
        themeMode: ThemeMode.light,
        goldenPath: 'goldens/forgot_password_ar_light.png',
      );
      await pumpAndVerify(
        key: 'forgot-en-dark',
        locale: const Locale('en'),
        themeMode: ThemeMode.dark,
        goldenPath: 'goldens/forgot_password_en_dark.png',
      );
    },
  );
}
