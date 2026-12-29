import 'package:go_router/go_router.dart';

import '../../features/splash/presentation/views/splash_view.dart';
import 'app_routes.dart';
import 'page_transitions.dart';

abstract final class AppRouter {
  static GoRouter createRouter({String initialLocation = AppRoutes.splash}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          pageBuilder: (context, state) =>
              buildFadeSlidePage(state: state, child: const SplashView()),
        ),
      ],
    );
  }
}
