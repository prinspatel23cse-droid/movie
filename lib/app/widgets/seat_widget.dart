import 'package:flutter/material.dart';

class SeatWidget extends StatelessWidget {
  const SeatWidget({
    super.key,
    required this.label,
    required this.state,
    this.onTap,
  });

  final String label;
  final SeatState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (state) {
      case SeatState.booked:
        color = Colors.grey.shade700;
        break;
      case SeatState.selected:
        color = Colors.amber;
        break;
      case SeatState.available:
      default:
        color = Colors.grey.shade600;
    }

    return GestureDetector(
      onTap: state == SeatState.booked ? null : onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(fontSize: 10),
        ),
      ),
    );
  }
}

enum SeatState { available, selected, booked }

