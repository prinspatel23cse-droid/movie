import 'package:get/get.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/services/firebase_service.dart';
import 'package:myapp/services/temporary_booking_service.dart';

class ProfileController extends GetxController {
  final FirebaseService _firebaseService = FirebaseService();
  final TemporaryBookingService _temporaryBookingService = TemporaryBookingService();

  final isLoggingOut = false.obs;

  String get displayName =>
      _firebaseService.currentUser?.displayName ?? 'Guest User';
  String get email => _firebaseService.currentUser?.email ?? 'guest@example.com';

  Future<void> logout() async {
    try {
      isLoggingOut.value = true;
      
      // Clear temporary bookings
      _temporaryBookingService.clearBookings();
      
      // Sign out from Firebase
      await _firebaseService.signOut();
      
      // Navigate to login page and clear navigation stack
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      isLoggingOut.value = false;
      Get.snackbar(
        'Error',
        'Failed to logout: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}

