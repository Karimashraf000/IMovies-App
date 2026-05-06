import 'package:flutter/material.dart';

class AppTheme {
  // ignore: non_constant_identifier_names
  static final Theme = ThemeData(
    scaffoldBackgroundColor: Color(0xFF131313),
    primaryColor: Color(0xFFE50914),
    primaryColorLight: Color(0xFFE9BCB6),

    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 14),
    ),
    fontFamily: 'Oswald',
    iconTheme: const IconThemeData(color: Colors.white),
  );
}
