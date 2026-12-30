import '../../../data/models/user_profile_model.dart';

enum ProfileStatus {
  initial,
  loading,
  loaded,
  empty,
  loadError,
  saving,
  saveSuccess,
  saveError,
}

class ProfileState {
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.stateOptions = const [],
    this.fieldErrors = const {},
  });

  final ProfileStatus status;
  final UserProfileModel? profile;
  final List<String> stateOptions;
  final Map<String, String> fieldErrors;

  bool get isSaving => status == ProfileStatus.saving;

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfileModel? profile,
    List<String>? stateOptions,
    Map<String, String>? fieldErrors,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      stateOptions: stateOptions ?? this.stateOptions,
      fieldErrors: fieldErrors ?? this.fieldErrors,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileState) return false;
    return other.status == status &&
        other.profile == profile &&
        _listEquals(other.stateOptions, stateOptions) &&
        _mapEquals(other.fieldErrors, fieldErrors);
  }

  @override
  int get hashCode => Object.hash(
    status,
    profile,
    Object.hashAll(stateOptions),
    Object.hashAll(fieldErrors.entries.map((e) => Object.hash(e.key, e.value))),
  );

  static bool _listEquals(List<String> a, List<String> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static bool _mapEquals(Map<String, String> a, Map<String, String> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (b[entry.key] != entry.value) return false;
    }
    return true;
  }
}
