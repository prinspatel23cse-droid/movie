import 'package:get/get.dart';
import 'package:myapp/app/modules/all_movies/controllers/all_movies_controller.dart';

class AllMoviesBinding extends Bindings {
  @override
  void dependencies() {
    // Delete existing controller if it exists to ensure fresh instance
    if (Get.isRegistered<AllMoviesController>()) {
      Get.delete<AllMoviesController>();
    }
    Get.lazyPut(() => AllMoviesController());
  }
}
