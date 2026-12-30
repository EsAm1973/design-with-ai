class UserProfileModel {
  const UserProfileModel({
    required this.email,
    required this.avatarAssetPath,
    required this.pincode,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.bankAccountNumber,
    required this.accountHolderName,
    required this.ifscCode,
  });

  final String email;
  final String avatarAssetPath;
  final String pincode;
  final String address;
  final String city;
  final String state;
  final String country;
  final String bankAccountNumber;
  final String accountHolderName;
  final String ifscCode;

  UserProfileModel copyWith({
    String? email,
    String? avatarAssetPath,
    String? pincode,
    String? address,
    String? city,
    String? state,
    String? country,
    String? bankAccountNumber,
    String? accountHolderName,
    String? ifscCode,
  }) {
    return UserProfileModel(
      email: email ?? this.email,
      avatarAssetPath: avatarAssetPath ?? this.avatarAssetPath,
      pincode: pincode ?? this.pincode,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
      accountHolderName: accountHolderName ?? this.accountHolderName,
      ifscCode: ifscCode ?? this.ifscCode,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserProfileModel &&
        other.email == email &&
        other.avatarAssetPath == avatarAssetPath &&
        other.pincode == pincode &&
        other.address == address &&
        other.city == city &&
        other.state == state &&
        other.country == country &&
        other.bankAccountNumber == bankAccountNumber &&
        other.accountHolderName == accountHolderName &&
        other.ifscCode == ifscCode;
  }

  @override
  int get hashCode => Object.hash(
    email,
    avatarAssetPath,
    pincode,
    address,
    city,
    state,
    country,
    bankAccountNumber,
    accountHolderName,
    ifscCode,
  );
}
