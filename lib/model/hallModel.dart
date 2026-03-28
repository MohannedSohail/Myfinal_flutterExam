class HallModel {
  String id;
  String name;
  String imageUrl;
  double rating;
  double price;
  String date;
  String location;
  bool isBooked;

  HallModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.price,
    required this.date,
    required this.location,
    this.isBooked = false,
  });
}