import 'package:flutter/material.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/features/auth/presentation/assets/auth_assets.dart';
import 'package:hissa/src/features/auth/presentation/constant/auth_string.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:hissa/src/features/auth/presentation/key/auth_widget_keys.dart';
import 'package:hissa/src/features/auth/presentation/widgets/clickable_text.dart';
import 'package:hissa/src/features/auth/presentation/widgets/logo_button.dart';
import 'package:hissa/src/features/auth/presentation/widgets/logo.dart';
import 'package:hissa/src/features/legal/navigation/legal_navigation.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  Widget text({
    required String text,
    required double size,
    FontWeight? bold,
    Color? color,
  }) {
    return Text(
      textAlign: TextAlign.center,
      text,
      overflow: TextOverflow.ellipsis,
      maxLines: 2,
      style: TextStyle(
        fontSize: size,
        fontWeight: bold ?? FontWeight.bold,
        color: color,
      ),
    );
  }

  Widget image({required String path, double? height, double? width}) {
    return Logo(imagePath: path, height: height, width: width);
  }

  Widget _button(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 20),
      child: LogoButton(
        key: AuthWidgetKeys.googleSigninButton,
        onTap: () {
          sl<AuthCubit>().signIn();
        },
        height: 40,
        width: 240,
        logoheight: 20,
        logopath: AuthAssets.google_logo,
        text: text(text: AuthString.googleButton, size: 11, color: Colors.black),
      ),
    );
  }

  Widget _clickableline(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ClickableText(
        primaryText: AuthString.byContinue,
        middleText: 'and ',
        ontapprimary: () {
          LegalNavigation.toterm(context);
        },
        primaryClicabletext: ' Terms of Service ',
        secondryClicabletext: 'Privacy Policy',
        ontapSecondry: () {
          LegalNavigation.toPrivacy(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              image(path: AuthAssets.logo, height: 100),
              text(text: AuthString.appName, size: 40),
              text(text: AuthString.authheading, size: 25),
              text(
                text: AuthString.authSubheading,
                size: 12,
                bold: FontWeight.normal,
              ),
              const SizedBox(height: 30),
              image(
                path: AuthAssets.patners,
                height: 200,
                width: double.infinity,
              ),
              _button(context),
              Padding(
                padding: const EdgeInsets.only(left: 60, right: 60, top: 10),
                child: const Divider(),
              ),
              _clickableline(context),
            ],
          ),
        ),
      ),
    );
  }
}
//recover