import 'package:flutter/material.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/core/theme/app_color.dart';
import 'package:hissa/src/core/theme/app_text_theme.dart';
import 'package:hissa/src/features/legal/navigation/legal_navigation.dart';
import 'package:hissa/src/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:hissa/src/features/settings/presentation/key/settings_key.dart';
import 'package:hissa/src/features/settings/presentation/widgets/settings_tile.dart';
import 'package:hissa/src/features/settings/presentation/widgets/theme_popup_button.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  Widget tile(
    BuildContext context, {
    Widget? trailing,
    required String title,
    VoidCallback? ontap,
    Key? key,
  }) {
    return Padding(
     padding: const EdgeInsets.all(3.0),
      child: SettingsTile(
        key: key,
        onTap: ontap,
        style: context.text.bodySmall,
        title: title,
        trailing: trailing,
        color: context.colors.surfaceContainer,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [],
        title: Text('Settings', style: context.text.bodyLarge),
      ),
      body:SingleChildScrollView(child: Column(
        children: [
          tile(
            context,
            title: 'theme',
            trailing: ThemePopupButton(
              key: SettingsKey.themebutton,
              entryItems: [
                PopupMenuItem(value: 'light', child: Text('light')),
                PopupMenuItem(value: 'dark', child: Text('dark')),
              ],
              onSelected: (value) {
                sl<SettingsCubit>().settheme(value);
              },
            ),
          ),
          tile(
            context,
            title: 'Terms of Service',
            ontap: () => LegalNavigation.toterm(context),
            key: SettingsKey.termTile,
          ),
          tile(
            context,
            title: 'Privacy Policy',
            ontap: () => LegalNavigation.toPrivacy(context),
            key: SettingsKey.privacytile,
          ),
          tile(
            context,
            title: 'About',
            ontap: () => LegalNavigation.toAbout(context),
            key: SettingsKey.about,
          ),
        ],
      ),
    ));
  }
}
