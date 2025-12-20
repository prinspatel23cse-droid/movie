import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/services/firebase_service.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;
  final obscurePassword = true.obs;

  final FirebaseService _firebaseService = FirebaseService();

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  bool _validate() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    if (!GetUtils.isEmail(email)) {
      Get.snackbar('Error', 'Please enter a valid email');
      return false;
    }
    if (password.isEmpty) {
      Get.snackbar('Error', 'Please enter your password');
      return false;
    }
    return true;
  }

  Future<void> login() async {
    if (!_validate()) return;
    try {
      isLoading.value = true;
      await _firebaseService.signInWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Login failed', e.toString());
    }
  }
}

