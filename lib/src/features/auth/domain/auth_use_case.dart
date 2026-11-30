import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/domain/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthUseCase {
  final GoogleLogin googleSignIn;

   AuthUseCase(AuthRepo repo): googleSignIn=GoogleLogin(repo);
}

class GoogleLogin {
  final AuthRepo repo;
  const GoogleLogin(this.repo);
  Future<Result<AuthResponse?>> call() async {
    return await repo.signIn();
  }
}
