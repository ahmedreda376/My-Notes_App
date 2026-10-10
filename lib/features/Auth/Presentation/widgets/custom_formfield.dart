import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';

class CustomFormfield extends StatelessWidget {
  const CustomFormfield({
    super.key,
     this.controller,
    required this.hintText,
    required this.prefexIcon,
    this.isSecure,
    this.suffixIcon,
    this.validator,
  });

  final TextEditingController? controller;
  final String hintText;
  final IconData prefexIcon;
  final bool? isSecure;
  final Widget? suffixIcon;
  final String? Function(String? value)? validator;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: TextFormField(
        validator: validator,
        obscureText: isSecure ?? false,
        controller: controller,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.all(20),
          fillColor: AppThems.formColor,
          filled: true,
          hintText: hintText,
          prefixIcon: Icon(prefexIcon),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
