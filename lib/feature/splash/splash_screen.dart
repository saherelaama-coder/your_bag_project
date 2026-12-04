import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/feature/auth/login/cubit/login_cubit.dart';
import 'package:your_bag_project/feature/auth/login/login_screen.dart';
import 'package:your_bag_project/feature/auth/logout/cubit/log_out_cubit.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/home/home_screen.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';
import 'package:your_bag_project/feature/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5),() async{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      bool firstTime = sharedPreferences.getBool('first_time')?? true;
      final user = FirebaseAuth.instance.currentUser;

      if(firstTime){
        await sharedPreferences.setBool('first_time', false);
        if(!mounted) return;
        Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => OnboardingScreen(),),
        );
      } 
      else if(user == null){
        if(!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BlocProvider(create:(context) => LoginCubit(),
          child: LoginScreen(),
          ),
          ),
        );
      }
      else{
         if(!mounted) return;
        Navigator.pushReplacement(
          context, MaterialPageRoute(
            builder: (context) => MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => HomeCubit()..getAllBags(),
                ),
                BlocProvider(
                  create: (context) => LogOutCubit(),
                ),
                BlocProvider(
                  create: (context) => FavoriteCubit()..getFavorites(),
                ),
              ],
              child: HomeScreen()
            ),
          ),
        );
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.primary,
      body: Center(
        child: Image.asset(
          'assets/splash_screen.png',
        ),
      ),
    );
  }
}