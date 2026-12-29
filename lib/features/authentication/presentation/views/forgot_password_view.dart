import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../generated/l10n.dart';
import '../../data/repos/auth_repo.dart';
import '../../data/repos/auth_repo_fake.dart';
import '../manager/forgot_password_cubit/forgot_password_cubit.dart';
import '../widgets/forgot_password_view_body.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key, this.authRepo = const AuthRepoFake()});

  final AuthRepo authRepo;

  void _handleBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = S.of(context);
    final backgroundColor = theme.brightness == Brightness.light
        ? theme.colorScheme.surface
        : theme.scaffoldBackgroundColor;

    return BlocProvider<ForgotPasswordCubit>(
      create: (_) => ForgotPasswordCubit(authRepo),
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          leading: IconButton(
            tooltip: s.backTooltip,
            icon: const Icon(Icons.arrow_back),
            onPressed: () => _handleBack(context),
          ),
        ),
        body: const SafeArea(top: false, child: ForgotPasswordViewBody()),
      ),
    );
  }
}
