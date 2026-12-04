import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/core/style_manger.dart';

class ItemCategory extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Function() onTap;
  
  const ItemCategory({
    super.key,
    required this.text, required this.isSelected, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150.w,
        margin: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected? ColorsManger.primary : Colors.grey.withValues(alpha: 1),
          borderRadius: BorderRadius.circular(15)
        ),
        child: Center(child: Text(text, style: StyleManger.white17,)),
      ),
    );
  }
}