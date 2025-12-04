import 'package:aria/screens/widgets/bottom_nav_bar.dart';
import 'package:aria/widgets/app_constants.dart';
import 'package:aria/widgets/custom_tile.dart';
import 'package:aria/widgets/section_title.dart';
import 'package:aria/widgets/stat_widget.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.grey[100],
        elevation: 0,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () {
            // Navigate to home screen since we used pushNamedAndRemoveUntil
            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          },
        ),
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// HEADER SECTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 46,
                      backgroundImage: AssetImage("lib/assets/images/avatar.png"),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Amelia Rose",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "@amelia.rose",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  /// STATS ROW
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      StatWidget(value: "3", label: "Orders"),
                      StatWidget(value: "4", label: "Wishlist"),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ACCOUNT OVERVIEW
            const SectionTitle(title: "Account Overview"),
            CustomTile(
              icon: Icons.shopping_bag_outlined,
              text: "My Orders",
              onTap: () {
                Navigator.pushNamed(context, '/orders');
              },
            ),
            CustomTile(
              icon: Icons.favorite_border,
              text: "Wishlist",
              onTap: () {
                Navigator.pushNamed(context, '/wishlist');
              },
            ),
            CustomTile(
              icon: Icons.location_on_outlined,
              text: "Address Book",
              onTap: () {
                Navigator.pushNamed(context, '/addresses');
              },
            ),
            CustomTile(
              icon: Icons.credit_card_outlined,
              text: "Payment Methods",
              onTap: () {
                // Show a message since this isn't implemented yet
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Payment methods functionality coming soon!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// SETTINGS & SUPPORT
            const SectionTitle(title: "Settings & Support"),
            CustomTile(
              icon: Icons.settings_outlined,
              text: "Account Settings",
              onTap: () {
                Navigator.pushNamed(context, '/settings');
              },
            ),
            CustomTile(
              icon: Icons.notifications_outlined,
              text: "Notifications",
              onTap: () {
                Navigator.pushNamed(context, '/notifications');
              },
            ),
            CustomTile(
              icon: Icons.help_outline,
              text: "Help & Support",
              onTap: () {
                // Show a message since this isn't implemented yet
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Help & Support functionality coming soon!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: Colors.red.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Show confirmation dialog before logging out
                  _showLogoutConfirmationDialog(context);
                },
                child: const Text(
                  "Log Out",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.red,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
      
      // Bottom Navigation
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }

  // Show logout confirmation dialog
  void _showLogoutConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Log Out'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                // Navigate back to login screen
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              },
              child: const Text('Log Out', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}