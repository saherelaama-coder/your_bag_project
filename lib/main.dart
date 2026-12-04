import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/feature/auth/logout/cubit/log_out_cubit.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';
import 'package:your_bag_project/feature/splash/splash_screen.dart';
import 'package:your_bag_project/firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // FireBaseDataSource fireBaseDataSource = FireBaseDataSource();
  // await fireBaseDataSource.addData();

  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => FavoriteCubit()..getFavorites(),
      ),
      BlocProvider(
        create: (context) => HomeCubit()..getAllBags(),
      ),
      BlocProvider(
        create: (context) => LogOutCubit(),
      ),
    ],
    child: YourBag(),
    ),
  );
}

class YourBag extends StatelessWidget {
  const YourBag({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(450, 1000),
      builder: (context, child) {
        return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      );
      },
    );
  }
}