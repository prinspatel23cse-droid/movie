import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/modules/booking_summary/controllers/booking_summary_controller.dart';
import 'package:myapp/app/routes/app_routes.dart';
import 'package:myapp/app/utils/navigation_helper.dart';
import 'package:myapp/app/widgets/custom_button.dart';

class BookingSummaryView extends GetView<BookingSummaryController> {
  const BookingSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => NavigationHelper.safeBack(),
        ),
        title: const Text('Booking Summary'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CardSection(
              title: controller.movie.title,
              children: [
                _RowText('Date', controller.date),
                _RowText('Time', controller.time),
                _RowText('Seats', controller.seats.join(', ')),
              ],
            ),
            const SizedBox(height: 16),
            _CardSection(
              title: 'Price Details',
              children: [
                _RowText('Tickets (${controller.seats.length})',
                    '₹${controller.total.toStringAsFixed(0)}'),
                const Divider(),
                _RowText(
                  'Total',
                  '₹${controller.total.toStringAsFixed(0)}',
                  bold: true,
                ),
              ],
            ),
            const Spacer(),
            CustomButton(
              label: 'Proceed to Payment',
              onPressed: () {
                Get.toNamed(
                  AppRoutes.payment,
                  arguments: {
                    'movie': controller.movie,
                    'date': controller.date,
                    'time': controller.time,
                    'seats': controller.seats,
                    'total': controller.total,
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CardSection extends StatelessWidget {
  const _CardSection({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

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
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _RowText extends StatelessWidget {
  const _RowText(this.label, this.value, {this.bold = false});
  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}

