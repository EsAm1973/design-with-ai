import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_status_views.dart';
import '../../../../generated/l10n.dart';
import '../manager/profile_cubit/profile_cubit.dart';
import '../manager/profile_cubit/profile_state.dart';
import 'profile_app_bar.dart';
import 'profile_avatar_section.dart';
import 'profile_form.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({
    super.key,
    required this.onBackPressed,
    required this.onChangePasswordPressed,
    required this.onEditPhotoPressed,
  });

  static const double _maxContentWidth = 600;

  final VoidCallback onBackPressed;
  final VoidCallback onChangePasswordPressed;
  final VoidCallback onEditPhotoPressed;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status &&
          curr.status == ProfileStatus.saveSuccess,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(s.profileSaveSuccessMessage)));
      },
      builder: (context, state) {
        final appBar = ProfileAppBar(
          title: s.profileTitle,
          onBackPressed: onBackPressed,
        );

        if (state.status == ProfileStatus.initial ||
            state.status == ProfileStatus.loading) {
          return Column(
            children: [
              appBar,
              Expanded(child: AppLoadingView(label: s.profileLoadingLabel)),
            ],
          );
        }

        if (state.status == ProfileStatus.loadError) {
          return Column(
            children: [
              appBar,
              Expanded(
                child: AppFeedbackView(
                  icon: Icons.error_outline_rounded,
                  message: s.profileLoadErrorMessage,
                  actionLabel: s.homeRetryButton,
                  onActionPressed: () =>
                      context.read<ProfileCubit>().loadProfile(),
                ),
              ),
            ],
          );
        }

        final profile = state.profile;
        if (state.status == ProfileStatus.empty || profile == null) {
          return Column(
            children: [
              appBar,
              Expanded(
                child: AppFeedbackView(
                  icon: Icons.person_outline_rounded,
                  message: s.profileEmptyMessage,
                  actionLabel: s.homeRetryButton,
                  onActionPressed: () =>
                      context.read<ProfileCubit>().loadProfile(),
                ),
              ),
            ],
          );
        }

        final bottomPadding = 32.h + MediaQuery.paddingOf(context).bottom;

        return Column(
          children: [
            appBar,
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final horizontalPadding = constraints.maxWidth >= 600
                      ? 32.0
                      : 24.w;

                  return SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsetsDirectional.fromSTEB(
                      horizontalPadding,
                      19.h,
                      horizontalPadding,
                      bottomPadding,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _maxContentWidth,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ProfileAvatarSection(
                              avatarAssetPath: profile.avatarAssetPath,
                              enabled: !state.isSaving,
                              onEditPressed: onEditPhotoPressed,
                            ),
                            SizedBox(height: 30.h),
                            ProfileForm(
                              profile: profile,
                              stateOptions: state.stateOptions,
                              onChangePasswordPressed: onChangePasswordPressed,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
