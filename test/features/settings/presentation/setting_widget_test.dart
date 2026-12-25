import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/main.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/domain/auth_repo.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/auth_use_case.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:hissa/src/features/settings/domain/setting_repo.dart';
import 'package:hissa/src/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:hissa/src/features/settings/presentation/key/settings_key.dart';
import 'package:hissa/src/features/settings/presentation/screen/setting_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../auth/presentation/auth_cubit_test.dart';
import 'settings_cubit_test.dart';

void main() {
  late AuthRepo repo;
  late AuthUseCase authUseCase;
  late SettingRepo settingRepo;

  setUp(() {
    repo = MockAuthRepo();
    authUseCase = AuthUseCase(repo);
    settingRepo = MockSettingsRepo();
    sl.pushNewScope();
    sl.registerLazySingleton(() => AuthCubit(authUseCase));
    sl.registerLazySingleton(() => SettingsCubit(settingRepo));
  });

  tearDown(() {
    sl.popScope();
  });

  group('settings widget', () {
    testWidgets('theme toggle test', (tester) async {
      when(() => repo.verify()).thenAnswer((_) async => Result.success(true));
      when(() => settingRepo.getTheme()).thenAnswer(
        (_) async =>
            Result.success(SettingEntity(appthemeMode: AppthemeMode.light)),
      );
      when(() => settingRepo.setTheme(SettingEntity(appthemeMode: AppthemeMode.dark))).thenAnswer(
        (_) async =>
            Result.success(null),
      );
      when(() => settingRepo.setTheme(SettingEntity(appthemeMode: AppthemeMode.light))).thenAnswer(
        (_) async =>
            Result.success(null),
      );
      await tester.pumpWidget(MainApp());

      await tester.pumpAndSettle();
      final settingbutton = find.byIcon(Icons.settings);

      expect(settingbutton, findsOneWidget); //here it passed
      await tester.tap(settingbutton);
      await tester.pumpAndSettle();
      final settingscreen = find.byType(SettingScreen);
      expect(settingscreen, findsWidgets);
      final themebutton = find.byKey(SettingsKey.themebutton);
      await tester.tap(themebutton);
      await tester.pumpAndSettle();
      final dark = find.text('dark');
      expect(dark, findsWidgets);
      await tester.tap(dark);
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(SettingScreen));
      final theme = Theme.of(context);
      expect(theme.brightness, Brightness.dark);
      await tester.tap(themebutton);
      await tester.pumpAndSettle();
      final light = find.text('light');
      expect(dark, findsWidgets);
      
      await tester.tap(light);
      await tester.pumpAndSettle();
      final newcontext = tester.element(find.byType(SettingScreen));
      final newtheme = Theme.of(newcontext);
      expect(newtheme.brightness, Brightness.light);

    });
  });
}
