import 'package:flutter/material.dart';
import 'package:hissa/src/core/app_shell/widget/custom_scaffold.dart';
import 'package:hissa/src/features/business/presentation/key/business_widget_key.dart';
import 'package:hissa/src/features/business/presentation/screen/business_screen.dart';
import 'package:hissa/src/features/requests/presentation/key/request_key.dart';
import 'package:hissa/src/features/requests/presentation/screen/requests_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final ValueNotifier<int> selectedIndex = ValueNotifier(0);

  @override
  void dispose() {
    selectedIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      pages: [
        BusinessScreen(key: BusinessWidgetKey.businessScreen),
        RequestsScreen(key: RequestWidgetKey.requestScreen),
      ],
      navigtionlist: [
        NavigationList(icon: Icons.storefront, title: 'Business'),
        NavigationList(icon: Icons.inbox, title: 'Requests'),
      ],
      onNavigationTap: (index) {
        selectedIndex.value = index!;
      },
      selectedIndex: selectedIndex,
    );
  }
}
