import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myfinalexam/view/widget/hallCaredItem.dart';
import 'package:myfinalexam/view/widget/settingsPopup.dart';
import '../controller/authController.dart';
import '../controller/hallController.dart';

class HallsScreen extends GetView<HallController> {
  const HallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              decoration: const BoxDecoration(
                color: Color(0xFF1A237E),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Obx(
                      () => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'welcome'.tr} ${authCtrl.isLoggedIn.value ? 'Mohanned Sohail' : 'Guest'}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'welcome_back'.tr,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Obx(
                    () => GestureDetector(
                      onTap: () {
                        if (authCtrl.canPerformAction) {
                          Get.toNamed('/bookings');
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.white30),
                        ),
                        child: Column(
                          children: [
                            Text(
                              controller.bookedCount.toString().padLeft(2, '0'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'your_cart'.tr,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'items_added'.tr,
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: GetBuilder<HallController>(
                builder: (ctrl) => ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: ctrl.halls.length,
                  itemBuilder: (ctx, i) =>
                      Hallcareditem(hall: ctrl.halls[i], index: i),
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1A237E),
        child: const Icon(Icons.settings, color: Colors.white),
        onPressed: () => Get.dialog(const SettingsPopup()),
      ),
    );
  }
}
