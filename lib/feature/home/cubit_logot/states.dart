sealed class LogOutStates{}

class LogOutInitial extends LogOutStates{}

class LogOutLoading extends LogOutStates{}

class LogOutSuccess extends LogOutStates{}

class LogOutFailed extends LogOutStates{
  final String message;
  LogOutFailed({required this.message});
}