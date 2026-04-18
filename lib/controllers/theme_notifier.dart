import 'package:flutter/material.dart';

class ThemeNotifier extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ThemeData get currentTheme {
    return _isDarkMode
        ? ThemeData(
            brightness: Brightness.dark,
            primaryColor: Color(0xFF001F3F),
            scaffoldBackgroundColor: Color(0xFF001B2E),
            appBarTheme: AppBarTheme(backgroundColor: Color(0xFF001F3F)),
          )
        : ThemeData(
            brightness: Brightness.light,
            primaryColor: Color(0xFF001F3F),
            scaffoldBackgroundColor: Colors.white,
            appBarTheme: AppBarTheme(backgroundColor: Color(0xFF001F3F)),
          );
  }
}
