/// Temporary booking service that stores bookings in memory.
/// Bookings will be cleared when the app/web page is refreshed.
class TemporaryBookingService {
  static final TemporaryBookingService _instance = TemporaryBookingService._internal();
  factory TemporaryBookingService() => _instance;
  TemporaryBookingService._internal();

  // In-memory storage for bookings
  final List<Map<String, dynamic>> _bookings = [];

  /// Add a booking to temporary storage
  void addBooking({
    required String title,
    required String poster,
    required String date,
    required String time,
    required List<String> seats,
    required double total,
    required String status,
    required String method,
  }) {
    _bookings.add({
      'title': title,
      'poster': poster,
      'date': date,
      'time': time,
      'seats': seats,
      'total': total,
      'status': status,
      'method': method,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
    });
  }

  /// Get all bookings (most recent first)
  List<Map<String, dynamic>> getBookings() {
    // Sort by creation time, most recent first
    final sorted = List<Map<String, dynamic>>.from(_bookings);
    sorted.sort((a, b) {
      final aTime = a['createdAt'] as int? ?? 0;
      final bTime = b['createdAt'] as int? ?? 0;
      return bTime.compareTo(aTime);
    });
    return sorted;
  }

  /// Clear all bookings (useful for testing or manual clearing)
  void clearBookings() {
    _bookings.clear();
  }

  /// Get the number of bookings
  int get bookingCount => _bookings.length;
}
