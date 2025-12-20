import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/seat_selection/controllers/seat_selection_controller.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/app/utils/navigation_helper.dart';
import 'package:myapp/app/widgets/custom_button.dart';
import 'package:myapp/app/widgets/seat_widget.dart';

class SeatSelectionView extends GetView<SeatSelectionController> {
  const SeatSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => NavigationHelper.safeBack(),
        ),
        title: const Text('Select Seats'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const _ScreenIndicator(),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(
                () => GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: controller.cols,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1,
                  ),
                  itemCount: controller.rows * controller.cols,
                  itemBuilder: (context, index) {
                    final row = index ~/ controller.cols;
                    final col = index % controller.cols;
                    final id = controller.seatId(row, col);
                    final booked = controller.isBooked(id);
                    final selected = controller.isSelected(id);
                    return SeatWidget(
                      label: id,
                      state: booked
                          ? SeatState.booked
                          : selected
                              ? SeatState.selected
                              : SeatState.available,
                      onTap: () => controller.toggleSeat(id),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            const _Legend(),
            const SizedBox(height: 16),
            Obx(
              () => _SummaryBar(
                seats: controller.selectedSeats.toList()..sort(),
                total: controller.totalPrice,
                onContinue: controller.selectedSeats.isEmpty
                    ? null
                    : () {
                        Get.toNamed(
                          AppRoutes.bookingSummary,
                          arguments: {
                            'movie': controller.movie,
                            'date': controller.date,
                            'time': controller.time,
                            'seats': controller.selectedSeats.toList(),
                            'total': controller.totalPrice,
                          },
                        );
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScreenIndicator extends StatelessWidget {
  const _ScreenIndicator();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 30,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.05),
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.05),
              ],
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            'SCREEN',
            style: TextStyle(color: Colors.grey.shade300, letterSpacing: 2),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    Widget item(Color color, String label) => Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 6),
            Text(label),
          ],
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        item(Colors.grey.shade600, 'Available'),
        item(Colors.amber, 'Selected'),
        item(Colors.grey.shade700, 'Booked'),
      ],
    );
  }
}

class _SummaryBar extends StatelessWidget {
  const _SummaryBar({
    required this.seats,
    required this.total,
    required this.onContinue,
  });

  final List<String> seats;
  final double total;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                seats.isEmpty ? 'No seats selected' : seats.join(', '),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text('₹${total.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.amber)),
            ],
          ),
          const SizedBox(height: 12),
          CustomButton(
            label: 'Continue',
            onPressed: onContinue,
            enabled: onContinue != null,
          ),
        ],
      ),
    );
  }
}

