import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repos/auth_repo.dart';
import '../../data/repos/auth_repo_fake.dart';
import '../manager/login_cubit/login_cubit.dart';
import '../widgets/login_view_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key, this.authRepo = const AuthRepoFake()});

  final AuthRepo authRepo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = theme.brightness == Brightness.light
        ? theme.colorScheme.surface
        : theme.scaffoldBackgroundColor;

    return BlocProvider<LoginCubit>(
      create: (_) => LoginCubit(authRepo),
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: const SafeArea(child: LoginViewBody()),
      ),
    );
  }
}
