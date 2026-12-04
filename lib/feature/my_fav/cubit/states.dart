sealed class FavoriteStates {}

class FavoriteInitial extends FavoriteStates {}

class FavoriteLoading extends FavoriteStates {}

class FavoriteSuccess extends FavoriteStates {
  final List<String> favorites;

  FavoriteSuccess(this.favorites);
}

class FavoriteFailed extends FavoriteStates {
  final String error;

  FavoriteFailed(this.error);
}
