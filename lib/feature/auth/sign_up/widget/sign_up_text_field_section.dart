import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/validators/signup_validators.dart';
import 'package:your_bag_project/feature/auth/widget/custom_text_field_section.dart';

class SignUpTextFieldSection extends StatelessWidget {
  const SignUpTextFieldSection({
    super.key,
    required this.emailController,
    required this.nameController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController nameController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFieldSection(
          label: 'email',
          controller: emailController,
          validator:  (value) => SignupValidators.emailValidator(value),
        ),
        SizedBox(height: 15.h,),
        CustomTextFieldSection(
          label: 'name',
          controller: nameController,
          validator: (value)=> SignupValidators.nameValidator(value),
        ),
        SizedBox(height: 15.h,),
        CustomTextFieldSection(
          label: 'password',
          controller: passwordController,
          validator: (value)=> SignupValidators.passwordValidator(value),
        ),
      ],
    );
  }
}