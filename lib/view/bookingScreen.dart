import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/bookingController.dart';

class BookingsScreen extends GetView<BookingController> {
  BookingsScreen({super.key});

  final _couponCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('my_bookings'.tr),
        actions: [
          Obx(() => Center(
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${controller.bookedHalls.length} ${'items_added'.tr}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          )),
        ],
      ),
      body: Obx(() {
        final booked = controller.bookedHalls;

        if (booked.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                Text('no_bookings'.tr,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 16)),
              ],
            ),
          );
        }

        return Column(
          children: [

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: booked.length,
                itemBuilder: (ctx, i) {
                  final hall = booked[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 3))
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.horizontal(
                              left: Radius.circular(14)),
                          child: Image.network(
                            hall.imageUrl,
                            width: 90, height: 90,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 90, height: 90,
                              color: Colors.grey[300],
                              child: const Icon(Icons.image),
                            ),
                          ),
                        ),

                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(hall.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13)),
                                const SizedBox(height: 2),
                                Text('halls_category'.tr,
                                    style: const TextStyle(
                                        color: Color(0xFF1A237E),
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold)),
                                Text(hall.location,
                                    style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 11)),
                              ],
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red, size: 20),
                                    onPressed: () =>
                                        controller.removeBooking(hall.id),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Color(0xFF1A237E),
                                        size: 20),
                                    onPressed: () =>
                                        controller.editBooking(hall),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A237E),
                                  borderRadius:
                                  BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${hall.price.toInt()} SR',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, -4))
                ],
              ),
              child: Column(
                children: [
                  // ⑤ ⑥ Coupon
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _couponCtrl,
                          decoration: InputDecoration(
                            hintText: 'set_code'.tr,
                            border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(10)),
                            isDense: true,
                            contentPadding: const EdgeInsets.all(12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () =>
                            controller.applyCode(_couponCtrl.text),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A237E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 13),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text('check'.tr),
                      ),
                    ],
                  ),

                  Obx(() => controller.couponMsg.value.isEmpty
                      ? const SizedBox(height: 4)
                      : Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      controller.couponMsg.value,
                      style: TextStyle(
                        color: controller.couponSuccess.value
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )),

                  const SizedBox(height: 12),

                  Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('total_order'.tr,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (controller.discountPercent.value > 0)
                            Text(
                              '${controller.totalPrice.toInt()} SR',
                              style: const TextStyle(
                                  color: Colors.grey,
                                  decoration:
                                  TextDecoration.lineThrough,
                                  fontSize: 13),
                            ),
                          Text(
                            '${controller.discountedPrice.toInt()} SR',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Color(0xFF1A237E)),
                          ),
                        ],
                      ),
                    ],
                  )),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}