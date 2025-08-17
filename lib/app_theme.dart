import 'package:flutter/material.dart';

class AppTheme{
  static const Color black=Color(0xFF171717);
  static const Color white=Color(0xFFFFFFFF);
  static const Color grey=Color(0xFFA0A0A0);

  static ThemeData lightTheme=ThemeData();
  static ThemeData darkTheme=ThemeData(
scaffoldBackgroundColor: black,
    appBarTheme: AppBarTheme(
      foregroundColor:white ,
      backgroundColor: black,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,fontWeight: FontWeight.w500,color: white
      )
    ),
    textTheme: TextTheme(titleLarge: TextStyle(
        fontSize: 20,fontWeight: FontWeight.w500,color: white
    ))
  );

}