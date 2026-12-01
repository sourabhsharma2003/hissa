import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRepo {
  Future<Result<AuthResponse?>> signIn();
  Future<Result<bool>> verify();
}
