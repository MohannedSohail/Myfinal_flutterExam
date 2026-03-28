import 'package:get/get.dart';

import '../model/hallModel.dart';

class HallController extends GetxController {
  var halls = <HallModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadHalls();
  }

  void _loadHalls() {
    halls.value = [
      HallModel(
        id: '1',
        name: 'New Music Event on Dubai Botek for Valentine Day',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.5,
        price: 500,
        date: '25.12.2020, 08:30 AM',
        location: 'Riyadh, Marash Tower',
      ),
      HallModel(
        id: '2',
        name: 'Dubai Botek for Valentine Day',
        imageUrl: 'assets/images/itemImg.png',
        rating: 3.4,
        price: 500,
        date: '25.12.2020, 08:30 AM',
        location: 'Riyadh, Marash Tower',
      ),
      HallModel(
        id: '3',
        name: 'Grand Conference Hall Downtown',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.8,
        price: 750,
        date: '01.01.2025, 10:00 AM',
        location: 'Dubai, City Center',
      ),
      HallModel(
        id: '4',
        name: 'Grand Conference Hall Downtown',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.8,
        price: 750,
        date: '01.01.2025, 10:00 AM',
        location: 'Dubai, City Center',
      ),
      HallModel(
        id: '5',
        name: 'Grand Conference Hall Downtown',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.8,
        price: 750,
        date: '01.01.2025, 10:00 AM',
        location: 'Dubai, City Center',
      ),
      HallModel(
        id: '9',
        name: 'Grand Conference Hall Downtown',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.8,
        price: 750,
        date: '01.01.2025, 10:00 AM',
        location: 'Dubai, City Center',
      ),
      HallModel(
        id: '8',
        name: 'Grand Conference Hall Downtown',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.8,
        price: 750,
        date: '01.01.2025, 10:00 AM',
        location: 'Dubai, City Center',
      ),
      HallModel(
        id: '10',
        name: 'Grand Conference Hall Downtown',
        imageUrl: 'assets/images/itemImg.png',
        rating: 4.8,
        price: 750,
        date: '01.01.2025, 10:00 AM',
        location: 'Dubai, City Center',
      ),
    ];
  }

  int get bookedCount => halls.where((h) => h.isBooked).length;

  void toggleBooking(String id) {
    final index = halls.indexWhere((h) => h.id == id);
    if (index != -1) {
      halls[index].isBooked = !halls[index].isBooked;
      halls.refresh();
    }
    update();
  }
}
