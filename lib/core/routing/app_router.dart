import 'package:go_router/go_router.dart';

import '../../features/authentication/data/repos/auth_repo.dart';
import '../../features/authentication/data/repos/auth_repo_fake.dart';
import '../../features/authentication/presentation/views/forgot_password_view.dart';
import '../../features/authentication/presentation/views/login_view.dart';
import '../../features/authentication/presentation/views/sign_up_view.dart';
import '../../features/home/data/repos/home_repo.dart';
import '../../features/home/data/repos/home_repo_fake.dart';
import '../../features/home/presentation/views/home_view.dart';
import '../../features/home/presentation/views/main_shell_view.dart';
import '../../features/onboarding/data/repos/onboarding_repo.dart';
import '../../features/onboarding/data/repos/onboarding_repo_fake.dart';
import '../../features/onboarding/presentation/views/onboarding_view.dart';
import '../../features/product_details/data/repos/product_details_repo.dart';
import '../../features/product_details/data/repos/product_details_repo_fake.dart';
import '../../features/product_details/presentation/views/product_details_view.dart';
import '../../features/profile/data/repos/profile_repo.dart';
import '../../features/profile/data/repos/profile_repo_fake.dart';
import '../../features/profile/presentation/views/profile_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';
import '../../features/welcome/presentation/views/welcome_view.dart';
import '../../features/wishlist/data/repos/wishlist_repo.dart';
import '../../features/wishlist/data/repos/wishlist_repo_fake.dart';
import '../../features/wishlist/presentation/views/wishlist_view.dart';
import '../../generated/l10n.dart';
import 'app_routes.dart';
import 'page_transitions.dart';
import 'placeholder_details_view.dart';

abstract final class AppRouter {
  static GoRouter createRouter({
    String initialLocation = AppRoutes.splash,
    OnboardingRepo onboardingRepo = const OnboardingRepoFake(),
    AuthRepo authRepo = const AuthRepoFake(),
    HomeRepo homeRepo = const HomeRepoFake(),
    WishlistRepo wishlistRepo = const WishlistRepoFake(),
    ProductDetailsRepo productDetailsRepo = const ProductDetailsRepoFake(),
    ProfileRepo profileRepo = const ProfileRepoFake(),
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
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) =>
              MainShellView(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.main,
                  pageBuilder: (context, state) => buildFadeSlidePage(
                    state: state,
                    child: HomeView(homeRepo: homeRepo),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.wishlist,
                  pageBuilder: (context, state) => buildFadeSlidePage(
                    state: state,
                    child: WishlistView(wishlistRepo: wishlistRepo),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.cart,
                  pageBuilder: (context, state) => buildFadeSlidePage(
                    state: state,
                    child: PlaceholderDetailsView(
                      title: S.of(context).navCart,
                      showBackButton: false,
                    ),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.search,
                  pageBuilder: (context, state) => buildFadeSlidePage(
                    state: state,
                    child: PlaceholderDetailsView(
                      title: S.of(context).navSearch,
                      showBackButton: false,
                    ),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.settings,
                  pageBuilder: (context, state) => buildFadeSlidePage(
                    state: state,
                    child: PlaceholderDetailsView(
                      title: S.of(context).navSetting,
                      showBackButton: false,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.productDetails,
          pageBuilder: (context, state) {
            final productId = state.uri.queryParameters['id'];
            return buildSlidePage(
              state: state,
              child: ProductDetailsView(
                productId: productId,
                productDetailsRepo: productDetailsRepo,
              ),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.profile,
          pageBuilder: (context, state) => buildSlidePage(
            state: state,
            child: ProfileView(profileRepo: profileRepo),
          ),
        ),
        GoRoute(
          path: AppRoutes.details,
          pageBuilder: (context, state) {
            final title =
                state.uri.queryParameters['title'] ??
                S.of(context).comingSoonTitle;
            final entityId = state.uri.queryParameters['id'];
            return buildSlidePage(
              state: state,
              child: PlaceholderDetailsView(title: title, entityId: entityId),
            );
          },
        ),
      ],
    );
  }
}
