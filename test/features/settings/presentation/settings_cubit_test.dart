import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/settings/domain/setting_entity.dart';
import 'package:hissa/src/features/settings/domain/setting_repo.dart';
import 'package:hissa/src/features/settings/presentation/cubit/setting_state.dart';
import 'package:hissa/src/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

void main() {
  late SettingRepo repo;
  late SettingsCubit settingsCubit;
  setUp(() {
    repo = MockSettingsRepo();
    settingsCubit = SettingsCubit(repo);
  });
  tearDown(() {

  });
  group('Settings Cubit theme test', () {
    test('Default theme state', () async {
      expect(
        settingsCubit.state,
        const SettingState(appthemeMode: AppthemeMode.light, error: null),
      );
    });

    blocTest(
      'set theme sate',
      setUp: () {
        when(
          () => repo.setTheme(SettingEntity(appthemeMode: AppthemeMode.dark)),
        ).thenAnswer((_) async => Result.success(null));
      },
      build: () => settingsCubit,

      act: (cubit) =>
          cubit.settheme('dark'),
      expect: () => [
        const SettingState(appthemeMode: AppthemeMode.dark, error: null),
      ],
    );

    blocTest(
      'catch error while set theme sate',
      setUp: () {
        when(
          () => repo.setTheme(SettingEntity(appthemeMode: AppthemeMode.dark)),
        ).thenAnswer((_) async => Failure('error'));
      },
      build: () => settingsCubit,

      act: (cubit) =>
          cubit.settheme('dark'),
      expect: () => [
        const SettingState( error: 'error'),
      ],
    );
  
  
    blocTest(
      'get persisted theme',
      setUp: () => when(() => repo.getTheme(),).thenAnswer((_)async=>Success(SettingEntity(appthemeMode: AppthemeMode.dark))),
      build: () => settingsCubit,
      act: (cubit) => cubit.gettheme(),
      expect: () => [
        const SettingState(appthemeMode: AppthemeMode.dark, error: null),
      ],
    );

    
  });
}

class MockSettingsRepo extends Mock implements SettingRepo {}
