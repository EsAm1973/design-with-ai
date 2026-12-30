import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/user_profile_model.dart';
import '../../../data/repos/profile_repo.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repo) : super(const ProfileState());

  final ProfileRepo _repo;

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading, fieldErrors: const {}));
    try {
      final profile = await _repo.fetchProfile();
      if (isClosed) return;

      if (profile == null) {
        emit(const ProfileState(status: ProfileStatus.empty));
        return;
      }

      final options = List<String>.from(_repo.getStateOptions());
      if (profile.state.isNotEmpty && !options.contains(profile.state)) {
        options.insert(0, profile.state);
      }

      emit(
        ProfileState(
          status: ProfileStatus.loaded,
          profile: profile,
          stateOptions: options,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(const ProfileState(status: ProfileStatus.loadError));
    }
  }

  Future<void> saveProfile(UserProfileModel updatedProfile) async {
    if (state.isSaving) return;

    emit(
      state.copyWith(
        status: ProfileStatus.saving,
        profile: updatedProfile,
        fieldErrors: const {},
      ),
    );
    try {
      final saved = await _repo.saveProfile(updatedProfile);
      if (isClosed) return;

      emit(
        state.copyWith(
          status: ProfileStatus.saveSuccess,
          profile: saved,
          fieldErrors: const {},
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(status: ProfileStatus.saveError));
    }
  }

  void clearFeedback() {
    if (state.status == ProfileStatus.saveSuccess ||
        state.status == ProfileStatus.saveError ||
        state.fieldErrors.isNotEmpty) {
      emit(state.copyWith(status: ProfileStatus.loaded, fieldErrors: const {}));
    }
  }
}
