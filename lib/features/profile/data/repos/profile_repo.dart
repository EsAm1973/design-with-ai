import '../models/user_profile_model.dart';

abstract class ProfileRepo {
  const ProfileRepo();

  Future<UserProfileModel?> fetchProfile();

  List<String> getStateOptions();

  Future<UserProfileModel> saveProfile(UserProfileModel profile);
}
