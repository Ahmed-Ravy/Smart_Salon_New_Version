// import 'package:flutter/material.dart';

// class BookingsPage extends StatelessWidget {
//   const BookingsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.calendar_today_rounded, size: 80, color: Color(0xFFC70039)),
//             SizedBox(height: 16),
//             Text(
//               'Your Upcoming Appointments',
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text('No bookings found. Time to pamper yourself!', style: TextStyle(color: Colors.grey)),
//           ],
//         ),
//       ),
//     );
//   }
// }

// lib/screens/bookings_page.dart

import 'package:flutter/material.dart';
import '../booking_model.dart'; // Import the new model

class BookingsPage extends StatefulWidget {
  // 1. Accept the list of bookings in the constructor
  final List<Booking> bookings;

  const BookingsPage({
    super.key,
    required this.bookings,
  });

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  @override
  Widget build(BuildContext context) {
    // 2. Check if the list is empty
    if (widget.bookings.isEmpty) {
      return  Scaffold(
        appBar: AppBar(
          title: Text('My Appointments', style: TextStyle(color: Color(0xff721c80))),
          backgroundColor: Colors.white,
          elevation: 1,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_today_rounded, size: 80, color: Color(0xFFC70039)),
              SizedBox(height: 16),
              Text(
                'Your Upcoming Appointments',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('No bookings found. Time to pamper yourself!', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      );
    }

    // 3. Display the list of bookings
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff721c80),
        elevation: 1,
      ),
      body: ListView.builder(
        itemCount: widget.bookings.length,
        itemBuilder: (context, index) {
          final booking = widget.bookings[index];
          return BookingCard(booking: booking);
        },
      ),
    );
  }
}

// Custom Widget to display a single booking item
class BookingCard extends StatelessWidget {
  final Booking booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.cut, color: Color(0xff721c80)),
                const SizedBox(width: 8),
                Text(
                  booking.service,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                const Spacer(),
                Text('₹${booking.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC70039))),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(booking.date, style: const TextStyle(fontSize: 16)),
                const Spacer(),
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(booking.time, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}