import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_failure.dart';
import '../../../data/models/sign_up_request_model.dart';
import '../../../data/repos/auth_repo.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._authRepo) : super(const SignUpState());

  final AuthRepo _authRepo;

  void togglePasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void toggleConfirmPasswordVisibility() {
    emit(state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));
  }

  void clearError() {
    if (state.errorCode == null && state.status != SignUpStatus.failure) return;
    emit(state.copyWith(status: SignUpStatus.initial, clearError: true));
  }

  Future<void> signUp({
    required String identifier,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: SignUpStatus.loading, clearError: true));

    try {
      final user = await _authRepo.signUp(
        SignUpRequestModel(identifier: identifier.trim(), password: password),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          status: SignUpStatus.success,
          user: user,
          clearError: true,
        ),
      );
    } on AuthFailure catch (failure) {
      if (isClosed) return;
      emit(
        state.copyWith(status: SignUpStatus.failure, errorCode: failure.code),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: SignUpStatus.failure,
          errorCode: AuthErrorCode.genericSignUpFailed,
        ),
      );
    }
  }
}
