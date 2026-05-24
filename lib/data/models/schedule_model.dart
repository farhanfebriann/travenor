class ScheduleModel {
  final String id;
  final String destination;
  final String location;
  final String imageUrl;
  final String date;
  final String duration;
  final String status;
  final double price;

  const ScheduleModel({
    required this.id,
    required this.destination,
    required this.location,
    required this.imageUrl,
    required this.date,
    required this.duration,
    required this.status,
    required this.price,
  });
}
