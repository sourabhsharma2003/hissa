import 'package:google_sign_in/google_sign_in.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppGoogleService {
  final GoogleSignIn googleSignIn;
  final SupabaseClient supabaseClient;
  const AppGoogleService(this.googleSignIn, this.supabaseClient);

  Future<Result<String?>> gettoken() async {
    try {
      final GoogleSignInAccount auth = await googleSignIn.authenticate();
      final String? token = auth.authentication.idToken;
      if (token == null || token.isEmpty) {
        return Result.failure('Error while fetching token');
      }
      return Result.success(token);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<AuthResponse?>> signIn() async {
    try {
      final result = await gettoken();
      if (result.failure) {
       return  Result.failure(result.error);
      }

      AuthResponse response = await supabaseClient.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: result.data!,
      );

      return Result.success(response);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
}
