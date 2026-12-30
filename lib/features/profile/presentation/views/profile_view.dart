import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../generated/l10n.dart';
import '../../data/repos/profile_repo.dart';
import '../../data/repos/profile_repo_fake.dart';
import '../manager/profile_cubit/profile_cubit.dart';
import '../widgets/profile_view_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, this.profileRepo = const ProfileRepoFake()});

  final ProfileRepo profileRepo;

  void _handleBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.main);
    }
  }

  void _handleChangePassword(BuildContext context) {
    context.push(AppRoutes.forgotPassword);
  }

  void _handleEditPhoto(BuildContext context) {
    final s = S.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(s.profileEditPhotoComingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider<ProfileCubit>(
      create: (_) => ProfileCubit(profileRepo)..loadProfile(),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          bottom: false,
          child: ProfileViewBody(
            onBackPressed: () => _handleBack(context),
            onChangePasswordPressed: () => _handleChangePassword(context),
            onEditPhotoPressed: () => _handleEditPhoto(context),
          ),
        ),
      ),
    );
  }
}
