import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_bag_project/core/data_source/fire_base_data_source.dart';
import 'package:your_bag_project/feature/auth/sign_up/cubit/states.dart';

class SignUpCubit extends Cubit<SignupStates>{
  SignUpCubit() : super(Signupinitial());
  FireBaseDataSource fireBaseDataSource = FireBaseDataSource();

  Future<void> signUp({
    required String email,
    required String name,
    required String password,
  }) async{
    emit(SignupLoading());
    try{
      await fireBaseDataSource.signUp(email: email, name: name, password: password);
      emit(SignupSuccess());
    }catch(error){
      emit(SignupError(error: error.toString()));
    }
  }
}