import 'package:get/get.dart';

import '../controller/authController.dart';
import '../controller/bookingController.dart';
import '../controller/hallController.dart';
import '../controller/localeController.dart';
import '../controller/themeController.dart';


class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(),    permanent: true);
    Get.put(HallController(),    permanent: true);
    Get.put(BookingController(), permanent: true);
    Get.put(ThemeController(),   permanent: true);
    Get.put(LocaleController(),  permanent: true);

  }
}