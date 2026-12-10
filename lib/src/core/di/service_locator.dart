import 'package:get_it/get_it.dart';
import 'package:hissa/src/features/auth/di/auth_di.dart';
import 'package:hissa/src/features/settings/di/settings_di.dart';

final sl = GetIt.instance;

Future<void> initDependency() async {
  await authDi();
  await settingsDi();
}
