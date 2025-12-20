import 'package:get/get.dart';
import 'package:myapp/app/data/mock_movies.dart';

class BookingSummaryController extends GetxController {
  late final Movie movie;
  late final String date;
  late final String time;
  late final List<String> seats;
  late final double total;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments ?? {};
    movie = args['movie'] is Movie ? args['movie'] as Movie : mockMovies.first;
    date = args['date'] as String? ?? 'Today';
    time = args['time'] as String? ?? '12:00';
    seats = (args['seats'] as List?)?.cast<String>() ?? <String>[];
    total = args['total'] is num ? (args['total'] as num).toDouble() : 0.0;
  }
}

