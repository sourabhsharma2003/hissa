import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:hissa/src/features/settings/domain/setting_repo.dart';
import 'package:hissa/src/features/settings/presentation/cubit/setting_state.dart';

class SettingsCubit extends Cubit<SettingState> {
  final SettingRepo repo;
  SettingsCubit(this.repo) : super(SettingState());

  Future<void> settheme(String theme) async {
    final mode = switch (theme) {
      'light'=>AppthemeMode.light,
      'dark'=>AppthemeMode.dark,
      
      _=>AppthemeMode.light
    };
    final result = await repo.setTheme(SettingEntity(appthemeMode:mode));
    if (result.failure) {
      emit(state.copyWith(error: result.error));
      return;
    }
    emit(state.copyWith(appthemeMode: mode, error: null));
  }

  Future<void> gettheme() async {
    final result = await repo.getTheme();
    if (result.failure) {
      emit(state.copyWith(error: result.error));
      return;
    }
    emit(state.copyWith(appthemeMode: result.data?.appthemeMode, error: null));
  }
}
