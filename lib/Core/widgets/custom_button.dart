import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.name, required this.onpressed});

  final String name;
  final VoidCallback onpressed ; 

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(20),
      child: SizedBox(
        width: double.infinity,
        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15)
          ),
          onPressed: onpressed,
          color: AppThems.PrimaryColor,
          padding: EdgeInsets.all(20),
          child: Text(name , style: TextStyle(color: Colors.white),),
        ),
      ),
    );
  }
}
