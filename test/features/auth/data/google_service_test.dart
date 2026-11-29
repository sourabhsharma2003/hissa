import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/data/google_service.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helper/auth_errors.dart';

void main() {
  late GoogleSignIn googleSignIn;
  late SupabaseClient supabaseClient;
  late AppGoogleService appGoogleService;
  late MockGoogleAuthentication authentication;
  late MockGoogleSignAccount account;
  late MockGoTrueClient mockGoTrueClient;
  setUp(() {
    googleSignIn = MockGoogleSignIn();
    supabaseClient = MockSupaBaseClient();
    account = MockGoogleSignAccount();
    authentication = MockGoogleAuthentication();
    appGoogleService = AppGoogleService(googleSignIn, supabaseClient);
    mockGoTrueClient = MockGoTrueClient();
  });
  void stub(String token) {
    when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);
    when(() => account.authentication).thenReturn(authentication);
    when(() => authentication.idToken).thenReturn(token);
  }

  group('gettoken', () {
    test('gettoken : success', () async {
      stub(AuthTest.token);
      final result = await appGoogleService.gettoken();
      expect(result.data, AuthTest.token);
    });

    test('gettoken : failure', () async {
      stub('');
      final result = await appGoogleService.gettoken();
      expect(result.error, isNotEmpty);
    });
  });

  group('signIn', () {
    test('signIn : success', () async {
      stub(AuthTest.token);
      when(() => supabaseClient.auth).thenReturn(mockGoTrueClient);
      when(
        () => mockGoTrueClient.signInWithIdToken(
          provider: OAuthProvider.google,
          idToken: AuthTest.token,
        ),
      ).thenAnswer((_) async => MockAuthResponse());
      final result = await appGoogleService.signIn();
     
      expect(result.data, isNotNull);
    });
    test('signIn : token failure', () async {
      stub('');
     
      final result = await appGoogleService.signIn();
     
      expect(result.error, isNotEmpty);
    });
    test('signIn : wrong token', () async {
      stub(AuthTest.token);
      when(() => supabaseClient.auth).thenReturn(mockGoTrueClient);
      when(
        () => mockGoTrueClient.signInWithIdToken(
          provider: OAuthProvider.google,
          idToken: AuthTest.token,
        ),
      ).thenThrow((_) async => Result.failure('Wrong token'));
      final result = await appGoogleService.signIn();
     
      expect(result.error, isNotNull);
    });
  });
}

class MockGoogleSignIn extends Mock implements GoogleSignIn {}

class MockSupaBaseClient extends Mock implements SupabaseClient {}

class MockGoogleSignAccount extends Mock implements GoogleSignInAccount {}

class MockGoogleAuthentication extends Mock
    implements GoogleSignInAuthentication {}

class MockGoTrueClient extends Mock implements GoTrueClient {}

class MockAuthResponse extends Mock implements AuthResponse {}
