import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemePref {
  Future<Result<void>> setTheme(SettingEntity data) async {
    try {
      final pref = await SharedPreferences.getInstance();
      await pref.setString('theme', data.appthemeMode.name);
      return Success(null);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  Future<Result<SettingEntity>> getTheme() async {
    try {
      final pref = await SharedPreferences.getInstance();
      final theme = pref.getString('theme');
      final AppthemeMode mode = switch (theme) {
        'light' => AppthemeMode.light,
        'dark' => AppthemeMode.dark,
        _ => AppthemeMode.light,
      };
      return Success(SettingEntity(appthemeMode: mode));
    } catch (e) {
      return Failure(e.toString());
    }
  }
}
