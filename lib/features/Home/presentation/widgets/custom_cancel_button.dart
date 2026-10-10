import 'package:flutter/material.dart';

class CustomCancelButton extends StatelessWidget {
  const CustomCancelButton({super.key, required this.text, required this.text_color, required this.backgroundColor, required this.onTap});

  final String text;
  final Color text_color ;
  final Color backgroundColor ;  

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color:backgroundColor,
          ),
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              textAlign: TextAlign.center,
              text,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: text_color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
