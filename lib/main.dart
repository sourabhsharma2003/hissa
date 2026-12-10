import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/core/theme/app_theme.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_gate.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:hissa/src/features/settings/presentation/cubit/setting_state.dart';
import 'package:hissa/src/features/settings/presentation/cubit/settings_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependency();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SettingsCubit>()..gettheme(),
      child: BlocBuilder<SettingsCubit, SettingState>(
        builder: (context, state) {
          return MaterialApp(
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: state.appthemeMode == AppthemeMode.light
                ? ThemeMode.light
                : ThemeMode.dark,
            home: AuthGate(),
          );
        },
      ),
    );
  }
}
