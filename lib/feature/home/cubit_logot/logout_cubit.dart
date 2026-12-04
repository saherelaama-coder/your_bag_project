import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_bag_project/core/data_source/fire_base_data_source.dart';
import 'package:your_bag_project/feature/home/cubit_logot/states.dart';

class LogoutCubit extends Cubit<LogOutStates>{
  LogoutCubit() : super(LogOutInitial());
  FireBaseDataSource firebase = FireBaseDataSource();

  Future<void> logOut()async{
    emit(LogOutLoading());
    try{
      await firebase.logOut();
      emit(LogOutSuccess());
    }catch(error){
      emit(LogOutFailed(message: error.toString()));
    }
  }
}