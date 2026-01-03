import 'package:flutter/material.dart';

class ColorProvider with ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  set isDark(bool value) {
    _isDark = value;
    notifyListeners();
  }

  // Light theme colors
  static const Color primaryColorLight = Color(0XFFB3FF78);
  static const Color darkGray = Color(0XFF949494);
  static const Color lightGray = Color(0XFFC0C0C0);
  static const Color backgroundLight = Color(0XFFF8F8F8);
  static const Color backgroundWhite = Color(0XFFFFFFFF);

  // Dark theme colors
  static const Color primaryColorDark = Color(0XFFB3FF78);
  static const Color darkGrayDarkmode = Color(0XFF959595);
  static const Color lightGrayDarkmode = Color(0XFF5B5B5B);
  static const Color backgroundLightDarkmode = Color(0XFF0F0F0F);
  static const Color backgroundWhiteDarkmode = Color(0XFF000000);


  Color get primaryColor => _isDark ? primaryColorLight : primaryColorDark;

  Color get descriptionText => _isDark ? darkGrayDarkmode : darkGray;

  Color get borderColor => _isDark ? lightGrayDarkmode : lightGray;

  Color get getBackgroundColor => _isDark ? backgroundWhiteDarkmode : backgroundWhite;

  Color get mainTextColor => _isDark ? backgroundWhite : backgroundWhiteDarkmode;

}
