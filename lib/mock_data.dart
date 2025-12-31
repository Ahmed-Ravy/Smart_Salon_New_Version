// lib/utils/mock_data.dart

class MockServiceData {
  final String name;
  final String img;
  final String price;

  MockServiceData({required this.name, required this.img, required this.price});
}

final List<MockServiceData> mockBookingServices = [
  MockServiceData(
    name: 'Hair Cut',
    img: 'https://images.unsplash.com/photo-1550257008-0113c4c16a60?fit=crop&w=80&q=80',
    price: '300',
  ),
  MockServiceData(
    name: 'Manicure',
    img: 'https://images.unsplash.com/photo-1596707323119-948f21975e58?fit=crop&w=80&q=80',
    price: '550',
  ),
  MockServiceData(
    name: 'Massage',
    img: 'https://images.unsplash.com/photo-1574888126788-b22108169998?fit=crop&w=80&q=80',
    price: '900',
  ),
  MockServiceData(
    name: 'Coloring',
    img: 'https://images.unsplash.com/photo-1533222485507-6f8e7922d997?fit=crop&w=80&q=80',
    price: '1200',
  ),
];

final List<String> mockTimeSlots = [
  "10:00 AM", "11:00 AM", "12:00 PM", 
  "01:00 PM", "02:00 PM", "03:00 PM", 
  "04:00 PM", "05:00 PM", "06:00 PM", 
  "07:00 PM", "08:00 PM", "09:00 PM"
];