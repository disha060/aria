import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  
  const BottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        elevation: 0,
        selectedItemColor: const Color(0xFFF098B2), // Pink accent color
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        currentIndex: currentIndex,
        onTap: (index) {
          // Handle bottom navigation taps
          switch (index) {
            case 0: // Home
              if (currentIndex != 0) {
                Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
              }
              break;
            case 1: // Categories
              if (currentIndex != 1) {
                Navigator.pushNamedAndRemoveUntil(context, '/categories', (route) => false);
              }
              break;
            case 2: // Wishlist
              if (currentIndex != 2) {
                Navigator.pushNamedAndRemoveUntil(context, '/wishlist', (route) => false);
              }
              break;
            case 3: // Profile
              if (currentIndex != 3) {
                Navigator.pushNamedAndRemoveUntil(context, '/profile', (route) => false);
              }
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), 
            activeIcon: Icon(Icons.home),
            label: "Home"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined), 
            activeIcon: Icon(Icons.grid_view),
            label: "Categories"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border), 
            activeIcon: Icon(Icons.favorite),
            label: "Wishlist"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline), 
            activeIcon: Icon(Icons.person),
            label: "Profile"
          ),
        ],
      ),
    );
  }
}