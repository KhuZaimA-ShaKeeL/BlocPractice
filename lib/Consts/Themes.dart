import 'package:flutter/material.dart';

class Themes {
  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: Colors.deepPurple,
      onPrimary: Colors.deepPurple,
      secondary: Colors.deepOrange,
      onSecondary: Colors.deepOrange,
      error: Colors.red,
      onError: Colors.red,
      surface: Colors.white,
      onSurface: Colors.black,
    ),

    appBarTheme: AppBarTheme(
      color: Colors.blue,
      titleTextStyle: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      centerTitle: true,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: Colors.deepPurple.shade200,
      onPrimary: Colors.deepPurple.shade200,
      secondary: Colors.deepOrange.shade200,
      onSecondary: Colors.deepOrange.shade200,
      error: Colors.red.shade400,
      onError: Colors.red.shade400,
      surface: Colors.grey.shade800,
      onSurface: Colors.white,
    ),
  //  brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      color: Colors.blueGrey,
      titleTextStyle: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      centerTitle: true,
    ),
  );
}
