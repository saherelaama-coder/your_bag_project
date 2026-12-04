import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/core/widgets/app_buttun.dart';
import 'package:your_bag_project/feature/auth/login/cubit/login_cubit.dart';
import 'package:your_bag_project/feature/auth/login/login_screen.dart';


class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.primary,
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Center(
            child: Image.asset(
              'assets/onboarding_screen.png',
              height: 350.h,
            ),
          ),

          SizedBox(height: 100.h,),

          AppButtun(
            text: 'Start',
            onpress: (){
              Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => BlocProvider(
                  create: (context) => LoginCubit(),
                  child: LoginScreen()),
                ),
              );
            }
          ),
        ],
      ),
    );
  }
}

