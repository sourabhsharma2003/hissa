import 'package:flutter/material.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_gate.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home:AuthGate()
    );
  }
}
