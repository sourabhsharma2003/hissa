import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/settings/data/theme_pref.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:hissa/src/features/settings/domain/setting_repo.dart';

class SettingRepoImpl implements SettingRepo {
  final ThemePref themePref;
  const SettingRepoImpl(this.themePref);
  @override
  Future<Result<SettingEntity>> getTheme() async {
    return await themePref.getTheme();
  }

  @override
  Future<Result<void>> setTheme(SettingEntity data) async {
    return themePref.setTheme(data);
  }
}
