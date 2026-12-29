import '../../../../core/errors/auth_failure.dart';
import '../models/auth_user_model.dart';
import '../models/forgot_password_request_model.dart';
import '../models/login_request_model.dart';
import '../models/sign_up_request_model.dart';
import 'auth_repo.dart';

class AuthRepoFake implements AuthRepo {
  const AuthRepoFake({
    this.simulatedDelay = const Duration(milliseconds: 800),
    this.shouldFail = false,
  });

  static const String failingTestIdentifier = 'error@test.com';
  static const String existingTestIdentifier = 'exists@test.com';

  final Duration simulatedDelay;
  final bool shouldFail;

  @override
  Future<AuthUserModel> login(LoginRequestModel request) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    final normalized = request.identifier.trim().toLowerCase();
    if (shouldFail || normalized == failingTestIdentifier) {
      throw const AuthFailure(AuthErrorCode.genericLoginFailed);
    }

    return _buildUser(normalized, id: 'demo-user-1');
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    final normalized = request.identifier.trim().toLowerCase();
    if (normalized == existingTestIdentifier) {
      throw const AuthFailure(AuthErrorCode.accountAlreadyExists);
    }
    if (shouldFail || normalized == failingTestIdentifier) {
      throw const AuthFailure(AuthErrorCode.genericSignUpFailed);
    }

    return _buildUser(normalized, id: 'demo-user-2');
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    final normalized = request.email.trim().toLowerCase();
    if (shouldFail || normalized == failingTestIdentifier) {
      throw const AuthFailure(AuthErrorCode.genericForgotPasswordFailed);
    }
  }

  AuthUserModel _buildUser(String normalized, {required String id}) {
    final isEmail = normalized.contains('@');
    return AuthUserModel(
      id: id,
      username: isEmail ? normalized.split('@').first : normalized,
      email: isEmail ? normalized : '$normalized@stylish.app',
    );
  }
}
