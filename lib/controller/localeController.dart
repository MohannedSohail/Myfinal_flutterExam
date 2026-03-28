import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends GetxController {
  var currentLang = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    currentLang.value = prefs.getString('lang') ?? 'en';
    Get.updateLocale(Locale(currentLang.value));
  }

  Future<void> change(String lang) async {
    currentLang.value = lang;
    Get.updateLocale(Locale(lang));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', lang);
  }
}