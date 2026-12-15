import 'package:flutter/material.dart';
import 'package:hissa/src/core/utils/navigation_helper.dart';
import 'package:hissa/src/features/settings/presentation/key/settings_key.dart';
import 'package:hissa/src/features/settings/presentation/screen/setting_screen.dart';

abstract class SettingsNavigation {
  static void topage(BuildContext context) =>
      NavigationHelper.help(context, SettingScreen(key: SettingsKey.settingsScreen,));
}
