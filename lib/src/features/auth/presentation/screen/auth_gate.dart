import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hissa/src/core/app_shell/app_shell.dart';
import 'package:hissa/src/core/app_shell/key/appshell_widget_key.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/core/widget/error_widget.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_states.dart';
import 'package:hissa/src/features/auth/presentation/key/auth_widget_keys.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_screen/auth_loading.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_screen/auth_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>()..verify(),
      child: BlocListener<AuthCubit, AuthState>(
        listenWhen: (prev, curr) => 
        prev.authPageState == AuthPageState.authenticating &&
    curr.authPageState == AuthPageState.initial &&
    curr.error != null,
        listener: (context, state) {
         
            showDialog(
              context: context,
              builder: (context) => ErrorDialog(
                key: AuthWidgetKeys.authError,
                title: 'Auth Error',
                content: state.error ?? 'something went wrong',
                onTap: () {
                 
                 
                    Navigator.pop(context);
                  
                },
                actionName: 'Retry',
              ),
            );
          
        },
        child: BlocBuilder<AuthCubit, AuthState>(
          bloc: sl<AuthCubit>(),
          builder: (context, state) {
            return switch (state.authPageState) {
              AuthPageState.initial => const AuthScreen(
                key: AuthWidgetKeys.authScreen,
              ),
              AuthPageState.authenticating => const AuthLoading(
                key: AuthWidgetKeys.authenticating,
              ),
              AuthPageState.authenticated => const AppShell(
                key: AppshellWidgetKey.appshellKey,
              ),
            };
          },
        ),
      ),
    );
  }
}
