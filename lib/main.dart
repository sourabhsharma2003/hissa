import 'package:flutter/material.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependency();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AuthGate());
  }
}
