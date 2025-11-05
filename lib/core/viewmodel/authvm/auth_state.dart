abstract class AuthState {


}

class Authenticating extends AuthState{}
class Authenticated extends AuthState{}
class NotAuthroized extends AuthState{}
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}