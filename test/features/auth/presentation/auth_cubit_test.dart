import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/domain/auth_repo.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/auth_use_case.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_states.dart';
import 'package:mocktail/mocktail.dart';

import '../data/google_service_test.dart';

void main() {
  late AuthRepo repo;
  late AuthUseCase useCase;
  setUp(() {
    repo = MockAuthRepo();
    useCase = AuthUseCase(repo);
  });

  test('Cubit: initial state', () {
    final cubit = AuthCubit(useCase);
    expect(cubit.state.authPageState, AuthPageState.initial);
  });

  group('Cubit: Login states', () {
    blocTest(
      'Login attempt success ',
      build: () => AuthCubit(useCase),
      setUp: () {
        when(
          () => repo.signIn(),
        ).thenAnswer((_) async => Result.success(MockAuthResponse()));
      },
      act: (cubit) => cubit.signIn(),
      expect: () => [
        const AuthState(
          authPageState: AuthPageState.authenticating,
          error: null,
        ),
        const AuthState(
          authPageState: AuthPageState.authenticated,
          error: null,
        ),
      ],
    );

    blocTest(
      'Login attempt failed',
      build: () => AuthCubit(useCase),
      setUp: () {
        when(
          () => repo.signIn(),
        ).thenAnswer((_) async => Result.failure('fail'));
      },
      act: (cubit) => cubit.signIn(),
      expect: () => [
        AuthState(authPageState: AuthPageState.authenticating, error: null),
        AuthState(authPageState: AuthPageState.initial, error: 'fail'),
      ],
    );
  });

  group('Cubit: verify states', () {
    blocTest(
      'no user logged in',
      build: () => AuthCubit(useCase),
      act: (cubit) => cubit.verify(),
      setUp: () => when(
        () => repo.verify(),
      ).thenAnswer((_) async => Result.success(false)),
      expect: () => [
        AuthState(authPageState: AuthPageState.authenticating, error: null),
        AuthState(authPageState: AuthPageState.initial, error: null),
      ],
    );

    blocTest(
      'user session exists',
      build: () => AuthCubit(useCase),
      act: (cubit) => cubit.verify(),
      setUp: () => when(
        () => repo.verify(),
      ).thenAnswer((_) async => Result.success(true)),
      expect: () => [
        AuthState(authPageState: AuthPageState.authenticating, error: null),
        AuthState(authPageState: AuthPageState.authenticated, error: null),
      ],
    );

    blocTest(
      'catch Error ',
      build: () => AuthCubit(useCase),
      act: (cubit) => cubit.verify(),
      setUp: () => when(
        () => repo.verify(),
      ).thenAnswer((_) async => Result.failure('test error')),
      expect: () => [
        AuthState(authPageState: AuthPageState.authenticating, error: null),
        AuthState(
          authPageState: AuthPageState.initial,
          error: 'test error',
        ),
      ],
    );
  });
}

class MockAuthRepo extends Mock implements AuthRepo {}
