import 'package:flutter/material.dart';

class AppTheme {
  // Base colors
  static const primaryColor = Colors.indigo;
  static final lightBackground = Colors.white.withOpacity(0.9);
  static const darkBackground = Color(0xFF121212);

  // Text colors
  static const lightTextColor = Colors.black87;
  static const darkTextColor = Colors.white70;

  // 🌟 Custom state colors
  static const selectedColorLight = Color(0xFF3949AB); // Indigo shade
  static const unselectedColorLight = Colors.grey;

  static const selectedColorDark = Color(0xFF90CAF9); // Light blue shade
  static const unselectedColorDark = Colors.grey;

  static ThemeData lightTheme(Locale locale) {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBackground,
      fontFamily: locale.languageCode == 'ar' ? 'ElMessiri' : 'NotoSans',
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: primaryColor,
        brightness: Brightness.light,
      ).copyWith(
        background: lightBackground,
        primary: selectedColorLight,
        secondary: unselectedColorLight,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: lightTextColor),
        bodyMedium: TextStyle(color: lightTextColor),
      ),
      iconTheme: const IconThemeData(color: unselectedColorLight),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: selectedColorLight,
        unselectedItemColor: unselectedColorLight,
        backgroundColor: lightBackground,
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: selectedColorLight,
        unselectedLabelColor: unselectedColorLight,
        indicatorColor: selectedColorLight,
      ),
    );
  }

  static ThemeData darkTheme(Locale locale) {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      fontFamily: locale.languageCode == 'ar' ? 'ElMessiri' : 'NotoSans',
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: primaryColor,
        brightness: Brightness.dark,
      ).copyWith(
        background: darkBackground,
        primary: selectedColorDark,
        secondary: unselectedColorDark,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: darkTextColor),
        bodyMedium: TextStyle(color: darkTextColor),
      ),
      iconTheme: const IconThemeData(color: unselectedColorDark),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: selectedColorDark,
        unselectedItemColor: unselectedColorDark,
        backgroundColor: darkBackground,
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: selectedColorDark,
        unselectedLabelColor: unselectedColorDark,
        indicatorColor: selectedColorDark,
      ),
    );
  }
}
