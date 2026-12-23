import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
    useMaterial3: false,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.black87),
  );

  static final dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: Colors.green,
    ),
    useMaterial3: false,
  );
}
