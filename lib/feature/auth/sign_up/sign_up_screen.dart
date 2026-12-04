import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/core/style_manger.dart';
import 'package:your_bag_project/core/widgets/app_buttun.dart';
import 'package:your_bag_project/feature/auth/sign_up/cubit/sign_up_cubit.dart';
import 'package:your_bag_project/feature/auth/sign_up/cubit/states.dart';
import 'package:your_bag_project/feature/auth/sign_up/widget/sign_up_text_field_section.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/home/home_screen.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.primary,
      appBar: AppBar(
        backgroundColor: ColorsManger.primary,
        title: Text(
          'Create Account',
          style: StyleManger.white30w400
        ),
      ),
      body: BlocListener<SignUpCubit,SignupStates>(
        listener: (context, state) {
          if(state is SignupSuccess){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Signup Succeeded'),
                backgroundColor: Color(0xff40707C),
              ),
            );
            Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (context) => HomeCubit()..getAllBags(),
                    ),
                    BlocProvider(
                      create: (context) => FavoriteCubit()..getFavorites(),
                    ),
                  ],
                  child: HomeScreen()),),
            );
          }
          if(state is SignupError){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.blue,
              ),
            );
          }
          if(state is SignupLoading){
           showDialog(
            context: context,
            builder: (context) => Center(child: CircularProgressIndicator(),),
          );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Align(
                  alignment: .topLeft,
                  child: Text('sign up', style: StyleManger.white30bold,)),
                  SizedBox(height: 15.h,),
            
                  SignUpTextFieldSection(
                    emailController: emailController,
                    nameController: nameController,
                    passwordController: passwordController
                  ),
            
                SizedBox(height: 50.h,),
            
                AppButtun(text: 'Sign up', onpress: (){
                  if(_formKey.currentState!.validate()){
                    context.read<SignUpCubit>().signUp(
                      email: emailController.text,
                      name: nameController.text,
                      password: passwordController.text,
                    );
                  }
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
