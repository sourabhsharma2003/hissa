import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/auth_use_case.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_states.dart';

class AuthCubit extends Cubit<AuthStates> {
  final AuthUseCase useCase;
  AuthCubit(this.useCase) : super(AuthInitial());

  Future<void> signIn() async {
    emit(Authenticating());
    final result = await useCase.googleSignIn();
    if (result.failure) {
      emit(AuthError(result.error));
      return;
    }
    emit(Authenticated());
  }

  Future<void> verify() async {
    emit(Authenticating());
    final result = await useCase.verify();
    if (result.failure) {
      emit(AuthError(result.error));
      return;
    }
    if (!result.data!) {
      emit(AuthInitial());
      return;
    }
    emit(Authenticated());
  }
}
