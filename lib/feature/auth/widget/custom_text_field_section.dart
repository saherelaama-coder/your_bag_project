import 'package:flutter/material.dart';

class CustomTextFieldSection extends StatelessWidget {
  final String label;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  const CustomTextFieldSection({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
  });


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey),
      ),
        focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.white)
      ),
        prefixIcon: Icon(Icons.mail, color: Colors.white,),
        labelText: label,
        labelStyle: TextStyle(color: Colors.white),
      ),
    );
  }
}