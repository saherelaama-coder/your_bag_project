import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/core/style_manger.dart';
import 'package:your_bag_project/core/widgets/app_buttun.dart';
import 'package:your_bag_project/feature/auth/login/cubit/login_cubit.dart';
import 'package:your_bag_project/feature/auth/login/cubit/states.dart';
import 'package:your_bag_project/feature/auth/login/widgets/donnot_have_an_account_yet.dart';
import 'package:your_bag_project/feature/auth/login/widgets/log_in_text_field_section.dart';
import 'package:your_bag_project/feature/auth/logout/cubit/log_out_cubit.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/home/home_screen.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = true;

  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.primary,
      body: BlocListener<LoginCubit, LoginStates>(
        listener: (context, state) {
          if(state is LoginSuccess){
             ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Login Success'),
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
          else if(state is LoginError){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: Colors.red,
            ),
          );
        } 
        else if(state is LoginLoading){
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
                  child: Text('login',style: StyleManger.white30bold)),
                  SizedBox(height: 15.h,),
                
                LogInTextFieldSection(
                emailController: emailController,
                passwordController: passwordController
              ),
            
            
                SizedBox(height: 30.h,),
                DonnotHaveAnAccountYet(),
            
                SizedBox(height: 80.h,),
            
                AppButtun(text: 'Login', onpress: (){
                   
                  if(_formKey.currentState!.validate()){
                   context.read<LoginCubit>().login(
                    email: emailController.text,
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