import 'package:flutter/material.dart';
import 'package:hissa/src/core/widget/spinner.dart';
import 'package:hissa/src/features/auth/presentation/assets/auth_assets.dart';
import 'package:hissa/src/features/auth/presentation/widgets/logo.dart';

class AuthLoading extends StatelessWidget {
  const AuthLoading({super.key});



Widget image({required String path, double? height, double? width}) {
    return Logo(imagePath: path, height: height, width: width);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            image(path: AuthAssets.logo, height: 100),
            const SizedBox(height: 50,),
            LoadingSpinner()
          ],
        ),
      ),
    );
  }
}
