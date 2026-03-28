import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  var isDark = false.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    isDark.value = prefs.getBool('isDark') ?? false;
    Get.changeTheme(isDark.value ? darkTheme() : lightTheme());
  }

  Future<void> toggle() async {
    isDark.value = !isDark.value;
    Get.changeTheme(isDark.value ? darkTheme() : lightTheme());
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', isDark.value);
  }

  ThemeData lightTheme() => ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF1A237E),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF1A237E),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A237E),
      foregroundColor: Colors.white,
    ),
  );

  ThemeData darkTheme() => ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF1A237E),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF1A237E),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0D1442),
      foregroundColor: Colors.white,
    ),
  );
}