import '../models/auth_user_model.dart';
import '../models/forgot_password_request_model.dart';
import '../models/login_request_model.dart';
import '../models/sign_up_request_model.dart';

abstract interface class AuthRepo {
  Future<AuthUserModel> login(LoginRequestModel request);

  Future<AuthUserModel> signUp(SignUpRequestModel request);

  Future<void> requestPasswordReset(ForgotPasswordRequestModel request);
}
