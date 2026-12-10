import 'package:hissa/src/features/settings/domain/setting_entity.dart';

class SettingState {
  final String? error;
  final AppthemeMode appthemeMode;
  const SettingState({
    this.appthemeMode = AppthemeMode.light,
    this.error,
  });

  SettingState copyWith({AppthemeMode? appthemeMode, String? error}) {
    return SettingState(
      appthemeMode: appthemeMode ?? this.appthemeMode,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SettingState &&
            other.appthemeMode == appthemeMode &&
            other.error == error;
  }

  @override
  int get hashCode => Object.hash(appthemeMode, error);
}
