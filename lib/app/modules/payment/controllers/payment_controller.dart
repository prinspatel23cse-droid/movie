import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/mock_movies.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/services/temporary_booking_service.dart';

class PaymentController extends GetxController {
  final methods = const ['UPI', 'Card', 'Wallet'];
  final selectedMethod = 'UPI'.obs;
  final selectedWallet = ''.obs; // 'PhonePe' or 'GPay'
  
  // Card details
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final cardNameController = TextEditingController();
  
  late final double total;
  late final String title;
  late final String poster;
  late final String date;
  late final String time;
  late final List<String> seats;

  final _temporaryBookingService = TemporaryBookingService();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments ?? {};
    total = args['total'] is num ? (args['total'] as num).toDouble() : 0.0;

    // Movie and show details passed from BookingSummary.
    final movieArg = args['movie'];
    if (movieArg is Movie) {
      title = movieArg.title;
      poster = movieArg.posterUrl;
    } else {
      title = args['title']?.toString() ?? 'Unknown Movie';
      poster = args['poster']?.toString() ?? '';
    }
    date = args['date']?.toString() ?? '';
    time = args['time']?.toString() ?? '';
    seats = (args['seats'] as List?)?.cast<String>() ?? <String>[];
  }

  @override
  void onClose() {
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    cardNameController.dispose();
    super.onClose();
  }

  void selectMethod(String method) {
    selectedMethod.value = method;
    if (method != 'Wallet') {
      selectedWallet.value = '';
    }
  }

  void selectWallet(String wallet) => selectedWallet.value = wallet;

  bool _validateCardDetails() {
    final cardNumber = cardNumberController.text.trim().replaceAll(' ', '');
    if (cardNumber.isEmpty) {
      Get.snackbar('Error', 'Please enter card number');
      return false;
    }
    if (cardNumber.length < 16) {
      Get.snackbar('Error', 'Please enter a valid 16-digit card number');
      return false;
    }
    final expiryDate = expiryDateController.text.trim().replaceAll('/', '');
    if (expiryDate.isEmpty) {
      Get.snackbar('Error', 'Please enter expiry date');
      return false;
    }
    if (expiryDate.length < 4) {
      Get.snackbar('Error', 'Please enter a valid expiry date (MM/YY)');
      return false;
    }
    if (cvvController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter CVV');
      return false;
    }
    if (cvvController.text.trim().length < 3) {
      Get.snackbar('Error', 'Please enter a valid CVV');
      return false;
    }
    if (cardNameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter cardholder name');
      return false;
    }
    return true;
  }

  bool _validateWallet() {
    if (selectedWallet.value.isEmpty) {
      Get.snackbar('Error', 'Please select a wallet option');
      return false;
    }
    return true;
  }

  bool get canProceed {
    if (selectedMethod.value == 'Card') {
      return _validateCardDetails();
    } else if (selectedMethod.value == 'Wallet') {
      return _validateWallet();
    }
    return true; // UPI doesn't need validation
  }

  Future<void> payNow() async {
    // Validate based on payment method
    if (!canProceed) {
      return;
    }

    String paymentMethod = selectedMethod.value;
    if (selectedMethod.value == 'Wallet') {
      paymentMethod = '${selectedWallet.value} Wallet';
    }

    // Save booking to temporary storage (in-memory, cleared on refresh)
    _temporaryBookingService.addBooking(
      title: title,
      poster: poster,
      date: date,
      time: time,
      seats: seats,
      total: total,
      status: 'Confirmed',
      method: paymentMethod,
    );

    Get.defaultDialog(
      title: 'Success',
      middleText: 'Payment completed via $paymentMethod',
      textConfirm: 'OK',
      onConfirm: () {
        Get.back(); // close dialog
        Get.offAllNamed(AppRoutes.myBookings);
      },
    );
  }
}

