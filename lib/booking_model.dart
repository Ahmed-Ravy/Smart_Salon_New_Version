// // lib/models/booking_model.dart

// class Booking {
//   final String date;
//   final String time;
//   final String serviceName;
//   final double price;

//   Booking({
//     required this.date,
//     required this.time,
//     required this.serviceName,
//     required this.price,
//   });
// }

// booking_model.dart

class Booking {
  final String id;
  final String salonName;
  final String date;
  final String time;
  final String service; // Changed from serviceName
  final double price;
  final String salonImage;

  Booking({
    required this.id,
    required this.salonName,
    required this.date,
    required this.time,
    required this.service, // Use 'service' here, not 'serviceName'
    required this.price,
    required this.salonImage,
  });
}