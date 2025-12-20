import 'package:get/get.dart';
import 'package:myapp/app/modules/booking_summary/controllers/booking_summary_controller.dart';

class BookingSummaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingSummaryController>(() => BookingSummaryController());
  }
}

