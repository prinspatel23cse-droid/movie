import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/routes/app_routes.dart';

/// Helper class for safe navigation operations
class NavigationHelper {
  /// Safely goes back, or navigates to home if there's no previous route
  static void safeBack() {
    final context = Get.context;
    if (context != null && Navigator.of(context).canPop()) {
      Get.back();
    } else {
      // If there's no previous route, navigate to home
      Get.offAllNamed(AppRoutes.home);
    }
  }

  /// Checks if we can go back
  static bool canGoBack() {
    final context = Get.context;
    if (context != null) {
      return Navigator.of(context).canPop();
    }
    return false;
  }
}
