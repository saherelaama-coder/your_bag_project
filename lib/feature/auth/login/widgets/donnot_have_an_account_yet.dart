import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/style_manger.dart';
import 'package:your_bag_project/feature/auth/sign_up/cubit/sign_up_cubit.dart';
import 'package:your_bag_project/feature/auth/sign_up/sign_up_screen.dart';

class DonnotHaveAnAccountYet extends StatelessWidget {
  const DonnotHaveAnAccountYet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .end,
      children: [
        Text("don't have an account?", 
        style: StyleManger.white30bold.copyWith(fontSize: 20.sp)
      ),
        TextButton(onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => SignUpCubit(),
                child: SignUpScreen(),
              ),
            ),
          );
        }, child: Text('Sign up',
        style: StyleManger.white30bold.copyWith(fontSize: 15.sp, fontWeight: .w600)
        ),),
      ],
    );
  }
}