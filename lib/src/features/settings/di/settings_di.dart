import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/features/settings/data/setting_repo_impl.dart';
import 'package:hissa/src/features/settings/data/theme_pref.dart';
import 'package:hissa/src/features/settings/presentation/cubit/settings_cubit.dart';

Future<void> settingsDi() async {
  sl.registerLazySingleton<ThemePref>(() => ThemePref());
  sl.registerLazySingleton<SettingRepoImpl>(
    () => SettingRepoImpl(sl<ThemePref>()),
  );
  sl.registerLazySingleton(() => SettingsCubit(sl<SettingRepoImpl>()));
}
