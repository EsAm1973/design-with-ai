import 'package:design_with_ai/features/profile/data/models/user_profile_model.dart';
import 'package:design_with_ai/features/profile/data/repos/profile_repo.dart';
import 'package:design_with_ai/features/profile/data/repos/profile_repo_fake.dart';
import 'package:design_with_ai/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:design_with_ai/features/profile/presentation/manager/profile_cubit/profile_state.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubProfileRepo extends ProfileRepo {
  const _StubProfileRepo({
    this.profile,
    this.options = const ['Cairo', 'Alexandria'],
    this.shouldThrowOnLoad = false,
    this.shouldThrowOnSave = false,
  });

  final UserProfileModel? profile;
  final List<String> options;
  final bool shouldThrowOnLoad;
  final bool shouldThrowOnSave;

  @override
  Future<UserProfileModel?> fetchProfile() async {
    if (shouldThrowOnLoad) throw Exception('load failed');
    return profile;
  }

  @override
  List<String> getStateOptions() => options;

  @override
  Future<UserProfileModel> saveProfile(UserProfileModel profile) async {
    if (shouldThrowOnSave) throw Exception('save failed');
    return profile;
  }
}

void main() {
  group('ProfileCubit', () {
    test('loads profile and ensures profile state is in options', () async {
      final cubit = ProfileCubit(
        const _StubProfileRepo(
          profile: ProfileRepoFake.sampleProfile,
          options: ['Greater London'],
        ),
      );
      addTearDown(cubit.close);

      await cubit.loadProfile();

      expect(cubit.state.status, ProfileStatus.loaded);
      expect(cubit.state.profile, ProfileRepoFake.sampleProfile);
      expect(cubit.state.stateOptions.first, 'N1 2LL');
    });

    test('emits empty when repo returns null', () async {
      final cubit = ProfileCubit(const _StubProfileRepo(profile: null));
      addTearDown(cubit.close);

      await cubit.loadProfile();

      expect(cubit.state.status, ProfileStatus.empty);
      expect(cubit.state.profile, isNull);
    });

    test('emits loadError when repo throws on fetch', () async {
      final cubit = ProfileCubit(
        const _StubProfileRepo(shouldThrowOnLoad: true),
      );
      addTearDown(cubit.close);

      await cubit.loadProfile();

      expect(cubit.state.status, ProfileStatus.loadError);
    });

    test('saves profile and transitions saving -> saveSuccess', () async {
      final cubit = ProfileCubit(
        const ProfileRepoFake(saveDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      final states = <ProfileStatus>[];
      final sub = cubit.stream.listen((s) => states.add(s.status));
      addTearDown(sub.cancel);

      await cubit.loadProfile();
      final updated = ProfileRepoFake.sampleProfile.copyWith(
        city: 'Manchester',
      );
      await cubit.saveProfile(updated);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.status, ProfileStatus.saveSuccess);
      expect(cubit.state.profile?.city, 'Manchester');
      expect(states, [
        ProfileStatus.loading,
        ProfileStatus.loaded,
        ProfileStatus.saving,
        ProfileStatus.saveSuccess,
      ]);

      cubit.clearFeedback();
      expect(cubit.state.status, ProfileStatus.loaded);
    });

    test('emits saveError while keeping user edits', () async {
      final cubit = ProfileCubit(
        const _StubProfileRepo(
          profile: ProfileRepoFake.sampleProfile,
          shouldThrowOnSave: true,
        ),
      );
      addTearDown(cubit.close);

      await cubit.loadProfile();
      final updated = ProfileRepoFake.sampleProfile.copyWith(
        city: 'Birmingham',
      );
      await cubit.saveProfile(updated);

      expect(cubit.state.status, ProfileStatus.saveError);
      expect(cubit.state.profile?.city, 'Birmingham');
    });
  });
}
