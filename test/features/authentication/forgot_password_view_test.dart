import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/widgets/app_auth_header.dart';
import 'package:design_with_ai/core/widgets/app_primary_button.dart';
import 'package:design_with_ai/core/widgets/app_text_field.dart';
import 'package:design_with_ai/core/widgets/auth_error_banner.dart';
import 'package:design_with_ai/features/authentication/data/models/auth_user_model.dart';
import 'package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/login_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart';
import 'package:design_with_ai/features/authentication/presentation/views/forgot_password_view.dart';
import 'package:design_with_ai/features/authentication/presentation/views/login_view.dart';
import 'package:design_with_ai/features/authentication/presentation/widgets/forgot_password_success_banner.dart';
import 'package:design_with_ai/main.dart';

class _DelayedControllableForgotPasswordRepo implements AuthRepo {
  int callCount = 0;
  final Completer<void> completer = Completer<void>();

  @override
  Future<AuthUserModel> login(LoginRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) {
    callCount++;
    return completer.future;
  }
}

void main() {
  testWidgets(
    'validates required and email format, shows error from fake repo, and clears feedback on edit',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.forgotPassword,
        authRepo: const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(
          router: router,
          locale: const Locale('en'),
          themeMode: ThemeMode.light,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordView), findsOneWidget);
      expect(find.byType(AppAuthHeader), findsOneWidget);
      expect(find.byType(AppTextField), findsOneWidget);
      expect(find.byType(AppPrimaryButton), findsOneWidget);

      // Empty submit triggers required error
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();
      expect(find.text('Email address is required'), findsOneWidget);

      // Invalid email format (including plain username without @)
      await tester.enterText(find.byType(AppTextField), 'notanemail');
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();
      expect(find.text('Please enter a valid email address'), findsOneWidget);

      // Failing fake repo email triggers general error banner
      await tester.enterText(
        find.byType(AppTextField),
        AuthRepoFake.failingTestIdentifier,
      );
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.byType(AuthErrorBanner), findsOneWidget);
      expect(
        find.text('Unable to send reset instructions. Please try again.'),
        findsOneWidget,
      );

      // Editing clears error banner
      await tester.enterText(find.byType(AppTextField), 'user@example.com');
      await tester.pump();
      expect(find.byType(AuthErrorBanner), findsNothing);
    },
  );

  testWidgets(
    'shows loading state, blocks double submit, and shows non-enumerating success message',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = _DelayedControllableForgotPasswordRepo();
      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.forgotPassword,
        authRepo: repo,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(AppTextField), 'user@example.com');
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();
      expect(repo.callCount, 1);

      repo.completer.complete();
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordSuccessBanner), findsOneWidget);
      expect(
        find.text(
          'If this email is registered, you will receive a reset link.',
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Back returns to LoginView even when opened directly on forgot-password route',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.forgotPassword,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('ar')),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordView), findsOneWidget);
      expect(router.canPop(), isFalse);

      // Email field stays LTR when typing inside Arabic RTL UI
      await tester.enterText(find.byType(AppTextField), 'user@example.com');
      await tester.pump();
      final field = tester.widget<AppTextField>(find.byType(AppTextField));
      expect(field.textDirection, TextDirection.ltr);

      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.byType(LoginView), findsOneWidget);
    },
  );

  testWidgets(
    'ForgotPasswordView renders without overflow across sizes, locales, themes, and text scales',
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
              initialLocation: AppRoutes.forgotPassword,
            );

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('forgot-$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(ForgotPasswordView), findsOneWidget);
            expect(tester.takeException(), isNull);

            final backBox =
                tester.renderObject(find.byType(IconButton)) as RenderBox;
            expect(backBox.size.width, greaterThanOrEqualTo(48));
            expect(backBox.size.height, greaterThanOrEqualTo(48));

            router.dispose();
          }
        }
      }
    },
  );
}
