import 'package:flutter/widgets.dart';

class Logo extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double? width;
  const Logo({required this.imagePath,this.height,this.width ,super.key});
  @override
  Widget build(BuildContext context) {
    return Image.asset(imagePath, fit: BoxFit.cover, height:height,width: width,);
  }
}
