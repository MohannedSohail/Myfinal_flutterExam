import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myfinalexam/translations/appTranslations.dart';
import 'package:myfinalexam/view/bookingScreen.dart';
import 'package:myfinalexam/view/hallScreen.dart';
import 'package:myfinalexam/view/loginScreen.dart';

import 'bindings/appBinding.dart';
import 'controller/themeController.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() =>  GetMaterialApp(
      title: 'Booking App',
      debugShowCheckedModeBanner: false,
      theme: themeController.lightTheme(),
      darkTheme: themeController.darkTheme(),

      themeMode: themeController.isDark.value
          ? ThemeMode.dark
          : ThemeMode.light,
      initialBinding: AppBinding(),
      translations: AppTranslations(),
      locale: const Locale('en'),
      fallbackLocale: const Locale('en'),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login',    page: () => LoginScreen()),
        GetPage(name: '/halls',    page: () => HallsScreen()),
        GetPage(name: '/bookings', page: () => BookingsScreen()),
      ],
    ));
  }
}