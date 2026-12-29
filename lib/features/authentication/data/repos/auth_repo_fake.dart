import '../../../../core/errors/auth_failure.dart';
import '../models/auth_user_model.dart';
import '../models/login_request_model.dart';
import 'auth_repo.dart';

class AuthRepoFake implements AuthRepo {
  const AuthRepoFake({
    this.simulatedDelay = const Duration(milliseconds: 800),
    this.shouldFail = false,
  });

  static const String failingTestIdentifier = 'error@test.com';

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

    final isEmail = normalized.contains('@');
    return AuthUserModel(
      id: 'demo-user-1',
      username: isEmail ? normalized.split('@').first : normalized,
      email: isEmail ? normalized : '$normalized@stylish.app',
    );
  }
}
