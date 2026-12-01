import 'package:hissa/src/features/auth/domain/auth_repo.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/use_cases/google_login.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/use_cases/verify.dart';

class AuthUseCase {
  final GoogleLogin googleSignIn;
  final Verify verify;
  AuthUseCase(AuthRepo repo)
    : googleSignIn = GoogleLogin(repo),
      verify = Verify(repo);
}
