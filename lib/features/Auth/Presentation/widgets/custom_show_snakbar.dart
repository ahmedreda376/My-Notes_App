import 'package:flutter/material.dart';

void showsnakbar ({
  required BuildContext context,
  required String title ,
  required Color color 
}
){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: 
  
  Text(title , textAlign: TextAlign.center,),
  backgroundColor: color, 
  ));
}