import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/core/errors/auth_failure.dart';
import 'package:design_with_ai/features/authentication/data/models/auth_user_model.dart';
import 'package:design_with_ai/features/authentication/data/models/forgot_password_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/login_request_model.dart';
import 'package:design_with_ai/features/authentication/data/models/sign_up_request_model.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo.dart';
import 'package:design_with_ai/features/authentication/data/repos/auth_repo_fake.dart';
import 'package:design_with_ai/features/authentication/presentation/manager/login_cubit/login_cubit.dart';
import 'package:design_with_ai/features/authentication/presentation/manager/login_cubit/login_state.dart';

class _ControlledAuthRepo implements AuthRepo {
  int callCount = 0;
  LoginRequestModel? lastRequest;
  Completer<AuthUserModel>? pendingCompleter;

  @override
  Future<AuthUserModel> login(LoginRequestModel request) {
    callCount++;
    lastRequest = request;
    pendingCompleter = Completer<AuthUserModel>();
    return pendingCompleter!.future;
  }

  @override
  Future<AuthUserModel> signUp(SignUpRequestModel request) {
    throw UnimplementedError();
  }

  @override
  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) {
    throw UnimplementedError();
  }
}

void main() {
  group('LoginCubit', () {
    test('starts with initial state and password obscured', () {
      final cubit = LoginCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      expect(cubit.state.status, LoginStatus.initial);
      expect(cubit.state.obscurePassword, isTrue);
      expect(cubit.state.errorCode, isNull);
      expect(cubit.state.user, isNull);
    });

    test('togglePasswordVisibility flips obscurePassword', () {
      final cubit = LoginCubit(
        const AuthRepoFake(simulatedDelay: Duration.zero),
      );
      addTearDown(cubit.close);

      cubit.togglePasswordVisibility();
      expect(cubit.state.obscurePassword, isFalse);

      cubit.togglePasswordVisibility();
      expect(cubit.state.obscurePassword, isTrue);
    });

    test(
      'emits loading then success on valid login and trims identifier',
      () async {
        final repo = _ControlledAuthRepo();
        final cubit = LoginCubit(repo);
        addTearDown(cubit.close);

        final states = <LoginState>[];
        final sub = cubit.stream.listen(states.add);
        addTearDown(sub.cancel);

        final future = cubit.login(
          identifier: '  user@example.com  ',
          password: 'password123',
        );

        expect(cubit.state.status, LoginStatus.loading);
        expect(repo.lastRequest?.identifier, 'user@example.com');

        const user = AuthUserModel(
          id: '1',
          username: 'user',
          email: 'user@example.com',
        );
        repo.pendingCompleter!.complete(user);
        await future;
        await pumpEventQueue();

        expect(states.map((s) => s.status).toList(), [
          LoginStatus.loading,
          LoginStatus.success,
        ]);
        expect(cubit.state.user, user);
        expect(cubit.state.errorCode, isNull);
      },
    );

    test(
      'emits loading then failure with generic error code on AuthFailure',
      () async {
        final cubit = LoginCubit(
          const AuthRepoFake(simulatedDelay: Duration.zero, shouldFail: true),
        );
        addTearDown(cubit.close);

        final states = <LoginState>[];
        final sub = cubit.stream.listen(states.add);
        addTearDown(sub.cancel);

        await cubit.login(
          identifier: 'user@example.com',
          password: 'password123',
        );
        await pumpEventQueue();

        expect(states.map((s) => s.status).toList(), [
          LoginStatus.loading,
          LoginStatus.failure,
        ]);
        expect(cubit.state.errorCode, AuthErrorCode.genericLoginFailed);

        cubit.clearError();
        expect(cubit.state.status, LoginStatus.initial);
        expect(cubit.state.errorCode, isNull);
      },
    );

    test('blocks double submit while loading', () async {
      final repo = _ControlledAuthRepo();
      final cubit = LoginCubit(repo);
      addTearDown(cubit.close);

      final firstCall = cubit.login(
        identifier: 'user@example.com',
        password: 'password123',
      );
      final secondCall = cubit.login(
        identifier: 'user@example.com',
        password: 'password123',
      );

      expect(repo.callCount, 1);

      repo.pendingCompleter!.complete(
        const AuthUserModel(
          id: '1',
          username: 'user',
          email: 'user@example.com',
        ),
      );
      await Future.wait([firstCall, secondCall]);

      expect(repo.callCount, 1);
      expect(cubit.state.status, LoginStatus.success);
    });
  });
}
