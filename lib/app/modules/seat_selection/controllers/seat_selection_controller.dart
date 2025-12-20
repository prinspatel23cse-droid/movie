import 'package:get/get.dart';
import 'package:myapp/app/data/mock_movies.dart';

class SeatSelectionController extends GetxController {
  late final Movie movie;
  late final String date;
  late final String time;

  final rows = 8;
  final cols = 10;
  final bookedSeats = <String>{
    'A1',
    'A2',
    'B5',
    'C3',
    'D7',
    'E4',
    'G9',
  };
  final selectedSeats = <String>{}.obs;
  final pricePerSeat = 250.0; // Price in Indian Rupees

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments ?? {};
    movie = args['movie'] is Movie ? args['movie'] as Movie : mockMovies.first;
    date = args['date'] as String? ?? 'Today';
    time = args['time'] as String? ?? '12:00';
  }

  String seatId(int row, int col) {
    final letter = String.fromCharCode(65 + row);
    return '$letter${col + 1}';
  }

  bool isBooked(String seat) => bookedSeats.contains(seat);

  bool isSelected(String seat) => selectedSeats.contains(seat);

  void toggleSeat(String seat) {
    if (isBooked(seat)) return;
    if (selectedSeats.contains(seat)) {
      selectedSeats.remove(seat);
    } else {
      selectedSeats.add(seat);
    }
    selectedSeats.refresh();
  }

  double get totalPrice => selectedSeats.length * pricePerSeat;
}

