import '../models/user_profile_model.dart';
import 'profile_repo.dart';

class ProfileRepoFake extends ProfileRepo {
  const ProfileRepoFake({
    this.loadDelay = Duration.zero,
    this.saveDelay = const Duration(milliseconds: 450),
  });

  final Duration loadDelay;
  final Duration saveDelay;

  static const String defaultAvatarAsset = 'assets/images/profile_avatar.png';

  static const UserProfileModel sampleProfile = UserProfileModel(
    email: 'aashifa@gmail.com',
    avatarAssetPath: defaultAvatarAsset,
    pincode: '450116',
    address: "216 St Paul's Rd",
    city: 'London',
    state: 'N1 2LL',
    country: 'United Kingdom',
    bankAccountNumber: '204356XXXXXXX',
    accountHolderName: 'Abhiraj Sisodiya',
    ifscCode: 'SBIN00428',
  );

  static const List<String> _stateOptions = [
    'N1 2LL',
    'Greater London',
    'Manchester',
    'Birmingham',
    'Edinburgh',
    'Cairo',
    'Alexandria',
  ];

  @override
  Future<UserProfileModel?> fetchProfile() async {
    if (loadDelay > Duration.zero) {
      await Future<void>.delayed(loadDelay);
    }
    return sampleProfile;
  }

  @override
  List<String> getStateOptions() => _stateOptions;

  @override
  Future<UserProfileModel> saveProfile(UserProfileModel profile) async {
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    return profile;
  }
}
