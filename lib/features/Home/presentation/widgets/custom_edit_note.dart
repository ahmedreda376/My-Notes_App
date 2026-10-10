import 'package:flutter/material.dart';

class CustomEditNote extends StatelessWidget {
  const CustomEditNote({super.key, required this.text, required this.icon});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25, top: 10, bottom: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [Icon(icon,), SizedBox(width: 15), Text(text)]),
          Icon(Icons.arrow_right_outlined, size: 35),
        ],
      ),
    );
  }
}
