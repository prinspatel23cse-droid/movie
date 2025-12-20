import 'package:get/get.dart';
import 'package:myapp/app/modules/my_bookings/controllers/my_bookings_controller.dart';

class MyBookingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyBookingsController>(() => MyBookingsController());
  }
}
