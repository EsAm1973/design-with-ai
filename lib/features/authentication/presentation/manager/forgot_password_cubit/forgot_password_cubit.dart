import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/auth_failure.dart';
import '../../../data/models/forgot_password_request_model.dart';
import '../../../data/repos/auth_repo.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._authRepo) : super(const ForgotPasswordState());

  final AuthRepo _authRepo;

  void clearFeedback() {
    if (state.status == ForgotPasswordStatus.initial &&
        state.errorCode == null) {
      return;
    }
    emit(
      state.copyWith(status: ForgotPasswordStatus.initial, clearError: true),
    );
  }

  Future<void> submit({required String email}) async {
    if (state.isLoading) return;

    emit(
      state.copyWith(status: ForgotPasswordStatus.loading, clearError: true),
    );

    try {
      await _authRepo.requestPasswordReset(
        ForgotPasswordRequestModel(email: email.trim()),
      );
      if (isClosed) return;
      emit(
        state.copyWith(status: ForgotPasswordStatus.success, clearError: true),
      );
    } on AuthFailure catch (failure) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorCode: failure.code,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorCode: AuthErrorCode.genericForgotPasswordFailed,
        ),
      );
    }
  }
}
