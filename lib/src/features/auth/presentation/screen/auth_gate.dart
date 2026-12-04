import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_states.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_screen/auth_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_)=>sl<AuthCubit>(),child:
     BlocBuilder<AuthCubit, AuthStates>(
      bloc: sl<AuthCubit>(),
      builder: (context, state) {
        return switch (state) {
          AuthInitial() => const AuthScreen(),
          Authenticating() => const SizedBox(),
          Authenticated() => const SizedBox(),
          AuthError() => Text(state.error!),
        };
      },
    ));
  }
}
