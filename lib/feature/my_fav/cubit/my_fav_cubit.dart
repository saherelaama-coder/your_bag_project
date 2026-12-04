import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_bag_project/core/data_source/fire_base_data_source.dart';
import 'package:your_bag_project/feature/my_fav/cubit/states.dart';

class FavoriteCubit extends Cubit<FavoriteStates> {
  FavoriteCubit() : super(FavoriteInitial());

  FireBaseDataSource dataSource = FireBaseDataSource();

  List<String> favorites = [];

  Future<void> getFavorites() async {
    emit(FavoriteLoading());

    try {
      favorites = await dataSource.getFavorites();
      emit(FavoriteSuccess(
        List.from(favorites),
      ));
    } catch (e) {
      emit(FavoriteFailed(e.toString()),);
    }
  }

  Future<void> toggleFavorite(String bagId) async {
    await dataSource.toggleFavorite(bagId);

    if (favorites.contains(bagId)) {
      favorites.remove(bagId);
    } else {
      favorites.add(bagId);
    }

     print('after = $favorites');

    emit(
      FavoriteSuccess(
        List.from(favorites),
      ),
    );
  }

  bool isFavorite(String bagId) {
    return favorites.contains(bagId);
  }
}