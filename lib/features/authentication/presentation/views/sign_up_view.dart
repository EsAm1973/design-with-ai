import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repos/auth_repo.dart';
import '../../data/repos/auth_repo_fake.dart';
import '../manager/sign_up_cubit/sign_up_cubit.dart';
import '../widgets/sign_up_view_body.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key, this.authRepo = const AuthRepoFake()});

  final AuthRepo authRepo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = theme.brightness == Brightness.light
        ? theme.colorScheme.surface
        : theme.scaffoldBackgroundColor;

    return BlocProvider<SignUpCubit>(
      create: (_) => SignUpCubit(authRepo),
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: const SafeArea(child: SignUpViewBody()),
      ),
    );
  }
}
