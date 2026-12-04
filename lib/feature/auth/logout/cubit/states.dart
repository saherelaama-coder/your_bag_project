sealed class LogoutStates{}

class LogoutInitial extends LogoutStates{}

class LogoutLoading extends LogoutStates{}

class Logoutsuccess extends LogoutStates{}

class Logoutfailed extends LogoutStates{
  final String error;
  Logoutfailed({required this.error});
}