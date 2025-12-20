import 'package:get/get.dart';
import 'package:myapp/app/modules/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Use Get.put instead of lazyPut to ensure controller initializes immediately
    Get.put<HomeController>(HomeController());
  }
}

