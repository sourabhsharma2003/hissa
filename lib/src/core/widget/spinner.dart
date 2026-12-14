import 'package:flutter/material.dart';
import 'package:hissa/src/core/theme/app_color.dart';

class LoadingSpinner extends StatelessWidget {
  const LoadingSpinner({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 20,
      width: 20,
      child: CircularProgressIndicator(color: AppColor.primary,strokeWidth:   2,),
    );
  }
}
