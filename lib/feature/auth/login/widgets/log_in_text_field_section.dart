import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/validators/login_validators.dart';
import 'package:your_bag_project/feature/auth/widget/custom_text_field_section.dart';

class LogInTextFieldSection extends StatelessWidget {
  const LogInTextFieldSection({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFieldSection(
          label: 'email',
          controller: emailController,
          validator:  (value) => LoginValidators.emailValidator(value),
        ),
        SizedBox(height: 15.h,),
        CustomTextFieldSection(
          label: 'password',
          controller: passwordController,
          validator: (value)=> LoginValidators.passwordValidator(value),
        ),
      ],
    );
  }
}