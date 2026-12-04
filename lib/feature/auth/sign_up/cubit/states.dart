sealed class SignupStates{}

class Signupinitial extends SignupStates{}

class SignupLoading extends SignupStates{}

class SignupSuccess extends SignupStates{}

class SignupError extends SignupStates{
  final String error;

  SignupError({required this.error});
}