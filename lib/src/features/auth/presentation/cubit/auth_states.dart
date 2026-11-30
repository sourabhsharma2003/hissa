abstract class AuthStates {}

class AuthInitial extends AuthStates {}

class Authenticating extends AuthStates {}

class Authenticated extends AuthStates {}

class AuthError extends AuthStates {
  final String? error;
   AuthError(this.error);
}
