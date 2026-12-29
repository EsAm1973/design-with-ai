# Project structure (feature-first MVVM)

    lib/
      core/
        widgets/     widgets shared across features
        theme/
        utils/
        routing/
        functions/
        errors/
        services/    API, database, platform wrappers
        di/
      features/<feature>/            e.g. splash, onboarding, authentication
        data/
          models/
          repos/                     <f>_repo.dart (abstract), <f>_repo_impl.dart
        presentation/
          manager/<name>_cubit/      <name>_cubit.dart, <name>_state.dart
          views/                     <name>_view.dart
          widgets/                   <name>_view_body.dart and its parts

## Rules
- A view is the screen entry only: Scaffold, app bar, BlocProvider, and the body widget. Example: `SplashView` -> `SplashViewBody`.
- The body is split into small widgets, one public widget per file, all in the feature's `widgets/`. A widget used by 2+ features moves to `core/widgets/`.
- Cubits are the ViewModels and live in `manager/`. No BuildContext or widgets in them. They depend on the abstract repo only.
- Views and widgets never call repos or services.
- UI phase: abstract repo plus `<f>_repo_fake.dart` with sample data, registered in DI. The `_repo_impl.dart` comes with the backend phase.
- Do not invent endpoints, JSON fields or database schemas.
- Add a manager and data folder only when the screen needs state or data.
- In an existing project, keep its folder names and tell the user where they differ.
