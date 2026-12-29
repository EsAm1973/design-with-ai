import '../../../../../core/errors/auth_failure.dart';
import '../../../data/models/auth_user_model.dart';

enum SignUpStatus { initial, loading, success, failure }

class SignUpState {
  const SignUpState({
    this.status = SignUpStatus.initial,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.user,
    this.errorCode,
  });

  final SignUpStatus status;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final AuthUserModel? user;
  final AuthErrorCode? errorCode;

  bool get isLoading => status == SignUpStatus.loading;

  SignUpState copyWith({
    SignUpStatus? status,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    AuthUserModel? user,
    AuthErrorCode? errorCode,
    bool clearError = false,
  }) {
    return SignUpState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword:
          obscureConfirmPassword ?? this.obscureConfirmPassword,
      user: user ?? this.user,
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SignUpState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          obscurePassword == other.obscurePassword &&
          obscureConfirmPassword == other.obscureConfirmPassword &&
          user == other.user &&
          errorCode == other.errorCode;

  @override
  int get hashCode => Object.hash(
    status,
    obscurePassword,
    obscureConfirmPassword,
    user,
    errorCode,
  );
}
