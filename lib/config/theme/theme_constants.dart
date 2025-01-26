import 'package:flutter/material.dart';

ThemeData lightThemeData = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: Colors.green,
  ),
  useMaterial3: false,

  // appbar
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black87,
  ),
);

ThemeData darkThemeData = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: Colors.green,
  ),
  useMaterial3: false,
);
