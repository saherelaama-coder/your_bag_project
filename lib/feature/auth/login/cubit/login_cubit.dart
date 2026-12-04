import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_bag_project/core/data_source/fire_base_data_source.dart';
import 'package:your_bag_project/feature/auth/login/cubit/states.dart';

class LoginCubit extends Cubit<LoginStates>{
  LoginCubit() : super(Logininitial());
  FireBaseDataSource fireBaseDataSource = FireBaseDataSource();

  Future<void> login(
    {
      required String email,
      required String password,
    }
  ) async{
    try{
      emit(LoginLoading());
      await fireBaseDataSource.logIn(email: email, password: password);
      emit(LoginSuccess());
    }catch(error){
      emit(LoginError(error: error.toString()));
    }
  }
}