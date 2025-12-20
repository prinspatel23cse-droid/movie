import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/services/firebase_service.dart';

class RegisterController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();
  final isLoading = false.obs;

  final FirebaseService _firebaseService = FirebaseService();

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    addressController.dispose();
    cityController.dispose();
    pincodeController.dispose();
    super.onClose();
  }

  bool _validate() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();
    final address = addressController.text.trim();
    final city = cityController.text.trim();
    final pincode = pincodeController.text.trim();

    if (name.isEmpty) {
      Get.snackbar('Error', 'Please enter your name');
      return false;
    }
    if (!GetUtils.isEmail(email)) {
      Get.snackbar('Error', 'Please enter a valid email');
      return false;
    }
    if (password.length < 6) {
      Get.snackbar('Error', 'Password must be at least 6 characters');
      return false;
    }
    if (password != confirm) {
      Get.snackbar('Error', 'Passwords do not match');
      return false;
    }
    if (address.isEmpty) {
      Get.snackbar('Error', 'Please enter your address');
      return false;
    }
    if (city.isEmpty) {
      Get.snackbar('Error', 'Please enter your city');
      return false;
    }
    if (pincode.isEmpty) {
      Get.snackbar('Error', 'Please enter your pincode');
      return false;
    }
    return true;
  }

  Future<void> register() async {
    if (!_validate()) return;
    try {
      isLoading.value = true;
      await _firebaseService.signUpWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
        displayName: nameController.text.trim(),
        address: addressController.text.trim(),
        city: cityController.text.trim(),
        pincode: pincodeController.text.trim(),
      );
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Sign up failed', e.toString());
    }
  }
}

