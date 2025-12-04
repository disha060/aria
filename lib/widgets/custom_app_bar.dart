import 'package:flutter/material.dart';

/// A customizable app bar widget with consistent styling
/// 
/// This widget provides a reusable app bar with optional back button,
/// actions, and customizable styling.
/// 
/// Example usage:
/// ```dart
/// CustomAppBar(
///   title: 'Page Title',
///   onBackPress: () => Navigator.pop(context),
///   actions: [
///     IconButton(
///       icon: Icon(Icons.search),
///       onPressed: () {},
///     ),
///   ],
/// )
/// ```
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// The title text to display in the app bar
  final String title;

  /// Optional list of action widgets to display on the right
  final List<Widget>? actions;

  /// Callback when the back button is pressed
  final VoidCallback? onBackPress;

  /// Whether to center the title
  final bool centerTitle;

  /// Background color of the app bar
  final Color backgroundColor;

  /// Foreground color of the title text
  final Color foregroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.onBackPress,
    this.centerTitle = true,
    this.backgroundColor = Colors.white,
    this.foregroundColor = Colors.black87,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: backgroundColor,
      centerTitle: centerTitle,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: foregroundColor,
        ),
      ),
      actions: actions,
      leading: onBackPress != null
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black54),
              onPressed: onBackPress,
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
