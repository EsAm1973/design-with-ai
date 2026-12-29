import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/core/errors/auth_failure.dart';
import 'package:design_with_ai/features/authentication/data/models/auth_user_model.dart';
import 'package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/login_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart';
import 'package:design_with_ai/features/authentication/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:design_with_ai/features/authentication/presentation/manager/sign_up_cubit/sign_up_state.dart';

class _ControlledSignUpAuthRepo implements AuthRepo {
  int callCount = 0;
  SignUpRequestModel? lastRequest;
  Completer<AuthUserModel>? pendingCompleter;

  @override
  Future<AuthUserModel> login(LoginRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) {
    callCount++;
    lastRequest = request;
    pendingCompleter = Completer<AuthUserModel>();
    return pendingCompleter!.future;
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) {
    throw UnimplementedError();
  }
}

void main() {
  group('SignUpCubit', () {
    test('starts with initial state and both passwords obscured', () {
      final cubit = SignUpCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      expect(cubit.state.status, SignUpStatus.initial);
      expect(cubit.state.obscurePassword, isTrue);
      expect(cubit.state.obscureConfirmPassword, isTrue);
      expect(cubit.state.errorCode, isNull);
      expect(cubit.state.user, isNull);
    });

    test('toggles password and confirm password visibility independently', () {
      final cubit = SignUpCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      cubit.togglePasswordVisibility();
      expect(cubit.state.obscurePassword, isFalse);
      expect(cubit.state.obscureConfirmPassword, isTrue);

      cubit.toggleConfirmPasswordVisibility();
      expect(cubit.state.obscurePassword, isFalse);
      expect(cubit.state.obscureConfirmPassword, isFalse);

      cubit.togglePasswordVisibility();
      expect(cubit.state.obscurePassword, isTrue);
      expect(cubit.state.obscureConfirmPassword, isFalse);
    });

    test(
      'emits loading then success on valid signUp and trims identifier',
      () async {
        final repo = _ControlledSignUpAuthRepo();
        final cubit = SignUpCubit(repo);
        addTearDown(cubit.close);

        final states = <SignUpState>[];
        final sub = cubit.stream.listen(states.add);
        addTearDown(sub.cancel);

        final future = cubit.signUp(
          identifier: '  newuser@example.com  ',
          password: 'password123',
        );

        expect(cubit.state.status, SignUpStatus.loading);
        expect(repo.lastRequest?.identifier, 'newuser@example.com');

        const user = AuthUserModel(
          id: '2',
          username: 'newuser',
          email: 'newuser@example.com',
        );
        repo.pendingCompleter!.complete(user);
        await future;
        await pumpEventQueue();

        expect(states.map((s) => s.status).toList(), [
          SignUpStatus.loading,
          SignUpStatus.success,
        ]);
        expect(cubit.state.user, user);
        expect(cubit.state.errorCode, isNull);
      },
    );

    test('emits accountAlreadyExists error for existing fake identifier and clears error', () async {
      final cubit = SignUpCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      final states = <SignUpState>[];
      final sub = cubit.stream.listen(states.add);
      addTearDown(sub.cancel);

      await cubit.signUp(
        identifier: AuthRepoFake.existingTestIdentifier,
        password: 'password123',
      );
      await pumpEventQueue();

      expect(states.map((s) => s.status).toList(), [
        SignUpStatus.loading,
        SignUpStatus.failure,
      ]);
      expect(cubit.state.errorCode, AuthErrorCode.accountAlreadyExists);

      cubit.clearError();
      expect(cubit.state.status, SignUpStatus.initial);
      expect(cubit.state.errorCode, isNull);
    });

    test('emits genericSignUpFailed when fake repo fails', () async {
      final cubit = SignUpCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero, shouldFail: true),
      );
      addTearDown(cubit.close);

      await cubit.signUp(
        identifier: 'user@example.com',
        password: 'password123',
      );

      expect(cubit.state.status, SignUpStatus.failure);
      expect(cubit.state.errorCode, AuthErrorCode.genericSignUpFailed);
    });

    test('blocks double submit while loading', () async {
      final repo = _ControlledSignUpAuthRepo();
      final cubit = SignUpCubit(repo);
      addTearDown(cubit.close);

      final firstCall = cubit.signUp(
        identifier: 'user@example.com',
        password: 'password123',
      );
      final secondCall = cubit.signUp(
        identifier: 'user@example.com',
        password: 'password123',
      );

      expect(repo.callCount, 1);

      repo.pendingCompleter!.complete(
        const AuthUserModel(
          id: '2',
          username: 'user',
          email: 'user@example.com',
        ),
      );
      await Future.wait([firstCall, secondCall]);

      expect(repo.callCount, 1);
      expect(cubit.state.status, SignUpStatus.success);
    });
  });
}
