import 'package:flutter/material.dart';

class AppThemes {
  static final light = ThemeData(
    primaryColor: const Color.fromARGB(255, 74, 175, 247),
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black), // IconThemeData
    ), // AppBarTheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 74, 175, 247),
      primary: const Color.fromARGB(0, 72, 72, 188),
      brightness: Brightness.light,
      surface: Colors.white,
    ), // ColorScheme.fromSeed
    cardColor: Colors.white,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color.fromARGB(0, 68, 68, 233),
      unselectedItemColor: Colors.grey,
    ), // BottomNavigationBarThemeData
  );
  static final dark = ThemeData(
    primaryColor: const Color.fromARGB(255, 88, 104, 223),
    scaffoldBackgroundColor: const Color(0xff121212),
    brightness: Brightness.dark,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff121212),
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white), // IconThemeData
    ), // AppBarTheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(0, 59, 113, 201),
      primary: const Color.fromARGB(255, 77, 152, 236),
      brightness: Brightness.dark,
      surface: const Color(0xff1E1E1E),
    ), // ColorScheme.fromSeed
    cardColor: const Color(0xff1E1E1E),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xff1E1E1E),
      selectedItemColor: Color.fromARGB(255, 68, 139, 232),
      unselectedItemColor: Colors.grey,
    ), // BottomNavigationBarThemeData
  );
}
