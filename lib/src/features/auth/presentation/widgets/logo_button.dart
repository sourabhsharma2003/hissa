import 'package:flutter/material.dart';

class LogoButton extends StatelessWidget {
  final VoidCallback onTap;
  final String logopath;
  final Widget text;
  final double? height;
  final double? width;
  final double? logoheight;
  const LogoButton({
    this.height,
    this.width,
    this.logoheight,
    required this.onTap,
    required this.logopath,
    required this.text,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: OutlinedButton(
        onPressed: onTap,
        child: Row(
          mainAxisSize: .min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(logopath, height: logoheight),
            
            Expanded(child: text),
          ],
        ),
      ),
    );
  }
}
