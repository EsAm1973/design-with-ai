class AuthUserModel {
  const AuthUserModel({
    required this.id,
    required this.username,
    required this.email,
  });

  final String id;
  final String username;
  final String email;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthUserModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          username == other.username &&
          email == other.email;

  @override
  int get hashCode => Object.hash(id, username, email);
}
