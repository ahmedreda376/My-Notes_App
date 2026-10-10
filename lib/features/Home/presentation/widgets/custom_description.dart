import 'package:flutter/material.dart';

class CustomDescription extends StatelessWidget {
  const CustomDescription({
    super.key,
    required this.text,
    required this.icon,
    required this.controller,
  });

  final String text;
  final IconData icon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          TextFormField(
            controller: controller,
               validator: (value) {
          if (value!.isEmpty) {
            return 'Description is Required  ';
          }else if ( value.length <= 20){
            return 'Length Should Be More Than 20';
          }

          return null;
        },
            maxLength: 500,

            maxLines: 8,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 34,
                vertical: 17,
              ),
              // prefix: ,
              filled: true,
              fillColor: const Color.fromARGB(255, 236, 228, 228),
              hintText: text,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          Positioned(top: 17, left: 17 / 2, child: Icon(icon, size: 17)),
        ],
      ),
    );
  }
}
