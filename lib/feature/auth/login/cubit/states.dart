sealed class LoginStates{}

class Logininitial extends LoginStates{}

class LoginLoading extends LoginStates{}

class LoginSuccess extends LoginStates{}

class LoginError extends LoginStates{
  final String error;

  LoginError({required this.error});
}