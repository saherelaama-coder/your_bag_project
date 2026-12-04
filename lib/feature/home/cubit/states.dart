import 'package:your_bag_project/feature/home/model/bag_model.dart';

sealed class HomeStates{}

class HomeInitial extends HomeStates{}

class HomeLoading extends HomeStates{}

class HomeSuccess extends HomeStates{
  final List<BagModel> bagData;
  HomeSuccess({required this.bagData,});
}

class HomeFailed extends HomeStates{
  final String message;
  HomeFailed({required this.message});
}