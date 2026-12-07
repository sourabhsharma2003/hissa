class AuthState {
  final String? error;
  final AuthPageState authPageState;
  const AuthState({this.authPageState = AuthPageState.initial, this.error});

  AuthState copyWith({String? error, AuthPageState? authPageState}) {
    return AuthState(
      authPageState: authPageState ?? this.authPageState,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AuthState &&
        other.authPageState == authPageState &&
        other.error == error;
  }

  @override
  int get hashCode => Object.hash(authPageState, error);
}

enum AuthPageState { initial, authenticating, authenticated }
