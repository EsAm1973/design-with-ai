import 'package:go_router/go_router.dart';

import '../../features/authentication/data/repos/auth_repo.dart';
import '../../features/authentication/data/repos/auth_repo_fake.dart';
import '../../features/authentication/presentation/views/forgot_password_view.dart';
import '../../features/authentication/presentation/views/login_view.dart';
import '../../features/authentication/presentation/views/sign_up_view.dart';
import '../../features/onboarding/data/repos/onboarding_repo.dart';
import '../../features/onboarding/data/repos/onboarding_repo_fake.dart';
import '../../features/onboarding/presentation/views/onboarding_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import '../../features/welcome/presentation/views/welcome_view.dart';
import '../../generated/l10n.dart';
import 'app_routes.dart';
import 'page_transitions.dart';
import 'placeholder_details_view.dart';

abstract final class AppRouter {
  static GoRouter createRouter({
    String initialLocation = AppRoutes.splash,
    OnboardingRepo onboardingRepo = const OnboardingRepoFake(),
    AuthRepo authRepo = const AuthRepoFake(),
    Duration splashDuration = const Duration(seconds: 2),
  }) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          pageBuilder: (context, state) => buildFadeSlidePage(
            state: state,
            child: SplashView(splashDuration: splashDuration),
          ),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          pageBuilder: (context, state) => buildFadeSlidePage(
            state: state,
            child: OnboardingView(
              items: onboardingRepo.getOnboardingItems(),
              onSkip: () => context.go(AppRoutes.login),
              onGetStarted: () => context.go(AppRoutes.login),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.login,
          pageBuilder: (context, state) => buildFadeSlidePage(
            state: state,
            child: LoginView(authRepo: authRepo),
          ),
        ),
        GoRoute(
          path: AppRoutes.forgotPassword,
          pageBuilder: (context, state) => buildSlidePage(
            state: state,
            child: ForgotPasswordView(authRepo: authRepo),
          ),
        ),
        GoRoute(
          path: AppRoutes.signUp,
          pageBuilder: (context, state) => buildFadeSlidePage(
            state: state,
            child: SignUpView(authRepo: authRepo),
          ),
        ),
        GoRoute(
          path: AppRoutes.welcome,
          pageBuilder: (context, state) => buildFadeSlidePage(
            state: state,
            child: WelcomeView(onGetStarted: () => context.go(AppRoutes.main)),
          ),
        ),
        GoRoute(
          path: AppRoutes.main,
          pageBuilder: (context, state) => buildFadeSlidePage(
            state: state,
            child: PlaceholderDetailsView(title: S.of(context).homeTitle),
          ),
        ),
      ],
    );
  }
}
