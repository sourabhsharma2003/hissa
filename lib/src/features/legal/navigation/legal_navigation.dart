import 'package:flutter/material.dart';
import 'package:hissa/src/core/utils/navigation_helper.dart';
import 'package:hissa/src/features/legal/keys/legal_keys.dart';
import 'package:hissa/src/features/legal/privacy_policy_screen.dart';
import 'package:hissa/src/features/legal/screen/about.dart';
import 'package:hissa/src/features/legal/screen/term_screen.dart';

class LegalNavigation {
  static void toterm(BuildContext context) =>
      NavigationHelper.help(context, TermsOfServicePage(key: LegalKeys.term,));

  static void toPrivacy(BuildContext context) =>
      NavigationHelper.help(context, PrivacyPolicyPage(key: LegalKeys.policy,));

   static void toAbout(BuildContext context) =>
      NavigationHelper.help(context, AboutPage(key: LegalKeys.about,));
}
