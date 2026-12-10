import 'package:flutter/material.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:hissa/src/features/settings/presentation/widgets/theme_popup_button.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ThemePopupButton(
        entryItems: [
          PopupMenuItem(value: 'light', child: Text('light')),
          PopupMenuItem(value: 'dark', child: Text('dark')),
        ],
        onSelected: (value) {
          sl<SettingsCubit>().settheme(value);
        },
      ),
    );
  }
}
