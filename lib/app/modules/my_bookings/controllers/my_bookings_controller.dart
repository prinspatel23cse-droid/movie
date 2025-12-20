import 'package:get/get.dart';
import 'package:myapp/services/temporary_booking_service.dart';

class BookingItem {
  final String title;
  final String poster;
  final String date;
  final String time;
  final List<String> seats;
  final String status;

  const BookingItem({
    required this.title,
    required this.poster,
    required this.date,
    required this.time,
    required this.seats,
    required this.status,
  });
}

class MyBookingsController extends GetxController {
  final _temporaryBookingService = TemporaryBookingService();

  final bookings = <BookingItem>[].obs;
  final isLoading = false.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    try {
      isLoading.value = true;
      error.value = null;

      // Load bookings from temporary in-memory storage
      // These will be cleared when the page is refreshed
      final data = _temporaryBookingService.getBookings();
      final items = data.map((b) {
        return BookingItem(
          title: b['title']?.toString() ?? 'Unknown Movie',
          poster: b['poster']?.toString() ?? '',
          date: b['date']?.toString() ?? '',
          time: b['time']?.toString() ?? '',
          seats: (b['seats'] as List?)?.cast<String>() ?? <String>[],
          status: b['status']?.toString() ?? 'Confirmed',
        );
      }).toList();

      bookings.assignAll(items);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshBookings() => _loadBookings();
}
