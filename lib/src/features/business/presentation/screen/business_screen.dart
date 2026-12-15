import 'package:flutter/material.dart';
import 'package:hissa/src/features/settings/navigation/setting_navigation.dart';

class BusinessScreen extends StatelessWidget {
  const BusinessScreen({super.key});

  Widget topRightRow(BuildContext context) {
    return Row(
      mainAxisAlignment: .end,
      children: [
        IconButton(
          onPressed: () {
            SettingsNavigation.topage(context);
          },
          icon: const Icon(Icons.settings),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(crossAxisAlignment: .start, children: [topRightRow(context)]),
    );
  }
}
