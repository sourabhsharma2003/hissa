import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/app_shell/key/appshell_widget_key.dart';
import 'package:hissa/src/core/di/service_locator.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/domain/auth_repo.dart';
import 'package:hissa/src/features/auth/domain/auth_use_cases/auth_use_case.dart';
import 'package:hissa/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:hissa/src/features/auth/presentation/key/auth_widget_keys.dart';
import 'package:hissa/src/features/auth/presentation/screen/auth_gate.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/google_service_test.dart';
import 'auth_cubit_test.dart';

void main() {
  late AuthRepo repo;
  late AuthUseCase useCase;

  setUp(() {
    repo = MockAuthRepo();
    useCase = AuthUseCase(repo);
    sl.pushNewScope();
    sl.registerLazySingleton(() => AuthCubit(useCase));
  });

  tearDown(() {
    sl.popScope();
  });

  group('Verify Startup Test', () {
    testWidgets('first startup test no user exits yet', (tester) async {
      when(() => repo.verify()).thenAnswer((_) async => Result.success(false));
      await tester.pumpWidget(MaterialApp(home: AuthGate()));
      await tester.pumpAndSettle();
      final authpage = find.byKey(AuthWidgetKeys.authScreen);
      expect(authpage, findsOneWidget);
    });

    testWidgets('startup when user exists', (tester) async {
      when(() => repo.verify()).thenAnswer((_) async => Result.success(true));
      await tester.pumpWidget(MaterialApp(home: AuthGate()));
      await tester.pumpAndSettle();
      final appshell = find.byKey(AppshellWidgetKey.appshellKey);
      expect(appshell, findsOneWidget);
    });

    testWidgets('catch error when startup', (tester) async {
      when(
        () => repo.verify(),
      ).thenAnswer((_) async => Result.failure('auth error'));
      await tester.pumpWidget(MaterialApp(home: AuthGate()));
      await tester.pump();
      final errordialog = find.byKey(AuthWidgetKeys.authError);
      expect(errordialog, findsOneWidget);
    });
  });

  group('Google sign In test', () {
    testWidgets('success: Google Sign in Screen state flow ', (tester) async {
      final completer = Completer<Result<AuthResponse>>();
      when(() => repo.verify()).thenAnswer((_) async => Result.success(false));
      when(() => repo.signIn()).thenAnswer((_) async => completer.future);
      await tester.pumpWidget(MaterialApp(home: AuthGate()));
      await tester.pumpAndSettle();
      final button = find.byKey(AuthWidgetKeys.googleSigninButton);
      await tester.tap(button);
      await tester.pump();
      final loading = find.byKey(AuthWidgetKeys.authenticating);
      expect(loading, findsAtLeast(1));
      completer.complete(Result.success(MockAuthResponse()));
      await tester.pump();
      expect(find.byKey(AppshellWidgetKey.appshellKey), findsOneWidget);
    });

    testWidgets('failure: Google Sign in Screen state flow ', (tester) async {
      final completer = Completer<Result<AuthResponse>>();
      when(() => repo.verify()).thenAnswer((_) async => Result.success(false));
      when(() => repo.signIn()).thenAnswer((_) async => completer.future);
      await tester.pumpWidget(MaterialApp(home: AuthGate()));
      await tester.pumpAndSettle();
      final button = find.byKey(AuthWidgetKeys.googleSigninButton);
      await tester.tap(button);
      await tester.pump();
      final loading = find.byKey(AuthWidgetKeys.authenticating);
      expect(loading, findsAtLeast(1));
      completer.complete(Result.failure('error'));
      await tester.pump();
      final retrybutton = find.text('Retry');
      expect(retrybutton, findsOneWidget);
      await tester.tap(retrybutton);
      await tester.pumpAndSettle();
      expect(find.byKey(AuthWidgetKeys.authScreen), findsOneWidget);
      expect(retrybutton, findsNothing);
    });
  });
}
