import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_failure.dart';
import '../../../data/models/login_request_model.dart';
import '../../../data/repos/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._authRepo) : super(const LoginState());

  final AuthRepo _authRepo;

  void togglePasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void clearError() {
    if (state.errorCode == null && state.status != LoginStatus.failure) return;
    emit(state.copyWith(status: LoginStatus.initial, clearError: true));
  }

  Future<void> login({
    required String identifier,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: LoginStatus.loading, clearError: true));

    try {
      final user = await _authRepo.login(
        LoginRequestModel(identifier: identifier.trim(), password: password),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          status: LoginStatus.success,
          user: user,
          clearError: true,
        ),
      );
    } on AuthFailure catch (failure) {
      if (isClosed) return;
      emit(
        state.copyWith(status: LoginStatus.failure, errorCode: failure.code),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          errorCode: AuthErrorCode.genericLoginFailed,
        ),
      );
    }
  }
}
