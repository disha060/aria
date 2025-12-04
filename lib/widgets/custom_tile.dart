import 'package:flutter/material.dart';

/// A reusable list tile widget for consistent list items
/// 
/// This widget displays a list item with an icon, text, and forward arrow.
/// It's typically used in settings or profile screens.
/// 
/// Example usage:
/// ```dart
/// CustomTile(
///   icon: Icons.settings,
///   text: 'Settings',
///   onTap: () => print('Tile tapped'),
/// )
/// ```
class CustomTile extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  final Color iconColor;

  const CustomTile({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
    this.iconColor = Colors.pinkAccent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        elevation: 0.3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: Icon(icon, color: iconColor),
          title: Text(text),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: onTap,
        ),
      ),
    );
  }
}
