---
name: flutter-routing
description: Set up or extend navigation with go_router - route constants, AppRouter, auth redirect, page transitions, placeholder screen. Use whenever adding a screen, route, deep link, guard or transition in a Flutter project.
---

# Routing with go_router

Follow AGENTS.md. Plan first (routes, args, guards, files), then wait for approval.
The snippets show the style. Adapt names and imports to the project, and use the same material library it already uses. Ask before adding go_router.

## Files, in `lib/core/routing/`
`app_routes.dart`, `app_router.dart`, `page_transitions.dart`, `placeholder_details_view.dart`

## Rules
- Add routes only for screens that exist or were requested.
- Required data goes in path or query parameters. `extra` is optional; screens must work without it (deep links).
- No parsing in route builders; put it in the args class (`XArgs.fromState(state)`).
- Auth redirect is a pure function with unit tests. `refreshListenable` reruns it on login/logout. Omit both if the app has no auth yet.
- Transitions are named by what they do and respect RTL.
- Back: pop if possible, otherwise go to the main route.
- Colors and text from the theme; strings from `S.of(context)`.

## app_routes.dart
```dart
abstract class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String main = '/main';
  static const String orderDetails = '/orderDetails/:id';

  static String orderDetailsPath(String id) =>
      '/orderDetails/${Uri.encodeComponent(id)}';
}
```

## app_router.dart
```dart
abstract class AppRouter {
  static const Set<String> _publicRoutes = {AppRoutes.splash, AppRoutes.login};

  static String? authRedirect({
    required String location,
    required bool isLoggedIn,
  }) {
    if (location == AppRoutes.splash) return null;
    if (!isLoggedIn) {
      return _publicRoutes.contains(location) ? null : AppRoutes.login;
    }
    return location == AppRoutes.login ? AppRoutes.main : null;
  }

  static GoRouter createRouter({
    required bool Function() isLoggedIn,
    Listenable? authChanges,
    String initialLocation = AppRoutes.splash,
  }) {
    return GoRouter(
      initialLocation: initialLocation,
      refreshListenable: authChanges,
      redirect: (context, state) => authRedirect(
        location: state.matchedLocation,
        isLoggedIn: isLoggedIn(),
      ),
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          pageBuilder: (context, state) =>
              buildSlidePage(state: state, child: const SplashView()),
        ),
      ],
    );
  }
}
```
Create the router once (DI or app root), never inside `build`.

## page_transitions.dart
```dart
CustomTransitionPage<T> buildSlidePage<T>({
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 250),
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    name: state.fullPath,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final position = Tween<Offset>(
        begin: Offset(isRtl ? -1 : 1, 0),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(animation);
      return SlideTransition(position: position, child: child);
    },
  );
}
```
`buildFadeSlidePage` is the same with a `FadeTransition` around a small upward slide (`Offset(0, 0.05)`, 400 ms).

## placeholder_details_view.dart
A `StatelessWidget` taking `title` and optional `entityId`: app bar with back button, centered icon in a tinted circle, "coming soon" title, message, and the id. Sizes with ScreenUtil, text with AppTextStyles, colors from `Theme.of(context).colorScheme`.

## Finish
`flutter analyze` clean, redirect tests pass, run `graphify update .`
