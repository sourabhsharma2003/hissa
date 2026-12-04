import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ClickableText extends StatefulWidget {
  final VoidCallback ontapprimary;
  final String primaryText;
  final String primaryClicabletext;
  final String secondryClicabletext;
  final String middleText;
  final VoidCallback ontapSecondry;
  const ClickableText({
    required this.primaryText,
    required this.middleText,
    required this.ontapprimary,
    required this.primaryClicabletext,
    required this.secondryClicabletext,
    required this.ontapSecondry,
    super.key,
  });

  @override
  State<ClickableText> createState() => _ClickableTextState();
}

class _ClickableTextState extends State<ClickableText> {
  final firstrecognizer = TapGestureRecognizer();
  final secondrecognizer = TapGestureRecognizer();
  final style = TextStyle( color: const Color.fromARGB(255, 28, 20, 68),fontWeight: FontWeight.w600);
  @override
  void initState() {
    super.initState();
    firstrecognizer.onTap = widget.ontapprimary;
    secondrecognizer.onTap = widget.ontapSecondry;
  }

  @override
  void dispose() {
    firstrecognizer.dispose();
    secondrecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyle(color: Colors.black, fontSize: 10,),
        children: [
          TextSpan(text: widget.primaryText),
          TextSpan(
            style: style,
            text: widget.primaryClicabletext,
            recognizer: firstrecognizer,
          ),
          TextSpan(text: widget.middleText),
          TextSpan(
            style: style,
            text: widget.secondryClicabletext,
            recognizer: secondrecognizer,
          ),
        ],
      ),
    );
  }
}
