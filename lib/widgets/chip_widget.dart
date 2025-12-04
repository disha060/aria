import 'package:aria/widgets/app_constants.dart';
import 'package:flutter/material.dart';

/// A reusable chip widget for filtering and categorization
/// 
/// This widget displays a selectable chip with customizable label.
/// It provides visual feedback on tap and hover states.
/// 
/// Example usage:
/// ```dart
/// ChipWidget(
///   label: 'Category',
///   onTap: () => print('Chip tapped'),
/// )
/// ```
class ChipWidget extends StatelessWidget {
  /// The text to display on the chip
  final String label;
  final VoidCallback onTap;

  const ChipWidget({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
