import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeManager extends ChangeNotifier {
  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  //1
  // ThemeMode _themeMode = ThemeMode.light;
  // get themeMode => _themeMode;

  // togleTheme(bool isDark){
  //   _themeMode = isDark?ThemeMode.dark:ThemeMode.light;
  //   notifyListeners();
  // }

//2
  bool _isDarkTheme = false;
  bool get isDarkTheme => _isDarkTheme;

  void changeTheme() async {
    _isDarkTheme = !_isDarkTheme;
    print(isDarkTheme);

    notifyListeners();
  }

  //bool? isDarkMode2;
  // void checkDark() {
  //   var brightness = SchedulerBinding.instance!.window.platformBrightness;
  //   isDarkMode2 = brightness == Brightness.dark;
  //   print("darkmode: " + isDarkMode2.toString());
  // }
}
