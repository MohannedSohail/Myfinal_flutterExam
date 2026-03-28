import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/hallModel.dart';
import 'hallController.dart';


class BookingController extends GetxController {
  final HallController hallCtrl = Get.find();

  var discountPercent = 0.obs;
  var couponMsg       = ''.obs;
  var couponSuccess   = false.obs;

  List<HallModel> get bookedHalls =>
      hallCtrl.halls.where((h) => h.isBooked).toList();

  double get totalPrice =>
      bookedHalls.fold(0, (sum, h) => sum + h.price);

  double get discountedPrice =>
      totalPrice * (1 - discountPercent.value / 100);

  void applyCode(String code) {
    switch (code.trim().toUpperCase()) {
      case 'A123':
        discountPercent.value = 10;
        couponSuccess.value   = true;
        couponMsg.value       = 'coupon_success'.tr;
        break;
      case 'B123':
        discountPercent.value = 20;
        couponSuccess.value   = true;
        couponMsg.value       = 'coupon_success'.tr;
        break;
      case 'C123':
        discountPercent.value = 30;
        couponSuccess.value   = true;
        couponMsg.value       = 'coupon_success'.tr;
        break;
      default:
        discountPercent.value = 0;
        couponSuccess.value   = false;
        couponMsg.value       = 'coupon_invalid'.tr;
    }
  }

  void removeBooking(String id) {
    hallCtrl.toggleBooking(id);
    discountPercent.value = 0;
    couponMsg.value       = '';
  }

  void editBooking(HallModel hall) {
    final nameCtrl = TextEditingController(text: hall.name);
    final locCtrl  = TextEditingController(text: hall.location);

    Get.defaultDialog(
      title: 'edit_booking'.tr,
      content: Column(
        children: [
          TextField(
            controller: nameCtrl,
            decoration: InputDecoration(labelText: 'hall_name'.tr),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: locCtrl,
            decoration: InputDecoration(labelText: 'location'.tr),
          ),
        ],
      ),
      textConfirm: 'save'.tr,
      textCancel:  'cancel'.tr,
      onConfirm: () {
        final idx = hallCtrl.halls.indexWhere((h) => h.id == hall.id);
        if (idx != -1) {
          hallCtrl.halls[idx].name     = nameCtrl.text;
          hallCtrl.halls[idx].location = locCtrl.text;
          hallCtrl.halls.refresh();
        }
        Get.back();
      },
    );
  }
}