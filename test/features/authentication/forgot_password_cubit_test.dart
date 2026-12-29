import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/core/errors/auth_failure.dart';
import 'package:design_with_ai/features/authentication/data/models/auth_user_model.dart';
import 'package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/login_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart';
import 'package:design_with_ai/features/authentication/presentation/manager/forgot_password_cubit/forgot_password_cubit.dart';
import 'package:design_with_ai/features/authentication/presentation/manager/forgot_password_cubit/forgot_password_state.dart';

class _ControlledForgotPasswordAuthRepo implements AuthRepo {
  int callCount = 0;
  ForgotPasswordRequestModel? lastRequest;
  Completer<void>? pendingCompleter;

  @override
  Future<AuthUserModel> login(LoginRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) {
    callCount++;
    lastRequest = request;
    pendingCompleter = Completer<void>();
    return pendingCompleter!.future;
  }
}

void main() {
  group('ForgotPasswordCubit', () {
    test('starts with initial state and no error', () {
      final cubit = ForgotPasswordCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      expect(cubit.state.status, ForgotPasswordStatus.initial);
      expect(cubit.state.errorCode, isNull);
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.isSuccess, isFalse);
    });

    test(
      'emits loading then success on valid submit and trims email',
      () async {
        final repo = _ControlledForgotPasswordAuthRepo();
        final cubit = ForgotPasswordCubit(repo);
        addTearDown(cubit.close);

        final states = <ForgotPasswordState>[];
        final sub = cubit.stream.listen(states.add);
        addTearDown(sub.cancel);

        final future = cubit.submit(email: '  user@example.com  ');

        expect(cubit.state.status, ForgotPasswordStatus.loading);
        expect(
          repo.lastRequest,
          const ForgotPasswordRequestModel(email: 'user@example.com'),
        );

        repo.pendingCompleter!.complete();
        await future;
        await pumpEventQueue();

        expect(states.map((s) => s.status).toList(), [
          ForgotPasswordStatus.loading,
          ForgotPasswordStatus.success,
        ]);
        expect(cubit.state.isSuccess, isTrue);
        expect(cubit.state.errorCode, isNull);

        cubit.clearFeedback();
        expect(cubit.state.status, ForgotPasswordStatus.initial);
      },
    );

    test(
      'emits loading then failure with generic error code when fake repo fails',
      () async {
        final cubit = ForgotPasswordCubit(
          const AuthRepoFake(simulatedDelay: Duration.zero, shouldFail: true),
        );
        addTearDown(cubit.close);

        final states = <ForgotPasswordState>[];
        final sub = cubit.stream.listen(states.add);
        addTearDown(sub.cancel);

        await cubit.submit(email: 'user@example.com');
        await pumpEventQueue();

        expect(states.map((s) => s.status).toList(), [
          ForgotPasswordStatus.loading,
          ForgotPasswordStatus.failure,
        ]);
        expect(
          cubit.state.errorCode,
          AuthErrorCode.genericForgotPasswordFailed,
        );

        cubit.clearFeedback();
        expect(cubit.state.status, ForgotPasswordStatus.initial);
        expect(cubit.state.errorCode, isNull);
      },
    );

    test('emits generic failure for failingTestIdentifier and succeeds for unregistered or existing email', () async {
      final cubit = ForgotPasswordCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      await cubit.submit(email: AuthRepoFake.failingTestIdentifier);
      expect(cubit.state.status, ForgotPasswordStatus.failure);
      expect(cubit.state.errorCode, AuthErrorCode.genericForgotPasswordFailed);

      await cubit.submit(email: 'unknown@example.com');
      expect(cubit.state.status, ForgotPasswordStatus.success);
      expect(cubit.state.errorCode, isNull);
    });

    test('blocks double submit while loading', () async {
      final repo = _ControlledForgotPasswordAuthRepo();
      final cubit = ForgotPasswordCubit(repo);
      addTearDown(cubit.close);

      final firstCall = cubit.submit(email: 'user@example.com');
      final secondCall = cubit.submit(email: 'user@example.com');

      expect(repo.callCount, 1);

      repo.pendingCompleter!.complete();
      await Future.wait([firstCall, secondCall]);

      expect(repo.callCount, 1);
      expect(cubit.state.status, ForgotPasswordStatus.success);
    });
  });
}
