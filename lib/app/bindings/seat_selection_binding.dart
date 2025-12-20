import 'package:get/get.dart';
import 'package:myapp/app/modules/seat_selection/controllers/seat_selection_controller.dart';

class SeatSelectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SeatSelectionController>(() => SeatSelectionController());
  }
}

