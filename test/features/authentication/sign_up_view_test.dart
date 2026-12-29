import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/widgets/app_primary_button.dart';
import 'package:design_with_ai/core/widgets/app_text_field.dart';
import 'package:design_with_ai/core/widgets/auth_error_banner.dart';
import 'package:design_with_ai/core/widgets/social_auth_button.dart';
import 'package:design_with_ai/features/home/presentation/views/home_view.dart';
import 'package:design_with_ai/features/home/presentation/views/main_shell_view.dart';
import 'package:design_with_ai/features/authentication/data/models/auth_user_model.dart';
import 'package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/login_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart';
import 'package:design_with_ai/features/authentication/presentation/views/login_view.dart';
import 'package:design_with_ai/features/authentication/presentation/views/sign_up_view.dart';
import 'package:design_with_ai/main.dart';

class _DelayedControllableSignUpRepo implements AuthRepo {
  int callCount = 0;
  final Completer<AuthUserModel> completer = Completer<AuthUserModel>();

  @override
  Future<AuthUserModel> login(LoginRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) {
    callCount++;
    return completer.future;
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) {
    throw UnimplementedError();
  }
}

void main() {
  testWidgets(
    'validates fields, re-validates confirm password when password changes, toggles eyes, and shows account-exists error',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.signUp,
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

      expect(find.byType(SignUpView), findsOneWidget);
      expect(find.byType(AppTextField), findsNWidgets(3));
      expect(find.byType(SocialAuthButton), findsNWidgets(3));

      // Empty submit triggers all required errors
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.text('Username or email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
      expect(find.text('Please confirm your password'), findsOneWidget);

      // Matching passwords initially valid, then changing password re-validates confirm password
      await tester.enterText(
        find.byType(AppTextField).at(0),
        AuthRepoFake.existingTestIdentifier,
      );
      await tester.enterText(find.byType(AppTextField).at(1), 'password123');
      await tester.enterText(find.byType(AppTextField).at(2), 'password123');
      await tester.pump();
      expect(find.text('Passwords do not match'), findsNothing);

      // Changing password immediately invalidates confirm password
      await tester.enterText(find.byType(AppTextField).at(1), 'password1234');
      await tester.pump();
      expect(find.text('Passwords do not match'), findsOneWidget);

      // Changing password back to match clears confirm password error immediately
      await tester.enterText(find.byType(AppTextField).at(1), 'password123');
      await tester.pump();
      expect(find.text('Passwords do not match'), findsNothing);

      // Visibility toggles work independently
      final passwordBefore = tester.widget<AppTextField>(
        find.byType(AppTextField).at(1),
      );
      final confirmBefore = tester.widget<AppTextField>(
        find.byType(AppTextField).at(2),
      );
      expect(passwordBefore.obscureText, isTrue);
      expect(confirmBefore.obscureText, isTrue);

      await tester.tap(find.byTooltip('Show password').first);
      await tester.pump();
      expect(
        tester
            .widget<AppTextField>(find.byType(AppTextField).at(1))
            .obscureText,
        isFalse,
      );
      expect(
        tester
            .widget<AppTextField>(find.byType(AppTextField).at(2))
            .obscureText,
        isTrue,
      );

      await tester.tap(find.byTooltip('Show password').first);
      await tester.pump();
      expect(
        tester
            .widget<AppTextField>(find.byType(AppTextField).at(2))
            .obscureText,
        isFalse,
      );

      // Submit with existing account -> shows accountAlreadyExists banner
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.byType(AuthErrorBanner), findsOneWidget);
      expect(
        find.text('An account with this email or username already exists.'),
        findsOneWidget,
      );

      // Editing an input clears the error banner
      await tester.enterText(
        find.byType(AppTextField).at(0),
        'fresh@example.com',
      );
      await tester.pump();
      expect(find.byType(AuthErrorBanner), findsNothing);
    },
  );

  testWidgets(
    'shows loading state, prevents double submit, and navigates to Home placeholder on success',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = _DelayedControllableSignUpRepo();
      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.signUp,
        authRepo: repo,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(AppTextField).at(0), 'newuser');
      await tester.enterText(find.byType(AppTextField).at(1), 'secret123');
      await tester.enterText(find.byType(AppTextField).at(2), 'secret123');

      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();
      expect(repo.callCount, 1);

      repo.completer.complete(
        const AuthUserModel(
          id: '2',
          username: 'newuser',
          email: 'newuser@stylish.app',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(MainShellView), findsOneWidget);
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
    },
  );

  testWidgets(
    'switches between Login and Sign Up repeatedly without stacking routes',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(initialLocation: AppRoutes.signUp);
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.byType(SignUpView), findsOneWidget);
      expect(router.canPop(), isFalse);

      for (var i = 0; i < 3; i++) {
        await tester.tap(find.text('Login'));
        await tester.pumpAndSettle();
        expect(find.byType(LoginView), findsOneWidget);
        expect(router.canPop(), isFalse);

        await tester.tap(find.text('Sign Up'));
        await tester.pumpAndSettle();
        expect(find.byType(SignUpView), findsOneWidget);
        expect(router.canPop(), isFalse);
      }
    },
  );

  testWidgets(
    'SignUpView renders without overflow across sizes, locales, themes, and text scales',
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
              initialLocation: AppRoutes.signUp,
            );

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('signup-$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(SignUpView), findsOneWidget);
            expect(tester.takeException(), isNull);

            for (final element in find.byType(SocialAuthButton).evaluate()) {
              final box = element.renderObject! as RenderBox;
              expect(box.size.width, greaterThanOrEqualTo(48));
              expect(box.size.height, greaterThanOrEqualTo(48));
            }

            router.dispose();
          }
        }
      }
    },
  );
}
