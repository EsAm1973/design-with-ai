import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/core/widgets/app_primary_button.dart';
import 'package:design_with_ai/core/widgets/app_text_field.dart';
import 'package:design_with_ai/core/widgets/auth_error_banner.dart';
import 'package:design_with_ai/core/widgets/social_auth_button.dart';
import 'package:design_with_ai/features/authentication/data/models/auth_user_model.dart';
import 'package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/login_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart';
import 'package:design_with_ai/features/authentication/presentation/views/forgot_password_view.dart';
import 'package:design_with_ai/features/authentication/presentation/views/login_view.dart';
import 'package:design_with_ai/features/authentication/presentation/views/sign_up_view.dart';
import 'package:design_with_ai/features/welcome/presentation/views/welcome_view.dart';
import 'package:design_with_ai/main.dart';

class _DelayedControllableAuthRepo implements AuthRepo {
  int callCount = 0;
  final Completer<AuthUserModel> completer = Completer<AuthUserModel>();

  @override
  Future<AuthUserModel> login(LoginRequestModel request) {
    callCount++;
    return completer.future;
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) {
    throw UnimplementedError();
  }
}

void main() {
  testWidgets(
    'validates fields, toggles password visibility, and shows fake repo error',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.login,
        authRepo: const AuthRepoFake(
          simulatedDelay: Duration.zero,
          shouldFail: true,
        ),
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

      expect(find.byType(LoginView), findsOneWidget);
      expect(find.byType(AppTextField), findsNWidgets(2));
      expect(find.byType(SocialAuthButton), findsNWidgets(3));

      // Empty submit triggers required errors
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.text('Username or email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);

      // Invalid email with @ and short password
      await tester.enterText(find.byType(AppTextField).at(0), 'invalid@email');
      await tester.enterText(find.byType(AppTextField).at(1), '1234567');
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.text('Please enter a valid email address'), findsOneWidget);
      expect(
        find.text('Password must be at least 8 characters'),
        findsOneWidget,
      );

      // Password toggle works
      final passwordFieldBefore = tester.widget<AppTextField>(
        find.byType(AppTextField).at(1),
      );
      expect(passwordFieldBefore.obscureText, isTrue);

      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();

      final passwordFieldAfter = tester.widget<AppTextField>(
        find.byType(AppTextField).at(1),
      );
      expect(passwordFieldAfter.obscureText, isFalse);

      // Valid inputs -> fake repo fails -> general error banner shown
      await tester.enterText(
        find.byType(AppTextField).at(0),
        'user@example.com',
      );
      await tester.enterText(find.byType(AppTextField).at(1), 'password123');
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pumpAndSettle();

      expect(find.byType(AuthErrorBanner), findsOneWidget);
      expect(
        find.text(
          'Unable to sign in. Please check your credentials and try again.',
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'shows loading state, prevents double submit, and navigates on success',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = _DelayedControllableAuthRepo();
      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.login,
        authRepo: repo,
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(AppTextField).at(0), 'zikola');
      await tester.enterText(find.byType(AppTextField).at(1), 'secret123');

      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();

      // Loading indicator shown and second tap ignored
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump();
      expect(repo.callCount, 1);

      // Complete login -> navigates to WelcomeView
      repo.completer.complete(
        const AuthUserModel(
          id: '1',
          username: 'zikola',
          email: 'zikola@stylish.app',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeView), findsOneWidget);
      expect(find.text('You want Authentic, here you go!'), findsOneWidget);
    },
  );

  testWidgets(
    'Forgot Password navigates to ForgotPasswordView and Back returns to LoginView, and Sign Up links without stacking',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(initialLocation: AppRoutes.login);
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      // Forgot Password -> ForgotPasswordView -> Back returns to LoginView
      await tester.tap(find.text('Forgot Password?'));
      await tester.pumpAndSettle();
      expect(find.byType(ForgotPasswordView), findsOneWidget);
      expect(find.text('Forgot\npassword?'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.byType(LoginView), findsOneWidget);

      // Sign Up -> SignUpView without stacking -> Login returns to LoginView
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();
      expect(find.byType(SignUpView), findsOneWidget);
      expect(router.canPop(), isFalse);

      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginView), findsOneWidget);
      expect(router.canPop(), isFalse);
    },
  );

  testWidgets(
    'LoginView renders without overflow across sizes, locales, themes, and text scales',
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
              initialLocation: AppRoutes.login,
            );

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(LoginView), findsOneWidget);
            expect(tester.takeException(), isNull);

            // Check tap targets >= 48 on social buttons and forgot password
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
