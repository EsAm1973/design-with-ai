class ForgotPasswordRequestModel {
  const ForgotPasswordRequestModel({required this.email});

  final String email;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForgotPasswordRequestModel &&
          runtimeType == other.runtimeType &&
          email == other.email;

  @override
  int get hashCode => email.hashCode;
}
