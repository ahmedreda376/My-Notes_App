import 'package:flutter/material.dart';

class CustomForm extends StatelessWidget {
  const CustomForm({
    super.key,
    required this.text,
    required this.icon,
    this.controller,
  });

  final String text;
  final IconData icon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        validator: (value) {
          if (value!.isEmpty) {
            return 'Title is Required ';
          }else if ( value.length <= 3){
            return 'Length Should Be More Than 3';
          }

          return null;
        },
        controller: controller,

        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(17),
          filled: true,
          fillColor: const Color.fromARGB(255, 236, 228, 228),
          prefixIcon: Icon(icon, size: 17),
          hintText: text,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
