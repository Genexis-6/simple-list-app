import 'package:flutter/material.dart';

class ChangeAppTheme extends ChangeNotifier {
  // true is white false is black
  bool _appColorTheme = false;

  bool get appThemeState => _appColorTheme;

  void toggleTheme() {
    _appColorTheme = !_appColorTheme;
    notifyListeners();
  }
}
