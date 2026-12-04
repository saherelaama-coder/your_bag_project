import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/colors_manger.dart';

class AppButtun extends StatelessWidget {
  final String text;
  final Function() onpress;
  const AppButtun({
    super.key, required this.text, required this.onpress,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350.w,
      height: 60.h,
      child: ElevatedButton(
        onPressed: onpress,
        style: ElevatedButton.styleFrom(
        foregroundColor: ColorsManger.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16)
        ),
      ),
        child: Text(text),
      ),
    );
  }
}