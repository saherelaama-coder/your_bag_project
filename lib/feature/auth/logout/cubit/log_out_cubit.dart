import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_bag_project/core/data_source/fire_base_data_source.dart';
import 'package:your_bag_project/feature/auth/logout/cubit/states.dart';

class LogOutCubit extends Cubit<LogoutStates>{
  LogOutCubit() : super(LogoutInitial());
  FireBaseDataSource fireBaseDataSource = FireBaseDataSource();

  Future<void> logOut() async{
    try{
      emit(LogoutLoading());
      await fireBaseDataSource.logOut();
      emit(Logoutsuccess());
    }catch(error){
      emit(Logoutfailed(error: error.toString()));
    }
  }
}