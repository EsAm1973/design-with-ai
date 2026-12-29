import '../../../../../core/errors/auth_failure.dart';

enum ForgotPasswordStatus { initial, loading, success, failure }

class ForgotPasswordState {
  const ForgotPasswordState({
    this.status = ForgotPasswordStatus.initial,
    this.errorCode,
  });

  final ForgotPasswordStatus status;
  final AuthErrorCode? errorCode;

  bool get isLoading => status == ForgotPasswordStatus.loading;
  bool get isSuccess => status == ForgotPasswordStatus.success;

  ForgotPasswordState copyWith({
    ForgotPasswordStatus? status,
    AuthErrorCode? errorCode,
    bool clearError = false,
  }) {
    return ForgotPasswordState(
      status: status ?? this.status,
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForgotPasswordState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          errorCode == other.errorCode;

  @override
  int get hashCode => Object.hash(status, errorCode);
}
