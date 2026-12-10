import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/settings/data/theme_pref.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:mocktail/mocktail.dart';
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
      final mockthemepref = Mockthemepref();
      when(
        () => mockthemepref.getTheme(),
      ).thenAnswer((_) async => Failure('storage error'));
      final result = await mockthemepref.getTheme();
      expect(result.failure, true);
    });
  });
}

class Mockthemepref extends Mock implements ThemePref {}
