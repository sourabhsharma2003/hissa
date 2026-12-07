import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/auth_use_case.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_states.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthUseCase useCase;
  AuthCubit(this.useCase) : super(AuthState());

  Future<void> signIn() async {
    emit(
      state.copyWith(authPageState: AuthPageState.authenticating, error: null),
    );
    final result = await useCase.googleSignIn();
    if (result.failure) {
      emit(
        state.copyWith(
          authPageState: AuthPageState.initial,
          error: result.error,
        ),
      );
      return;
    }
    emit(
      state.copyWith(authPageState: AuthPageState.authenticated, error: null),
    );
  }

  Future<void> verify() async {
    emit(
      state.copyWith(authPageState: AuthPageState.authenticating, error: null),
    );
    final result = await useCase.verify();
    if (result.failure) {
      emit(
        state.copyWith(
          authPageState: AuthPageState.initial,
          error: result.error,
        ),
      );
      return;
    }
    if (!result.data!) {
      emit(state.copyWith(authPageState: AuthPageState.initial, error: null));
      return;
    }
    emit(
      state.copyWith(authPageState: AuthPageState.authenticated, error: null),
    );
  }

  
}
