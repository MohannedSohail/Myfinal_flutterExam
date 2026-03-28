import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/userModel.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  var isSkipped  = false.obs;
  var errorMsg   = ''.obs;


  final UserModel _savedUser = UserModel(
    username: 'admin',
    password: '123456789',
  );

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
  }

  Future<void> login(String username, String password) async {
    if (username == _savedUser.username &&
        password == _savedUser.password) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      isLoggedIn.value = true;
      isSkipped.value  = false;
      errorMsg.value   = '';
      Get.offAllNamed('/halls');
    } else {
      errorMsg.value = 'invalid_credentials'.tr;
    }
  }

  void skip() {
    isSkipped.value  = true;
    isLoggedIn.value = false;
    Get.offAllNamed('/halls');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    isLoggedIn.value = false;
    isSkipped.value  = false;
    Get.offAllNamed('/login');
  }

  bool get canPerformAction {
    if (isLoggedIn.value) return true;
    Get.offAllNamed('/login');
    return false;
  }
}