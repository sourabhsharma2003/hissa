import 'package:google_sign_in/google_sign_in.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/core/secrets/secrets.dart';
import 'package:hissa/src/features/auth/data/auth_repo_impl.dart';
import 'package:hissa/src/features/auth/data/google_service.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/auth_use_case.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> authDi() async {
  await Supabase.initialize(
    url: Secrets.url,
    publishableKey: Secrets.publishable_key,
  );

  await GoogleSignIn.instance.initialize(serverClientId: Secrets.web_client_id);
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance);

  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton<AuthService>(
    () => AuthService(sl<GoogleSignIn>(), sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<AuthRepoImpl>(() => AuthRepoImpl(sl<AuthService>()));
  sl.registerLazySingleton<AuthUseCase>(() => AuthUseCase(sl<AuthRepoImpl>()));
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl<AuthUseCase>()));
}
