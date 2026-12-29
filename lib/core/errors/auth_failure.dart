enum AuthErrorCode {
  genericLoginFailed,
  accountAlreadyExists,
  genericSignUpFailed,
  genericForgotPasswordFailed,
}

class AuthFailure implements Exception {
  const AuthFailure(this.code);

  final AuthErrorCode code;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthFailure &&
          runtimeType == other.runtimeType &&
          code == other.code;

  @override
  int get hashCode => code.hashCode;
}
