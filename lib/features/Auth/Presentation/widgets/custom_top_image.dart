import 'package:flutter/material.dart';

class CustomTopImage extends StatelessWidget {
  const CustomTopImage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 50,),
          Image.asset('images/note_logo.png', width: 160, height: 160 ,fit: BoxFit.contain,),
          Text(
            title,
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
