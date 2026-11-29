import 'package:google_sign_in/google_sign_in.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/features/auth/data/google_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> authDi() async {
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance);
  
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton(
    () => AppGoogleService(
      sl<GoogleSignIn>(),sl<SupabaseClient>()
      
    ),
  );
}
