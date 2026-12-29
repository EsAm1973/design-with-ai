import '../../../../../core/errors/auth_failure.dart';
import '../../../data/models/auth_user_model.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.obscurePassword = true,
    this.user,
    this.errorCode,
  });

  final LoginStatus status;
  final bool obscurePassword;
  final AuthUserModel? user;
  final AuthErrorCode? errorCode;

  bool get isLoading => status == LoginStatus.loading;

  LoginState copyWith({
    LoginStatus? status,
    bool? obscurePassword,
    AuthUserModel? user,
    AuthErrorCode? errorCode,
    bool clearError = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      user: user ?? this.user,
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          obscurePassword == other.obscurePassword &&
          user == other.user &&
          errorCode == other.errorCode;

  @override
  int get hashCode => Object.hash(status, obscurePassword, user, errorCode);
}
