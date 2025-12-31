import 'package:flutter/material.dart';
import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:smart_saloon/booking_model.dart';
import 'package:smart_saloon/salon_details_page.dart';
import '../mock_data.dart'; // Import mock data



class BookingDetailsPage extends StatefulWidget {
  final Salon salon;
  final void Function(Booking) addBookingCallback;

  const BookingDetailsPage({
    super.key,
    required this.salon, 
    required this.addBookingCallback, 
  });

  @override
  State<BookingDetailsPage> createState() => _BookingDetailsPageState();
}

class _BookingDetailsPageState extends State<BookingDetailsPage> {
  // State variables for selection
  DateTime selectedDate = DateTime.now();
  int selectedTimeIndex = -1;
  int selectedServiceIndex = -1;

  // Mock data variables for total calculation
  String selectedServiceName = 'None';
  double selectedServicePrice = 0.0;

  void handleServiceSelection(int index) {
    setState(() {
      selectedServiceIndex = index;
      if (index != -1) {
        // Update price based on mock data selection
        final service = mockBookingServices[index];
        selectedServiceName = service.name;
        selectedServicePrice = double.tryParse(service.price) ?? 0.0;
      } else {
        selectedServiceName = 'None';
        selectedServicePrice = 0.0;
      }
    });
  }

  void handleTimeSelection(int index) {
    setState(() {
      selectedTimeIndex = index;
    });
  }

  // Helper to convert month number to short name (Jan, Feb, etc.)
  String setMonth(int monthNo) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[monthNo - 1];
  }

  // --- Main Build Method ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "     Set Your Booking",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xff721c80),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Date Picker Section (Purple Background) ---
            Container(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              decoration: const BoxDecoration(
                color: Color(0xff721c80),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(0),
                ), // Keep sharp bottom for Appbar continuity
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.chevron_left, color: Colors.white),
                        const Spacer(),
                        Text(
                          "${setMonth(selectedDate.month)}, ${selectedDate.year}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.chevron_right, color: Colors.white),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Date Picker Widget (Fixes Overflow by being inside the SingleChildScrollView/Column)
                  DatePicker(
                    DateTime.now().subtract(
                      const Duration(days: 7),
                    ), // Start a week back
                    initialSelectedDate: DateTime.now(),
                    selectionColor: Colors.white,
                    selectedTextColor: const Color(0xff721c80),
                    deactivatedColor: Colors.white54,
                    height: 90, // Crucial for preventing overflow
                    dateTextStyle: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    dayTextStyle: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                    monthTextStyle: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                    onDateChange: (date) {
                      setState(() {
                        selectedDate = date;
                        // You would typically fetch available slots for this date here
                      });
                    },
                  ),
                ],
              ),
            ),

            // --- 2. Available Slots Section ---
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Available Slots",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Time Slots using Wrap
                  Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    children: List.generate(mockTimeSlots.length, (index) {
                      final isSelected = index == selectedTimeIndex;
                      return GestureDetector(
                        onTap: () => handleTimeSelection(index),
                        child: Chip(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(
                              color: isSelected
                                  ? const Color(0xff721c80)
                                  : Colors.grey.shade400,
                            ),
                          ),
                          label: Text(
                            mockTimeSlots[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                          ),
                          backgroundColor: isSelected
                              ? const Color(0xff721c80)
                              : Colors.white,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 30),

                  // --- 3. Select Services Section ---
                  const Text(
                    "Select Services",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Service Cards (Horizontal ListView)
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: mockBookingServices.length,
                      itemBuilder: (context, index) {
                        final service = mockBookingServices[index];
                        final isSelected = index == selectedServiceIndex;
                        return GestureDetector(
                          onTap: () => handleServiceSelection(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOut,
                            margin: const EdgeInsets.only(right: 12.0),
                            height: 120,
                            width: 85,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              border: Border.all(
                                width: isSelected ? 3 : 1,
                                color: isSelected
                                    ? const Color(0xff721c80)
                                    : Colors.grey.shade300,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(14),
                                    topRight: Radius.circular(14),
                                  ),
                                  child: Image.network(
                                    service.img,
                                    height: 60,
                                    width: 85,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(
                                              height: 60,
                                              width: 85,
                                              color: Colors.purple.shade100,
                                              child: const Icon(
                                                Icons.cut,
                                                color: Colors.purple,
                                              ),
                                            ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  service.name,
                                  style: const TextStyle(
                                    color: Color(0xff721c80),
                                    fontSize: 10,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Text(
                                  "₹${service.price}",
                                  style: const TextStyle(
                                    color: Color(0xff721c80),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const Spacer(),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),

      // --- 4. Fixed Bottom Button ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: GestureDetector(
          onTap: () {
            // --- Booking Logic Here ---
 if (selectedTimeIndex == -1 || selectedServiceIndex == -1) {
 // ... (Error SnackBar for missing selection is fine)
 return;
}

 // 1. CREATE THE NEW BOOKING OBJECT
 final newBooking = Booking(
 id: DateTime.now().millisecondsSinceEpoch.toString(), // A unique ID
 salonName: widget.salon.name,
 date: "${setMonth(selectedDate.month)} ${selectedDate.day}, ${selectedDate.year}",
 time: mockTimeSlots[selectedTimeIndex],
 service: mockBookingServices[selectedServiceIndex].name,
 price: selectedServicePrice,
 salonImage: widget.salon.imagePath, // Or a placeholder
 );

// 2. CALL THE CALLBACK FUNCTION TO STORE THE BOOKING
 // This sends the booking data back to the parent widget (likely HomePage)
 // where it will be added to the main list.
 widget.addBookingCallback(newBooking); // <--- THIS IS THE KEY FIX!

// 3. SHOW SUCCESS MESSAGE & NAVIGATE BACK
 ScaffoldMessenger.of(context).showSnackBar(
 SnackBar(
 content: Text(
 "Booking confirmed for ${widget.salon.name} at ${newBooking.time}!",
 ),
 backgroundColor: Colors.green,
 ),
 );

 // Pop the booking page to return to the previous screen (Home or Bookings page)
 Navigator.of(context).pop();
          },
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xff721c80), Color.fromARGB(255, 196, 103, 169)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Text(
                "Book an appointment (Total: TK${selectedServicePrice.toStringAsFixed(0)})",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
