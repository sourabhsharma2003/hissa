import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/data/google_service.dart';
import 'package:hissa/src/features/auth/domain/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthService service;
  const AuthRepoImpl(this.service);
  @override
  Future<Result<AuthResponse?>> signIn() async {
    return await service.signIn();
  }

  @override
  Future<Result<bool>> verify() async {
    return await service.verify();
  }
}
