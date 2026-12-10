
class SettingEntity {
  final AppthemeMode appthemeMode;
  const SettingEntity({required this.appthemeMode});

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SettingEntity && other.appthemeMode == appthemeMode;
  }

  @override
  int get hashCode => Object.hashAll([appthemeMode]);
}

enum AppthemeMode { light, dark }
