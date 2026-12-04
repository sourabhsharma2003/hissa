sealed class AuthStates {
  const AuthStates();
}

class AuthInitial extends AuthStates {
  const AuthInitial();
}

class Authenticating extends AuthStates {
  const Authenticating();
}

class Authenticated extends AuthStates {
  const Authenticated();
}

class AuthError extends AuthStates {
  final String? error;
  const AuthError(this.error);
}