import 'package:flutter/material.dart';

abstract class AuthWidgetKeys {
  static const authScreen = ValueKey("auth_screen");
  static const authenticating = ValueKey('Authenticating');
  static const googleSigninButton = ValueKey('Google_sign_inButton');
  static const termServiceRichText = ValueKey('TermServiceRichText');
  static const policyRichText = ValueKey('PolicyRichText');
  static const authError = ValueKey('authError');
}
