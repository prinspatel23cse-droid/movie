import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/profile/controllers/profile_controller.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/app/utils/navigation_helper.dart';
import 'package:myapp/app/widgets/custom_button.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => NavigationHelper.safeBack(),
        ),
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.amber.withOpacity(0.2),
              child: const Icon(Icons.person, size: 48),
            ),
            const SizedBox(height: 12),
            Text(
              controller.displayName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              controller.email,
              style: TextStyle(color: Colors.grey.shade400),
            ),
            const SizedBox(height: 24),
            CustomButton(
              label: 'My Bookings',
              onPressed: () => Get.toNamed(AppRoutes.myBookings),
            ),
            const Spacer(),
            Obx(
              () => CustomButton(
                label: controller.isLoggingOut.value ? 'Logging out...' : 'Logout',
                onPressed: controller.isLoggingOut.value
                    ? null
                    : () async {
                        await controller.logout();
                      },
                enabled: !controller.isLoggingOut.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

