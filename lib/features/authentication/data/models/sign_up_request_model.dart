class SignUpRequestModel {
  const SignUpRequestModel({required this.identifier, required this.password});

  final String identifier;
  final String password;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SignUpRequestModel &&
          runtimeType == other.runtimeType &&
          identifier == other.identifier &&
          password == other.password;

  @override
  int get hashCode => Object.hash(identifier, password);
}
