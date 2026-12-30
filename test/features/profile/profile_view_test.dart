import 'package:design_with_ai/core/routing/app_router.dart';
import 'package:design_with_ai/core/routing/app_routes.dart';
import 'package:design_with_ai/features/authentication/presentation/views/forgot_password_view.dart';
import 'package:design_with_ai/features/profile/data/models/user_profile_model.dart';
import 'package:design_with_ai/features/profile/data/repos/profile_repo.dart';
import 'package:design_with_ai/features/profile/data/repos/profile_repo_fake.dart';
import 'package:design_with_ai/features/profile/presentation/views/profile_view.dart';
import 'package:design_with_ai/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _ErrorProfileRepo extends ProfileRepo {
  const _ErrorProfileRepo({this.failSave = false});

  final bool failSave;

  @override
  Future<UserProfileModel?> fetchProfile() async {
    if (!failSave) throw Exception('load error');
    return ProfileRepoFake.sampleProfile;
  }

  @override
  List<String> getStateOptions() => const ['N1 2LL', 'Greater London'];

  @override
  Future<UserProfileModel> saveProfile(UserProfileModel profile) async {
    if (failSave) throw Exception('save error');
    return profile;
  }
}

void main() {
  testWidgets(
    'ProfileView renders without overflow across sizes, locales, themes, and text scales',
    (WidgetTester tester) async {
      addTearDown(tester.view.reset);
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
              initialLocation: AppRoutes.profile,
              profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
            );
            addTearDown(router.dispose);

            await tester.pumpWidget(
              StylishApp(
                key: ValueKey('profile-$size-$locale-$scale'),
                router: router,
                locale: locale,
                themeMode: scale == 1.0 ? ThemeMode.light : ThemeMode.dark,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.byType(ProfileView), findsOneWidget);
            expect(tester.takeException(), isNull);

            final scrollable = find.byType(SingleChildScrollView).first;
            await tester.drag(scrollable, const Offset(0, -1000));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
        }
      }
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    },
  );

  testWidgets(
    'ProfileView uses Profile title, shows snackbar on avatar edit and save, and navigates to ForgotPassword',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.createRouter(
        initialLocation: AppRoutes.profile,
        profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        StylishApp(router: router, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Checkout'), findsNothing);
      expect(find.text('aashifa@gmail.com'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Edit profile photo'));
      await tester.pumpAndSettle();
      expect(find.text('Profile photo upload is coming soon.'), findsOneWidget);

      final scaffoldContext = tester.element(find.byType(ProfileView));
      ScaffoldMessenger.of(scaffoldContext).hideCurrentSnackBar();
      await tester.pumpAndSettle();

      final saveButton = find.text('Save');
      await tester.ensureVisible(saveButton);
      await tester.pumpAndSettle();
      await tester.tap(saveButton);
      await tester.pumpAndSettle();
      expect(find.text('Profile saved successfully.'), findsOneWidget);

      ScaffoldMessenger.of(scaffoldContext).hideCurrentSnackBar();
      await tester.pumpAndSettle();

      final changePassword = find.text('Change Password');
      await tester.ensureVisible(changePassword);
      await tester.pumpAndSettle();
      await tester.tap(changePassword);
      await tester.pumpAndSettle();
      expect(find.byType(ForgotPasswordView), findsOneWidget);
    },
  );

  testWidgets('ProfileView validates email and required fields on save', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(
      initialLocation: AppRoutes.profile,
      profileRepo: const ProfileRepoFake(saveDelay: Duration.zero),
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'bad-email');
    final saveButton = find.text('Save');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Please enter a valid email address'), findsOneWidget);
  });

  testWidgets('ProfileView shows load error and save error banner', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final loadErrorRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.profile,
      profileRepo: const _ErrorProfileRepo(),
    );
    addTearDown(loadErrorRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('load-error'),
        router: loadErrorRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Could not load your profile. Please try again.'),
      findsOneWidget,
    );

    final saveErrorRouter = AppRouter.createRouter(
      initialLocation: AppRoutes.profile,
      profileRepo: const _ErrorProfileRepo(failSave: true),
    );
    addTearDown(saveErrorRouter.dispose);

    await tester.pumpWidget(
      StylishApp(
        key: const ValueKey('save-error'),
        router: saveErrorRouter,
        locale: const Locale('en'),
      ),
    );
    await tester.pumpAndSettle();

    final saveButton = find.text('Save');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(
      find.text('Could not save your profile. Please try again.'),
      findsOneWidget,
    );
  });

  testWidgets('Home avatar navigates to ProfileView', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = AppRouter.createRouter(initialLocation: AppRoutes.main);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      StylishApp(router: router, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Profile'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileView), findsOneWidget);
  });
}
