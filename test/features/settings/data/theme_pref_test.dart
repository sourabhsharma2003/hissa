import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/features/settings/data/theme_pref.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late ThemePref themePref;
  setUp(() {
    themePref = ThemePref();
  });
  group('themepref data', () {
    test('default theme test ', () async {
      SharedPreferences.setMockInitialValues({});

      final result = await themePref.getTheme();
      expect(result.data!.appthemeMode, AppthemeMode.light);
    });

    test('setting theme test', () async {
      SharedPreferences.setMockInitialValues({});
      await themePref.setTheme(SettingEntity(appthemeMode: AppthemeMode.dark));
      final result = await themePref.getTheme();
      expect(result.data!.appthemeMode, AppthemeMode.dark);
    });

    test('through error', () async {
      final result = await themePref.getTheme();
      expect(result.failure, true);
    });
  });
}
