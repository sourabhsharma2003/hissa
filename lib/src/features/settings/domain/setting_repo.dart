import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';

abstract class SettingRepo {
  Future<Result<void>> setTheme(SettingEntity data);
  Future<Result<SettingEntity>> getTheme();
}
