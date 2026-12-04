import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:your_bag_project/core/data_source/fire_base_data_source.dart';
import 'package:your_bag_project/feature/home/cubit/states.dart';
import 'package:your_bag_project/feature/home/model/bag_model.dart';

class HomeCubit extends Cubit<HomeStates>{
  HomeCubit() : super(HomeInitial());
  FireBaseDataSource firebase = FireBaseDataSource();
  List<BagModel> allBags = [];
  List<BagModel> filteredBags = [];
  
  Future<void> getAllBags()async{
    emit(HomeLoading());
    try{
       allBags = await firebase.getAllBags();
       emit(HomeSuccess(bagData: allBags));
    }catch(error){
      emit(HomeFailed(message: error.toString()));
    }
  }

  void filteringBags(String bagType){
    emit(HomeLoading());
    try{
      if(bagType == 'all'){
        emit(HomeSuccess(bagData: allBags));
      }
      else{
        filteredBags = allBags.where((bag)=> bag.bagType == bagType).toList();
        emit(HomeSuccess(bagData: filteredBags));
      }
    }catch(e){
      emit(HomeFailed(message: e.toString()));
    }
  }

  Future<void> openUrl(String url) async {
  await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.externalApplication,
  );
}
}