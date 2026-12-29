import 'package:go_router/go_router.dart';

import '../../features/onboarding/data/repos/onboarding_repo.dart';
import '../../features/onboarding/data/repos/onboarding_repo_fake.dart';
import '../../features/onboarding/presentation/views/onboarding_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import 'app_routes.dart';
import 'page_transitions.dart';

abstract final class AppRouter {
  static GoRouter createRouter({
    String initialLocation = AppRoutes.splash,
    OnboardingRepo onboardingRepo = const OnboardingRepoFake(),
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
            child: OnboardingView(items: onboardingRepo.getOnboardingItems()),
          ),
        ),
      ],
    );
  }
}
